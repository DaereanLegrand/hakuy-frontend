import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('SeedProvider');

final dailySeedProvider = FutureProvider<String?>((ref) async {
  final now = DateTime.now().toUtc();
  final dateStr =
      '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

  try {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.dailyPrismaSeeds)
        .select(SupabaseSchema.colSeed)
        .eq(SupabaseSchema.colCreatedAt, dateStr)
        .single();

    final seed = res['seed'] as String;
    debugPrint('[JUEGA][SEED] resolved for $dateStr: seed=$seed');
    return seed;
  } catch (e) {
    debugPrint('[JUEGA][SEED] failed for $dateStr: $e');
    _log.error('No daily seed for $dateStr: $e');
    return null;
  }
});
