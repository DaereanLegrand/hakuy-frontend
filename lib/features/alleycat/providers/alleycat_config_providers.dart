import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('AlleyCatConfig');

// [ALLC-QR] app_config key seeded in `supabase/seed-config.sql`.
const String qrActivationMinutesBeforeKey = 'qr.activation_minutes_before';

// [ALLC-QR] How many minutes before `starts_at` the backend opens the event for
// participation (registration + arrival stamping). Backed by the general
// `app_config` tuning store (anon/authenticated SELECT). A missing row or a
// non-integer value falls back to 0 (strict open at `starts_at`) with a warn,
// so a config hiccup never blocks the client.
final alleycatActivationMinutesProvider =
    FutureProvider.autoDispose<int>((ref) async {
  try {
    final row = await SupabaseConfig.client
        .from(SupabaseSchema.appConfig)
        .select(SupabaseSchema.colConfigValue)
        .eq(SupabaseSchema.colConfigKey, qrActivationMinutesBeforeKey)
        .maybeSingle();
    final raw = row?[SupabaseSchema.colConfigValue];
    final parsed = int.tryParse(raw is String ? raw : '${raw ?? ''}');
    if (parsed == null) {
      _log.warn('activation minutes missing/invalid value=$raw');
      return 0;
    }
    return parsed;
  } catch (e, st) {
    _log.warn('activation minutes fetch failed', e, st);
    return 0;
  }
});
