import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/leaderboard_entry.dart'; // [LEAD-001]
import '../../../shared/services/supabase_config.dart';

enum LeaderboardCategory { speed, distance, score }

String leaderboardCategoryLabel(LeaderboardCategory c) {
  switch (c) {
    case LeaderboardCategory.speed:
      return 'Velocidad';
    case LeaderboardCategory.distance:
      return 'Distancia';
    case LeaderboardCategory.score:
      return 'Puntaje';
  }
}


// [LEAD-002]
class LeaderboardState {
  final List<LeaderboardEntry> entries;
  final LeaderboardCategory selectedCategory;

  const LeaderboardState({
    this.entries = const [],
    this.selectedCategory = LeaderboardCategory.speed,
  });

  LeaderboardState copyWith({
    List<LeaderboardEntry>? entries,
    LeaderboardCategory? selectedCategory,
  }) =>
      LeaderboardState(
        entries: entries ?? this.entries,
        selectedCategory: selectedCategory ?? this.selectedCategory,
      );
}

// [LEAD-003]
class LeaderboardNotifier extends AsyncNotifier<LeaderboardState> {
  final _log = AppLogger('Leaderboard');

  @override
  Future<LeaderboardState> build() async {
    _log.info('build');
    final entries = await _fetchEntries();
    return LeaderboardState(entries: entries);
  }

  // [LEAD-004]
  Future<List<LeaderboardEntry>> _fetchEntries() async {
    final now = DateTime.now();
    final yearMonth = '${now.year}-${now.month.toString().padLeft(2, '0')}';
    _log.info('fetchEntries: month=$yearMonth');
    final res = await SupabaseConfig.client
        .rpc('get_monthly_leaderboard', params: {'p_year_month': yearMonth, 'p_limit': 10});
    final rows = (res as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
    var entries = rows
        .map((m) {
          final clean = Map<String, dynamic>.from(m);
          if (clean[SupabaseSchema.colAvatarUrl] != null) {
            clean[SupabaseSchema.colAvatarUrl] = SupabaseConfig.normalizeStorageUrl(clean[SupabaseSchema.colAvatarUrl] as String?);
          }
          return LeaderboardEntry.fromJson(clean);
        })
        .toList();
    _sortAndRank(entries, state.asData?.value?.selectedCategory ?? LeaderboardCategory.speed);
    return entries;
  }

  void setCategory(LeaderboardCategory category) {
    final current = state.asData?.value;
    if (current == null || current.selectedCategory == category) return;
    _log.info('setCategory: ${leaderboardCategoryLabel(category)}');
    final entries = List<LeaderboardEntry>.from(current.entries);
    _sortAndRank(entries, category);
    state = AsyncData(current.copyWith(entries: entries, selectedCategory: category));
  }

  void _sortAndRank(List<LeaderboardEntry> entries, LeaderboardCategory category) {
    switch (category) {
      case LeaderboardCategory.speed:
        entries.sort((a, b) => b.maxSpeedKmh.compareTo(a.maxSpeedKmh));
      case LeaderboardCategory.distance:
        entries.sort((a, b) => b.totalDistanceM.compareTo(a.totalDistanceM));
      case LeaderboardCategory.score:
        entries.sort((a, b) => b.score.compareTo(a.score));
    }
    for (var i = 0; i < entries.length; i++) {
      entries[i] = entries[i].withRank(i + 1);
    }
  }
}

// [LEAD-005]
final leaderboardProvider = AsyncNotifierProvider<LeaderboardNotifier, LeaderboardState>(
  LeaderboardNotifier.new,
);
