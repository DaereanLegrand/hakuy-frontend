import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

// ── Model ─────────────────────────────────────────────────────────────────────
// [FEED-001]
class FeedItem {
  final String id;
  final String userId;
  final String? displayName;
  final String? avatarUrl;
  final String type; // 'ride_complete' | 'prisma_earned' | 'minigame_won'
  final Map<String, dynamic> payload;
  final bool isPublic;
  final DateTime createdAt;

  const FeedItem({
    required this.id,
    required this.userId,
    this.displayName,
    this.avatarUrl,
    required this.type,
    required this.payload,
    required this.isPublic,
    required this.createdAt,
  });

  factory FeedItem.fromJson(Map<String, dynamic> json) {
    final profile = json['profiles'] as Map<String, dynamic>?;
    return FeedItem(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      displayName: profile?['display_name'] as String? ?? json['display_name'] as String? ?? 'Anónimo',
      avatarUrl: SupabaseConfig.normalizeStorageUrl(profile?['avatar_url'] as String? ?? json['avatar_url'] as String?),
      type: json['type'] as String? ?? 'ride_complete',
      payload: (json['payload'] as Map<String, dynamic>?) ?? {},
      isPublic: json['is_public'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  String get actionText {
    switch (type) {
      case 'prisma_earned':
        final rarity = payload['rarity'] as String? ?? 'common';
        return 'encontró un Prisma ${rarity.toUpperCase()}';
      case 'minigame_won':
        final game = payload['game_type'] as String? ?? 'minigame';
        return 'ganó en $game';
      case 'ride_complete':
      default:
        final distanceM = (payload['distance_m'] as num?)?.toDouble() ?? 0;
        final distanceKm = distanceM / 1000;
        return 'completó una ruta de ${distanceKm.toStringAsFixed(1)} km';
    }
  }

  String get emoji {
    switch (type) {
      case 'prisma_earned':
        return '💎';
      case 'minigame_won':
        return '🏆';
      case 'ride_complete':
      default:
        return '🚴';
    }
  }

  Color get accentColor {
    switch (type) {
      case 'prisma_earned':
        final rarity = payload['rarity'] as String? ?? 'common';
        switch (rarity) {
          case 'rare': return const Color(0xFF1976D2);
          case 'epic': return const Color(0xFF7B1FA2);
          case 'legendary': return const Color(0xFFFFC107);
          default: return const Color(0xFF9E9E9E);
        }
      case 'minigame_won':
        return const Color(0xFF4CAF50);
      case 'ride_complete':
      default:
        return const Color(0xFFC9A84C);
    }
  }
}

// ── State ─────────────────────────────────────────────────────────────────────
// [FEED-002]
class SocialFeedState {
  final List<FeedItem> items;
  final bool loading;
  final String? error;
  final bool hasMore;
  final bool initialized;

  const SocialFeedState({
    this.items = const [],
    this.loading = false,
    this.error,
    this.hasMore = true,
    this.initialized = false,
  });

  SocialFeedState copyWith({
    List<FeedItem>? items,
    bool? loading,
    String? error,
    bool? hasMore,
    bool? initialized,
  }) =>
      SocialFeedState(
        items: items ?? this.items,
        loading: loading ?? this.loading,
        error: error,
        hasMore: hasMore ?? this.hasMore,
        initialized: initialized ?? this.initialized,
      );
}

// ── Notifier ──────────────────────────────────────────────────────────────────
// [FEED-003]
class SocialFeedNotifier extends StateNotifier<SocialFeedState> {
  final _log = AppLogger('SocialFeed');

  SocialFeedNotifier() : super(const SocialFeedState());

  static const int _pageSize = 20;

  // [FEED-004]
  Future<void> fetchFeed({bool refresh = false}) async {
    if (state.loading) return;

    state = state.copyWith(loading: true, error: null);
    try {
      final res = await SupabaseConfig.client
          .from('social_feed')
          .select('*, profiles(display_name, avatar_url)')
          .eq('is_public', true)
          .order('created_at', ascending: false)
          .limit(_pageSize);

      final rows = res as List<dynamic>? ?? [];
      final items = rows
          .map((r) => FeedItem.fromJson(r as Map<String, dynamic>))
          .toList();

      state = state.copyWith(
        items: items,
        loading: false,
        initialized: true,
        hasMore: items.length >= _pageSize,
      );
    } catch (e) {
      _log.error('Error: $e');
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  // [FEED-005]
  Future<void> loadMore() async {
    if (state.loading || !state.hasMore) return;

    state = state.copyWith(loading: true);
    try {
      final lastItem = state.items.last;
      // Use compound cursor (timestamp + id) to avoid losing same-timestamp items
      final res = await SupabaseConfig.client
          .from('social_feed')
          .select('*, profiles(display_name, avatar_url)')
          .eq('is_public', true)
          .or('created_at.lt.${lastItem.createdAt.toIso8601String()},and(created_at.eq.${lastItem.createdAt.toIso8601String()},id.lt.${lastItem.id})')
          .order('created_at', ascending: false)
          .order('id', ascending: false)
          .limit(_pageSize);

      final rows = res as List<dynamic>? ?? [];
      final newItems = rows
          .map((r) => FeedItem.fromJson(r as Map<String, dynamic>))
          .toList();

      state = state.copyWith(
        items: [...state.items, ...newItems],
        loading: false,
        hasMore: newItems.length >= _pageSize,
      );
    } catch (e) {
      _log.error('Load more error: $e');
      state = state.copyWith(loading: false, error: e.toString());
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

  // [FEED-007] Inserts a prisma_earned entry into the social feed.
  Future<void> insertPrismaFeedEvent({
    required String prismaId,
    required int shardValue,
    required String rarity,
    required bool isPublic,
  }) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return;

    await SupabaseConfig.client.from('social_feed').insert({
      'user_id': user.id,
      'type': 'prisma_earned',
      'payload': {
        'prisma_id': prismaId,
        'shard_value': shardValue,
        'rarity': rarity,
      },
      'is_public': isPublic,
    });
  }
}

// [FEED-008]
final socialFeedProvider = StateNotifierProvider<SocialFeedNotifier, SocialFeedState>(
  (ref) => SocialFeedNotifier(),
);
