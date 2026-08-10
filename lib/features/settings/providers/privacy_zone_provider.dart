import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/privacy_zone.dart'; // [PRIV-001]
import '../../../shared/services/supabase_config.dart';
import '../../../shared/utils/geography_parser.dart';
import '../../../shared/utils/input_sanitizer.dart';

final _log = AppLogger('PrivacyZones');

// [PRIV-002]
// [PRIV-003]
class PrivacyZoneNotifier extends AsyncNotifier<List<PrivacyZone>> {
  @override
  Future<List<PrivacyZone>> build() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return [];
    return _fetchZones(user.id);
  }

  // [PRIV-004]
  Future<List<PrivacyZone>> _fetchZones(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.privacyZones)
        .select()
        .eq(SupabaseSchema.colUserId, userId)
        .order(SupabaseSchema.colCreatedAt, ascending: true);

    final rows = res as List<dynamic>? ?? [];
    final zones = <PrivacyZone>[];
    for (final r in rows) {
      final json = r as Map<String, dynamic>;
      final loc = parseGeography(json['location']);
      if (loc == null) {
        // [S-CQ-007] Skip zones with unparseable locations — never (0,0).
        _log.warn('_fetchZones: skipping zone with unparseable location id=${json['id']}');
        continue;
      }
      zones.add(PrivacyZone(
        id: json['id'] as String,
        name: json['name'] as String? ?? '',
        latitude: loc.latitude,
        longitude: loc.longitude,
        radiusM: (json['radius_m'] as num?)?.toDouble() ?? 100.0,
        isActive: json['is_active'] as bool? ?? true,
      ));
    }

    _log.info('Loaded ${zones.length} privacy zones');
    return zones;
  }

  // [PRIV-005]
  Future<bool> addZone({
    required String name,
    required double latitude,
    required double longitude,
    double radiusM = 100.0,
  }) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return false;

    // [S-APP-005] Server-enforced clamp — client-side can be bypassed.
    // The authoritative enforcement is the DB CHECK constraint.
    final safeRadius = radiusM.clamp(1.0, AppConstants.maxPrivacyZoneRadiusMeters);
    final safeName = InputSanitizer.sanitize(name, maxLength: 100);

    try {
      await SupabaseConfig.client.from(SupabaseSchema.privacyZones).insert({
        'user_id': user.id,
        'name': safeName,
        'location': 'POINT($longitude $latitude)',
        'radius_m': safeRadius,
        'is_active': true,
      });

      ref.invalidateSelf();
      _log.info('Added privacy zone: $name');
      return true;
    } catch (e, st) {
      _log.error('addZone failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }

  // [PRIV-006]
  Future<bool> deleteZone(String id) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return false;

    try {
      await SupabaseConfig.client
          .from(SupabaseSchema.privacyZones)
          .delete()
          .eq(SupabaseSchema.colId, id)
          .eq(SupabaseSchema.colUserId, user.id);

      ref.invalidateSelf();
      _log.info('Deleted privacy zone: $id');
      return true;
    } catch (e, st) {
      _log.error('deleteZone failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }
}

// [PRIV-007]
final privacyZoneProvider =
    AsyncNotifierProvider<PrivacyZoneNotifier, List<PrivacyZone>>(
  PrivacyZoneNotifier.new,
);
