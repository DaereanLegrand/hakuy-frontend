import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('SeedProvider');

final dailySeedProvider = FutureProvider<String?>((ref) async {
  // Cron refreshes at 04:59 UTC (23:59 Peru time), so use Peru timezone
  // to query the correct day's seed.
  final peruOffset = const Duration(hours: -5);
  final now = DateTime.now().toUtc().add(peruOffset);
  final dateStr =
      '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

  try {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.dailyPrismaSeeds)
        .select(SupabaseSchema.colSeed)
        .eq(SupabaseSchema.colCreatedAt, dateStr)
        .single();

    return res['seed'] as String;
  } catch (e, st) {
    _log.warn('No daily seed for $dateStr', e, st);
    return null;
  }
});
