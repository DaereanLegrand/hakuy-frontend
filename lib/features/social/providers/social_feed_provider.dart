import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/feed_item.dart';
import '../../../shared/services/supabase_config.dart';

// ── State ─────────────────────────────────────────────────────────────────────
// [FEED-002]
class SocialFeedState {
  final List<FeedItem> items;
  final bool hasMore;
  const SocialFeedState({this.items = const [], this.hasMore = true});
  SocialFeedState copyWith({List<FeedItem>? items, bool? hasMore}) =>
      SocialFeedState(items: items ?? this.items, hasMore: hasMore ?? this.hasMore);
}

// ── Notifier ──────────────────────────────────────────────────────────────────
// [FEED-003]
class SocialFeedNotifier extends AsyncNotifier<SocialFeedState> {
  final _log = AppLogger('SocialFeed');
  static const int _pageSize = 20;

  @override
  Future<SocialFeedState> build() async {
    return _fetchPage();
  }

  Future<SocialFeedState> _fetchPage({List<FeedItem>? existing}) async {
    try {
      dynamic query = SupabaseConfig.client
          .from('social_feed')
          .select('*, profiles(display_name, avatar_url)')
          .eq('is_public', true);

      // If loading more, use compound cursor
      if (existing != null && existing.isNotEmpty) {
        final lastItem = existing.last;
        query = query.or(
          'created_at.lt.${lastItem.createdAt.toIso8601String()},'
          'and(created_at.eq.${lastItem.createdAt.toIso8601String()},id.lt.${lastItem.id})',
        );
      }

      query = query
          .order('created_at', ascending: false)
          .limit(_pageSize);

      final res = await query;
      final rows = res as List<dynamic>? ?? [];
      final newItems = rows.map((r) {
        final m = r as Map<String, dynamic>;
        final profile = m['profiles'] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        if (profile != null) {
          clean['display_name'] ??= profile['display_name'];
          clean['avatar_url'] = SupabaseConfig.normalizeStorageUrl(
            profile['avatar_url'] as String? ?? m['avatar_url'] as String?,
          );
        }
        clean['display_name'] ??= 'Anónimo';
        return FeedItem.fromJson(clean);
      }).toList();
      final allItems = existing != null ? [...existing, ...newItems] : newItems;

      return SocialFeedState(items: allItems, hasMore: newItems.length >= _pageSize);
    } catch (e) {
      _log.error('Error: $e');
      throw e.toAppError(); // Will be caught by AsyncValue
    }
  }

  // [FEED-005]
  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore) return;
    state = AsyncLoading<SocialFeedState>().copyWithPrevious(state);
    state = await AsyncValue.guard(() => _fetchPage(existing: current.items));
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

    await SupabaseConfig.client.from('social_feed').insert({
      'user_id': user.id,
      'type': 'ride_complete',
      'payload': {
        'ride_id': rideId,
        'distance_m': distanceM,
        'duration_s': durationS,
      },
      'is_public': isPublic,
    });
  }
}

// [FEED-007] — removed (retired, do not reuse)
// [FEED-008]
final socialFeedProvider = AsyncNotifierProvider<SocialFeedNotifier, SocialFeedState>(
  SocialFeedNotifier.new,
);
