import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

// ── Model ─────────────────────────────────────────────────────────────────────
// [LEAD-001]
class LeaderboardEntry {
  final String userId;
  final String? displayName;
  final String? avatarUrl;
  final double maxSpeedKmh;
  final double totalDistanceM;
  final double totalElevationM;
  final int prismaCount;
  final int shardTotal;
  final int rank;
  final bool beastModeUnlocked;

  const LeaderboardEntry({
    required this.userId,
    this.displayName,
    this.avatarUrl,
    required this.maxSpeedKmh,
    required this.totalDistanceM,
    required this.totalElevationM,
    required this.prismaCount,
    required this.shardTotal,
    required this.rank,
    required this.beastModeUnlocked,
  });

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    // Join with profiles may return nested profile object
    final profile = json['profiles'] as Map<String, dynamic>?;
    return LeaderboardEntry(
      userId: json['user_id'] as String,
      displayName: profile?['display_name'] as String? ?? json['display_name'] as String? ?? 'Anónimo',
      avatarUrl: profile?['avatar_url'] as String? ?? json['avatar_url'] as String?,
      maxSpeedKmh: (json['max_speed_kmh'] as num?)?.toDouble() ?? 0,
      totalDistanceM: (json['total_distance_m'] as num?)?.toDouble() ?? 0,
      totalElevationM: (json['total_elevation_m'] as num?)?.toDouble() ?? 0,
      prismaCount: (json['prisma_count'] as num?)?.toInt() ?? 0,
      shardTotal: (json['shard_total'] as num?)?.toInt() ?? 0,
      rank: 0, // computed dynamically in Dart
      beastModeUnlocked: json['beast_mode_unlocked'] as bool? ?? false,
    );
  }

  /// Dynamic score used for ranking.
  /// Weights: speed 25%, distance 25%, elevation 20%, prisma count 15%, shards 15%
  double get score {
    return (maxSpeedKmh * 0.25) +
           (totalDistanceM / 1000 * 0.25) +
           (totalElevationM * 0.20) +
           (prismaCount * 10 * 0.15) +
           (shardTotal * 0.15);
  }

  LeaderboardEntry withRank(int newRank) => LeaderboardEntry(
    userId: userId,
    displayName: displayName,
    avatarUrl: avatarUrl,
    maxSpeedKmh: maxSpeedKmh,
    totalDistanceM: totalDistanceM,
    totalElevationM: totalElevationM,
    prismaCount: prismaCount,
    shardTotal: shardTotal,
    rank: newRank,
    beastModeUnlocked: beastModeUnlocked,
  );
}

// ── State ─────────────────────────────────────────────────────────────────────
// [LEAD-002]
class LeaderboardState {
  final List<LeaderboardEntry> entries;
  final bool loading;
  final String? error;
  final bool initialized;

  const LeaderboardState({
    this.entries = const [],
    this.loading = false,
    this.error,
    this.initialized = false,
  });

  LeaderboardState copyWith({
    List<LeaderboardEntry>? entries,
    bool? loading,
    String? error,
    bool? initialized,
  }) =>
      LeaderboardState(
        entries: entries ?? this.entries,
        loading: loading ?? this.loading,
        error: error,
        initialized: initialized ?? this.initialized,
      );
}

// ── Notifier ──────────────────────────────────────────────────────────────────
// [LEAD-003]
class LeaderboardNotifier extends StateNotifier<LeaderboardState> {
  final _log = AppLogger('Leaderboard');

  LeaderboardNotifier() : super(const LeaderboardState());

  // [LEAD-004]
  Future<void> fetchMonthlyLeaderboard() async {
    if (state.loading) return;
    state = state.copyWith(loading: true, error: null);
    try {
      final now = DateTime.now();
      final yearMonth = '${now.year}-${now.month.toString().padLeft(2, '0')}';

      final res = await SupabaseConfig.client
          .rpc('get_monthly_leaderboard', params: {'p_year_month': yearMonth});

      final rows = res as List<dynamic>? ?? [];
      var entries = rows
          .map((r) => LeaderboardEntry.fromJson(r as Map<String, dynamic>))
          .toList();

      // ── Dynamic ranking ───────────────────────────────────
      // Sort by computed score descending, then assign sequential ranks
      entries.sort((a, b) => b.score.compareTo(a.score));
      entries = entries.asMap().entries.map((e) {
        return e.value.withRank(e.key + 1);
      }).toList();

      state = state.copyWith(entries: entries, loading: false, initialized: true);
    } catch (e) {
      _log.error('Error: $e');
      state = state.copyWith(loading: false, error: e.toString(), initialized: true);
    }
  }
}

// [LEAD-005]
final leaderboardProvider = StateNotifierProvider<LeaderboardNotifier, LeaderboardState>(
  (ref) => LeaderboardNotifier(),
);
