import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('SeedProvider');

/// [S-CQ-017] Game-day string (YYYY-MM-DD) for a UTC instant.
///
/// The daily seed is stored with `created_at = CURRENT_DATE` — the database
/// runs with TimeZone = UTC, so `CURRENT_DATE` is the UTC date. The client
/// must derive the day string from UTC too; the old Peru UTC−5 hardcode made
/// it query a different day than the server stored (misaligned between
/// 23:00–23:59 Peru time). Game day = UTC day (approved product decision).
String seedDateString(DateTime utcNow) {
  final month = utcNow.month.toString().padLeft(2, '0');
  final day = utcNow.day.toString().padLeft(2, '0');
  return '${utcNow.year}-$month-$day';
}

final dailySeedProvider = FutureProvider<String?>((ref) async {
  // [S-CQ-017] Query by UTC date, consistent with the DB's CURRENT_DATE.
  final dateStr = seedDateString(DateTime.now().toUtc());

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
