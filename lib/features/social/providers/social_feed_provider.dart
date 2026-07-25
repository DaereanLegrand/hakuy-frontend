import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/feed_item.dart';
import '../../../shared/services/supabase_config.dart';
import '../services/social_feed_validator.dart';

// ── State ─────────────────────────────────────────────────────────────────────
// [FEED-002]
class SocialFeedState {
  final List<FeedItem> items;
  final bool hasMore;
  final DateTime? lastFetchedAt;
  const SocialFeedState({this.items = const [], this.hasMore = true, this.lastFetchedAt});
  SocialFeedState copyWith({List<FeedItem>? items, bool? hasMore, DateTime? lastFetchedAt}) =>
      SocialFeedState(
        items: items ?? this.items,
        hasMore: hasMore ?? this.hasMore,
        lastFetchedAt: lastFetchedAt ?? this.lastFetchedAt,
      );
}

// ── Notifier ──────────────────────────────────────────────────────────────────
// [FEED-003]
class SocialFeedNotifier extends AsyncNotifier<SocialFeedState> {
  final _log = AppLogger('SocialFeed');
  static const int _pageSize = 20;

  @override
  Future<SocialFeedState> build() async {
    // [FEED-004]
    _log.info('build');
    final state = await _fetchPage();
    return state.copyWith(lastFetchedAt: DateTime.now());
  }

  Future<SocialFeedState> _fetchPage({List<FeedItem>? existing}) async {
    try {
      dynamic query = SupabaseConfig.client
          .from(SupabaseSchema.socialFeed)
          .select('*, profiles(${SupabaseSchema.colDisplayName}, ${SupabaseSchema.colAvatarUrl})')
          .eq(SupabaseSchema.colIsPublic, true);

      // If loading more, use compound cursor
      if (existing != null && existing.isNotEmpty) {
        final lastItem = existing.last;
        query = query.or(
          '${SupabaseSchema.colCreatedAt}.lt.${lastItem.createdAt.toIso8601String()},'
          'and(${SupabaseSchema.colCreatedAt}.eq.${lastItem.createdAt.toIso8601String()},${SupabaseSchema.colId}.lt.${lastItem.id})',
        );
      }

      query = query
          .order(SupabaseSchema.colCreatedAt, ascending: false)
          .limit(_pageSize);

      final res = await query;
      final rows = (res as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      final newItems = rows.map((m) {
        final profile = m[SupabaseSchema.profiles] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        if (profile != null) {
          clean[SupabaseSchema.colDisplayName] ??= profile[SupabaseSchema.colDisplayName];
          clean[SupabaseSchema.colAvatarUrl] = SupabaseConfig.normalizeStorageUrl(
            profile[SupabaseSchema.colAvatarUrl] as String? ?? m[SupabaseSchema.colAvatarUrl] as String?,
          );
        }
        return FeedItem.fromJson(clean);
      }).toList();
      final allItems = existing != null ? [...existing, ...newItems] : newItems;

      return SocialFeedState(items: allItems, hasMore: newItems.length >= _pageSize);
    } catch (e) {
      _log.error('Error: $e');
      throw e.toAppError();
    }
  }

  Future<SocialFeedState> refresh() async {
    final current = state.asData?.value;
    if (current == null) return current ?? const SocialFeedState();
    if (current.lastFetchedAt != null &&
        DateTime.now().difference(current.lastFetchedAt!).inSeconds < 15) {
      return current;
    }
    _log.info('refresh');
    try {
      final newItems = await _fetchNewItems(since: current.lastFetchedAt);
      _log.info('refresh: ${newItems.length} new items');
      if (newItems.isEmpty) return current;
      final allItems = [...newItems, ...current.items];
      final result = current.copyWith(items: allItems, lastFetchedAt: DateTime.now());
      state = AsyncValue.data(result);
      return result;
    } catch (e, st) {
      _log.error('refresh failed', e, st);
      return current;
    }
  }

  Future<List<FeedItem>> _fetchNewItems({DateTime? since}) async {
    if (since == null) return [];
    try {
      dynamic query = SupabaseConfig.client
          .from(SupabaseSchema.socialFeed)
          .select('*, profiles(${SupabaseSchema.colDisplayName}, ${SupabaseSchema.colAvatarUrl})')
          .eq(SupabaseSchema.colIsPublic, true)
          .gt(SupabaseSchema.colCreatedAt, since.toIso8601String())
          .order(SupabaseSchema.colCreatedAt, ascending: false);

      final res = await query;
      final rows = (res as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      return rows.map((m) {
        final profile = m[SupabaseSchema.profiles] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        if (profile != null) {
          clean[SupabaseSchema.colDisplayName] ??= profile[SupabaseSchema.colDisplayName];
          clean[SupabaseSchema.colAvatarUrl] = SupabaseConfig.normalizeStorageUrl(
            profile[SupabaseSchema.colAvatarUrl] as String? ?? m[SupabaseSchema.colAvatarUrl] as String?,
          );
        }
        return FeedItem.fromJson(clean);
      }).toList();
    } catch (e, st) {
      _log.error('_fetchNewItems failed', e, st);
      return [];
    }
  }

  // [FEED-005]
  Future<void> loadMore() async {
    final current = state.asData?.value;
    if (current == null || !current.hasMore) return;
    _log.info('loadMore: ${current.items.length} items so far');
    state = AsyncLoading<SocialFeedState>();
    try {
      final result = await _fetchPage(existing: current.items);
      state = AsyncData(result);
    } catch (e, st) {
      _log.error('loadMore failed', e, st);
      state = AsyncError(e.toAppError(), st);
    }
  }

  // [FEED-006] Inserts a ride_complete entry into the social feed.
  Future<void> insertRideFeedEvent({
    required String rideId,
    required double distanceM,
    required int durationS,
    required bool isPublic,
  }) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return;

    const feedType = 'ride_complete';
    final payload = <String, dynamic>{
      'ride_id': rideId,
      'distance_m': distanceM,
      'duration_s': durationS,
    };

    // [S-SOC-003] Layer 2: Dart pre-insert validation
    SocialFeedValidator.validatePayload(feedType, payload);

    _log.info('insertRideFeedEvent: rideId=$rideId isPublic=$isPublic');
    await SupabaseConfig.client.from(SupabaseSchema.socialFeed).insert({
      SupabaseSchema.colUserId: user.id,
      SupabaseSchema.colFeedType: feedType,
      SupabaseSchema.colPayload: payload,
      SupabaseSchema.colIsPublic: isPublic,
    });
  }
}

// [FEED-007] — removed (retired, do not reuse)
// [FEED-008]
final socialFeedProvider = AsyncNotifierProvider<SocialFeedNotifier, SocialFeedState>(
  SocialFeedNotifier.new,
);
