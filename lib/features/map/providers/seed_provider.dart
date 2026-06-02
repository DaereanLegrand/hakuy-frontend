import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('SeedProvider');

final dailySeedProvider = FutureProvider<String?>((ref) async {
  final now = DateTime.now().toUtc();
  final dateStr =
      '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

  try {
    final res = await SupabaseConfig.client
        .from('daily_prisma_seeds')
        .select('seed')
        .eq('created_at', dateStr)
        .single();

    return res['seed'] as String;
  } catch (e) {
    _log.error('No daily seed for $dateStr: $e');
    return null;
  }
});
