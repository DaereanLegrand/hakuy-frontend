import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/privacy_zone.dart';
import '../../../shared/services/supabase_config.dart';
import '../../map/providers/map_data_provider.dart';

final _log = AppLogger('PrivacyZones');

class PrivacyZoneNotifier extends AsyncNotifier<List<PrivacyZone>> {
  @override
  Future<List<PrivacyZone>> build() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return [];
    return _fetchZones(user.id);
  }

  Future<List<PrivacyZone>> _fetchZones(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.privacyZones)
        .select()
        .eq(SupabaseSchema.colUserId, userId)
        .order(SupabaseSchema.colCreatedAt, ascending: true);

    final rows = res as List<dynamic>? ?? [];
    final zones = rows.map((r) {
      final json = r as Map<String, dynamic>;
      final loc = parseGeography(json['location']);
      return PrivacyZone(
        id: json['id'] as String,
        name: json['name'] as String? ?? '',
        latitude: loc.latitude,
        longitude: loc.longitude,
        radiusM: (json['radius_m'] as num?)?.toDouble() ?? 100.0,
        isActive: json['is_active'] as bool? ?? true,
      );
    }).toList();

    _log.info('Loaded ${zones.length} privacy zones');
    return zones;
  }

  Future<bool> addZone({
    required String name,
    required double latitude,
    required double longitude,
    double radiusM = 100.0,
  }) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return false;

    try {
      await SupabaseConfig.client.from(SupabaseSchema.privacyZones).insert({
        'user_id': user.id,
        'name': name,
        'location': 'POINT($longitude $latitude)',
        'radius_m': radiusM,
        'is_active': true,
      });

      ref.invalidateSelf();
      _log.info('Added privacy zone: $name');
      return true;
    } catch (e) {
      _log.error('addZone error: $e');
      state = AsyncError(e.toAppError(), StackTrace.current);
      return false;
    }
  }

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
    } catch (e) {
      _log.error('deleteZone error: $e');
      state = AsyncError(e.toAppError(), StackTrace.current);
      return false;
    }
  }
}

final privacyZoneProvider =
    AsyncNotifierProvider<PrivacyZoneNotifier, List<PrivacyZone>>(
  PrivacyZoneNotifier.new,
);
