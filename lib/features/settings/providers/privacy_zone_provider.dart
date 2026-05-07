import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';
import '../../map/providers/map_data_provider.dart';

final _log = AppLogger('PrivacyZones');

// [PRIV-001] PrivacyZone — a geofenced area where the user's trail data is redacted from public view.
class PrivacyZone {
  final String id;
  final String name;
  final LatLng location;
  final double radiusM;
  final bool isActive;

  const PrivacyZone({
    required this.id,
    required this.name,
    required this.location,
    required this.radiusM,
    this.isActive = true,
  });

  factory PrivacyZone.fromJson(Map<String, dynamic> json) {
    return PrivacyZone(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      location: parseGeography(json['location']),
      radiusM: (json['radius_m'] as num?)?.toDouble() ?? 100.0,
      isActive: json['is_active'] as bool? ?? true,
    );
  }
}

// [PRIV-002] PrivacyZoneState — immutable state for the privacy zone list.
class PrivacyZoneState {
  final List<PrivacyZone> zones;
  final bool loading;
  final String? error;

  const PrivacyZoneState({
    this.zones = const [],
    this.loading = false,
    this.error,
  });

  PrivacyZoneState copyWith({
    List<PrivacyZone>? zones,
    bool? loading,
    String? error,
  }) =>
      PrivacyZoneState(
        zones: zones ?? this.zones,
        loading: loading ?? this.loading,
        error: error,
      );
}

// [PRIV-003] PrivacyZoneNotifier — manages CRUD for the current user's privacy zones.
class PrivacyZoneNotifier extends StateNotifier<PrivacyZoneState> {
  PrivacyZoneNotifier() : super(const PrivacyZoneState());

  // [PRIV-004] fetchZones — loads the current user's privacy zones from Supabase.
  Future<void> fetchZones() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return;

    state = state.copyWith(loading: true, error: null);
    try {
      final res = await SupabaseConfig.client
          .from('privacy_zones')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: true);

      final rows = res as List<dynamic>? ?? [];
      final zones = rows
          .map((r) => PrivacyZone.fromJson(r as Map<String, dynamic>))
          .toList();

      state = state.copyWith(zones: zones, loading: false);
      _log.info('Loaded ${zones.length} privacy zones');
    } catch (e) {
      _log.error('fetchZones error: $e');
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  // [PRIV-005] addZone — inserts a new privacy zone at the given location.
  Future<bool> addZone({
    required String name,
    required double latitude,
    required double longitude,
    double radiusM = 100.0,
  }) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return false;

    try {
      await SupabaseConfig.client.from('privacy_zones').insert({
        'user_id': user.id,
        'name': name,
        'location': 'POINT($longitude $latitude)',
        'radius_m': radiusM,
        'is_active': true,
      });

      await fetchZones();
      _log.info('Added privacy zone: $name');
      return true;
    } catch (e) {
      _log.error('addZone error: $e');
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  // [PRIV-006] deleteZone — deletes a privacy zone by id.
  Future<bool> deleteZone(String id) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return false;

    try {
      await SupabaseConfig.client
          .from('privacy_zones')
          .delete()
          .eq('id', id)
          .eq('user_id', user.id);

      state = state.copyWith(
        zones: state.zones.where((z) => z.id != id).toList(),
      );
      _log.info('Deleted privacy zone: $id');
      return true;
    } catch (e) {
      _log.error('deleteZone error: $e');
      state = state.copyWith(error: e.toString());
      return false;
    }
  }
}

// [PRIV-007] privacyZoneProvider — Riverpod provider for privacy zone state.
final privacyZoneProvider =
    StateNotifierProvider<PrivacyZoneNotifier, PrivacyZoneState>(
  (_) => PrivacyZoneNotifier(),
);
