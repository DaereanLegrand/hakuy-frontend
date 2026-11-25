import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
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
  const SocialFeedState({this.items = const [], this.hasMore = true});
  SocialFeedState copyWith({List<FeedItem>? items, bool? hasMore}) =>
      SocialFeedState(
        items: items ?? this.items,
        hasMore: hasMore ?? this.hasMore,
      );
}

// [S-SOC-005] Server-anchored refresh cursor: the newest item's createdAt,
// which always originates from the server (never the client clock). Items are
// kept sorted newest-first, so the cursor is simply items.first. Null when the
// feed is empty — refresh becomes a no-op without any network call.
DateTime? feedRefreshCursor(SocialFeedState state) =>
    state.items.isEmpty ? null : state.items.first.createdAt;

// [S-SOC-005] Id-deduped merge: incoming (newest) wins on id collision, then
// sorted by createdAt descending with id descending as a deterministic
// tie-breaker.
List<FeedItem> mergeFeedItems({
  required List<FeedItem> existing,
  required List<FeedItem> incoming,
}) {
  final seen = <String>{};
  final merged = <FeedItem>[
    ...incoming,
    ...existing,
  ].where((item) => seen.add(item.id)).toList();
  merged.sort((a, b) {
    final byCreatedAt = b.createdAt.compareTo(a.createdAt);
    return byCreatedAt != 0 ? byCreatedAt : b.id.compareTo(a.id);
  });
  return merged;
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
    return state;
  }

  Future<SocialFeedState> _fetchPage({List<FeedItem>? existing}) async {
    try {
      // [S-SOC-006] Reads go through the social_feed_safe view: public rows
      // joined with profiles, excluding feed authors blocked in either
      // direction (security_barrier + security_invoker). is_public filtering
      // happens inside the view.
      dynamic query = SupabaseConfig.client
          .from(SupabaseSchema.socialFeedSafe)
          .select('*');

      // If loading more, use compound cursor
      if (existing != null && existing.isNotEmpty) {
        final lastItem = existing.last;
        query = query.or(
          '${SupabaseSchema.colCreatedAt}.lt.${lastItem.createdAt.toUtc().toIso8601String()},'
          'and(${SupabaseSchema.colCreatedAt}.eq.${lastItem.createdAt.toUtc().toIso8601String()},${SupabaseSchema.colId}.lt.${lastItem.id})',
        );
      }

      query = query
          .order(SupabaseSchema.colCreatedAt, ascending: false)
          .limit(_pageSize);

      final res = await query;
      final rows = (res as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      // [S-SOC-006] The view returns display_name/avatar_url flat on each row.
      final newItems = rows.map((m) {
        final clean = Map<String, dynamic>.from(m);
        clean[SupabaseSchema.colAvatarUrl] = SupabaseConfig.normalizeStorageUrl(
          clean[SupabaseSchema.colAvatarUrl] as String?,
        );
        return FeedItem.fromJson(clean);
      }).toList();
      final allItems = existing != null
          ? mergeFeedItems(existing: existing, incoming: newItems)
          : newItems;

      return SocialFeedState(items: allItems, hasMore: newItems.length >= _pageSize);
    } catch (e) {
      _log.error('Error: $e');
      throw e.toAppError();
    }
  }

  /// [S-SOC-005] Pull-to-refresh ONLY — never called automatically. Invoked
  /// exclusively by the two `RefreshIndicator.onRefresh` handlers in
  /// `feed_screen.dart` (lines ~187 and ~205). Every explicit pull always hits
  /// the server; the query cursor is the newest server item (`feedRefreshCursor`),
  /// merged with id-dedup, so client clock skew can never skip or duplicate items.
  Future<SocialFeedState> refresh() async {
    final current = state.asData?.value;
    if (current == null) return current ?? const SocialFeedState();
    final cursor = feedRefreshCursor(current);
    if (cursor == null) return current;
    _log.info('refresh');
    try {
      final newItems = await _fetchNewItems(since: cursor);
      _log.info('refresh: ${newItems.length} new items');
      if (newItems.isEmpty) return current;
      final allItems = mergeFeedItems(existing: current.items, incoming: newItems);
      final result = current.copyWith(items: allItems);
      state = AsyncValue.data(result);
      return result;
    } catch (e, st) {
      _log.error('refresh failed', e, st);
      return current;
    }
  }

  // [S-SOC-005] Refresh deliberately fetches ALL items newer than the cursor
  // (no .limit): a truncated refresh would permanently hide items older than
  // the newest page but newer than the previous cursor — they are unreachable
  // by loadMore (which only walks backwards). Refresh is user-initiated and
  // infrequent, so the payload is naturally bounded by community activity.
  Future<List<FeedItem>> _fetchNewItems({DateTime? since}) async {
    if (since == null) return [];
    try {
      // [S-SOC-006] Same view as _fetchPage — blocklist filtering applied.
      dynamic query = SupabaseConfig.client
          .from(SupabaseSchema.socialFeedSafe)
          .select('*')
          .gt(SupabaseSchema.colCreatedAt, since.toUtc().toIso8601String())
          .order(SupabaseSchema.colCreatedAt, ascending: false);

      final res = await query;
      final rows = (res as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      return rows.map((m) {
        final clean = Map<String, dynamic>.from(m);
        clean[SupabaseSchema.colAvatarUrl] = SupabaseConfig.normalizeStorageUrl(
          clean[SupabaseSchema.colAvatarUrl] as String?,
        );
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
    required String visibility,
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

    _log.info('insertRideFeedEvent: rideId=$rideId visibility=$visibility');
    await SupabaseConfig.client.from(SupabaseSchema.socialFeed).insert({
      SupabaseSchema.colUserId: user.id,
      SupabaseSchema.colFeedType: feedType,
      SupabaseSchema.colPayload: payload,
      SupabaseSchema.colVisibility: visibility,
    });
  }

  // [FEED-010] Inserts a prisma_earned entry into the social feed. Called after
  // a successful `collect_prisma` RPC; the payload carries only the rarity (no
  // coordinates — the feed must never reveal where a prisma was picked up).
  Future<void> insertPrismaFeedEvent({required String rarity}) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return;

    const feedType = 'prisma_earned';
    final payload = <String, dynamic>{'rarity': rarity};

    // [S-SOC-003] Layer 2: Dart pre-insert validation
    SocialFeedValidator.validatePayload(feedType, payload);

    _log.info('insertPrismaFeedEvent: rarity=$rarity');
    await SupabaseConfig.client.from(SupabaseSchema.socialFeed).insert({
      SupabaseSchema.colUserId: user.id,
      SupabaseSchema.colFeedType: feedType,
      SupabaseSchema.colPayload: payload,
      SupabaseSchema.colVisibility: SupabaseSchema.visibilityPublic,
    });
  }
}

// [FEED-007] — removed (retired, do not reuse)
// [FEED-008]
final socialFeedProvider = AsyncNotifierProvider<SocialFeedNotifier, SocialFeedState>(
  SocialFeedNotifier.new,
);
