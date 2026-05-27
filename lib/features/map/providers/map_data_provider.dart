import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';
import '../../social/providers/social_feed_provider.dart';

final _log = AppLogger('MapData');

// [MAPD-001] parseGeography — Parses a PostGIS geography column value.
/// Handles both GeoJSON (`{"type":"Point","coordinates":[lng,lat]}`)
/// and EWKB hex strings (`0101000020E6100000...`).
LatLng parseGeography(dynamic raw) {
  if (raw == null) return const LatLng(0, 0);

  // GeoJSON format
  if (raw is Map<String, dynamic>) {
    final coords = raw['coordinates'] as List<dynamic>?;
    if (coords != null && coords.length >= 2) {
      final lat = (coords[1] as num).toDouble();
      final lng = (coords[0] as num).toDouble();
      return LatLng(lat, lng);
    }
    return const LatLng(0, 0);
  }

  // EWKB hex string format (e.g. "0101000020E61000003C4ED1915CE251C0...")
  if (raw is String) {
    try {
      final hex = raw.trim();
      // Minimum valid EWKB Point: 1(byteOrder)+1(header)+4(type)+8(x)+8(y)=42 hex chars
      if (hex.length < 42) return const LatLng(0, 0);
      // Guard against odd-length hex strings to prevent RangeError in substring
      if (hex.length % 2 != 0) return const LatLng(0, 0);

      final bytes = <int>[];
      for (int i = 0; i < hex.length; i += 2) {
        bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
      }

      final byteData = ByteData.sublistView(Uint8List.fromList(bytes));

      // Byte 0: byte order (1 = little endian)
      final littleEndian = byteData.getUint8(0) == 1;
      final endian = littleEndian ? Endian.little : Endian.big;

      // Bytes 1-4: geometry type with SRID flag
      final type = byteData.getUint32(1, endian);
      final hasSrid = (type & 0x20000000) != 0;
      final geometryType = type & 0x0FFFFFFF;

      if (geometryType != 1) return const LatLng(0, 0); // Only Point supported

      int offset = 5;
      if (hasSrid) offset += 4; // Skip SRID bytes

      // X = longitude, Y = latitude
      final x = byteData.getFloat64(offset, endian);
      final y = byteData.getFloat64(offset + 8, endian);

      return LatLng(y, x);
    } catch (_) {
      return const LatLng(0, 0);
    }
  }

  return const LatLng(0, 0);
}

// ── Models ────────────────────────────────────────────────────────────────────

// [MAPD-002] PitStop — a geolocated checkpoint (casual or ranked competition).
class PitStop {
  final String id;
  final LatLng location;
  final String name;
  final String type; // 'casual' | 'ranked'
  final String? challengeDescription;
  final double radiusM;

  const PitStop({
    required this.id,
    required this.location,
    required this.name,
    required this.type,
    this.challengeDescription,
    required this.radiusM,
  });

  factory PitStop.fromJson(Map<String, dynamic> json) {
    return PitStop(
      id: json['id'] as String,
      location: parseGeography(json['location']),
      name: json['name'] as String? ?? 'Pit Stop',
      type: json['type'] as String? ?? 'casual',
      challengeDescription: json['challenge_description'] as String?,
      radiusM: (json['radius_m'] as num?)?.toDouble() ?? 50.0,
    );
  }
}

// [MAPD-003] PrismaItem — a collectible prisma on the map.
class PrismaItem {
  final String id;
  final LatLng location;
  final String rarity; // 'bronce' | 'plata' | 'oro'
  final String? shape;
  final int shardValue;
  final int respawnHours;

  const PrismaItem({
    required this.id,
    required this.location,
    required this.rarity,
    this.shape,
    required this.shardValue,
    required this.respawnHours,
  });

  factory PrismaItem.fromJson(Map<String, dynamic> json) {
    return PrismaItem(
      id: json['id'] as String,
      location: parseGeography(json['location']),
      rarity: json['rarity'] as String? ?? 'bronce',
      shape: json['shape'] as String?,
      shardValue: (json['shard_value'] as num?)?.toInt() ?? 0,
      respawnHours: (json['respawn_hours'] as num?)?.toInt() ?? 1,
    );
  }
}

// [MAPD-004] PrismaCooldown — tracks when a prisma was collected and when it becomes available again.
class PrismaCooldown {
  final String prismaId;
  final DateTime collectedAt;
  final int respawnHours;

  const PrismaCooldown({
    required this.prismaId,
    required this.collectedAt,
    required this.respawnHours,
  });

  DateTime get availableAt => collectedAt.add(Duration(hours: respawnHours));

  bool get isExpired => DateTime.now().toUtc().isAfter(availableAt);

  Duration get remaining => availableAt.difference(DateTime.now());
}

// [MAPD-005] PublicTrailSegment — a GPS point from a public ride, used for trail rendering.
class PublicTrailSegment {
  final String id;
  final String rideId;
  final LatLng point;
  final double speedKmh;
  final double slopePct;
  final double intensity;

  const PublicTrailSegment({
    required this.id,
    required this.rideId,
    required this.point,
    required this.speedKmh,
    required this.slopePct,
    required this.intensity,
  });

  factory PublicTrailSegment.fromJson(Map<String, dynamic> json) {
    return PublicTrailSegment(
      id: json['id'] as String,
      rideId: json['ride_id'] as String,
      point: parseGeography(json['point']),
      speedKmh: (json['speed_kmh'] as num?)?.toDouble() ?? 0,
      slopePct: (json['slope_pct'] as num?)?.toDouble() ?? 0,
      intensity: (json['intensity'] as num?)?.toDouble() ?? 0,
    );
  }
}

// ── State ─────────────────────────────────────────────────────────────────────

// [MAPD-006] MapDataState — holds all map-rendered entities and per-user prisma cooldowns.
class MapDataState {
  final List<PitStop> pitStops;
  final List<PrismaItem> prismas;
  final List<PublicTrailSegment> publicTrails;
  final Map<String, PrismaCooldown> prismaCooldowns; // prismaId -> cooldown
  final bool loading;
  final String? error;

  const MapDataState({
    this.pitStops = const [],
    this.prismas = const [],
    this.publicTrails = const [],
    this.prismaCooldowns = const {},
    this.loading = false,
    this.error,
  });

  // [MAPD-007] copyWith — immutable state mutation.
  MapDataState copyWith({
    List<PitStop>? pitStops,
    List<PrismaItem>? prismas,
    List<PublicTrailSegment>? publicTrails,
    Map<String, PrismaCooldown>? prismaCooldowns,
    bool? loading,
    String? error,
  }) =>
      MapDataState(
        pitStops: pitStops ?? this.pitStops,
        prismas: prismas ?? this.prismas,
        publicTrails: publicTrails ?? this.publicTrails,
        prismaCooldowns: prismaCooldowns ?? this.prismaCooldowns,
        loading: loading ?? this.loading,
        error: error,
      );

  // [MAPD-008] isPrismaOnCooldown — true if prisma has an active (non-expired) cooldown.
  bool isPrismaOnCooldown(String prismaId) {
    final cd = prismaCooldowns[prismaId];
    if (cd == null) return false;
    return !cd.isExpired;
  }

  // [MAPD-009] getPrismaCooldown — returns the cooldown entry for a prisma, or null.
  PrismaCooldown? getPrismaCooldown(String prismaId) => prismaCooldowns[prismaId];
}

// ── Notifier ──────────────────────────────────────────────────────────────────

// [MAPD-010] MapDataNotifier — manages fetching map data (prismas, pit-stops, trails, cooldowns)
// and orchestrating prisma collection with optimistic UI updates.
class MapDataNotifier extends StateNotifier<MapDataState> {
  MapDataNotifier(this._ref) : super(const MapDataState());

  final Ref _ref;
  final Set<String> _collecting = {};

  // Radius-based prisma querying state (see [CONST-006B])
  LatLng? _lastFetchPos;
  List<PrismaItem> _cachedPrismas = [];
  bool _trailsLoaded = false;

  // [MAPD-011] fetchAll — loads pit stops eagerly; prismas and trails deferred to GPS stream.
  Future<void> fetchAll() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final pitStops = await _fetchPitStops();

      _log.info('Loaded ${pitStops.length} pit stops (prismas + trails deferred)');

      state = state.copyWith(
        pitStops: pitStops,
        loading: false,
      );
    } catch (e) {
      _log.error('fetchAll error: $e');
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  // [MAPD-012] _fetchPitStops — queries active pit stops from Supabase.
  Future<List<PitStop>> _fetchPitStops() async {
    try {
      final res = await SupabaseConfig.client
          .from('pit_stops')
          .select()
          .eq('is_active', true)
          .limit(500);

      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => PitStop.fromJson(r as Map<String, dynamic>)).toList();
    } catch (e) {
      _log.warn('Pit stops error: $e');
      return state.pitStops;
    }
  }

  // [MAPD-013] fetchPrismasInRadius — calls the get_prismas_in_radius RPC for spatial queries.
  /// Uses GiST-indexed ST_DWithin on the server. Falls back to stale cache on error.
  Future<List<PrismaItem>> fetchPrismasInRadius(LatLng pos, double radiusM) async {
    try {
      final res = await SupabaseConfig.client.rpc('get_prismas_in_radius', params: {
        'p_lat': pos.latitude,
        'p_lng': pos.longitude,
        'p_radius_m': radiusM,
      });

      final rows = res as List<dynamic>? ?? [];
      final prismas = rows.map((r) => PrismaItem.fromJson(r as Map<String, dynamic>)).toList();
      _log.info('fetchPrismasInRadius: ${prismas.length} prismas within ${radiusM.toInt()}m');
      return prismas;
    } catch (e) {
      _log.warn('fetchPrismasInRadius error: $e');
      return _cachedPrismas; // keep stale cache
    }
  }

  // [MAPD-013B] refreshPrismasIfNeeded — the core radius-based algorithm.
  /// Called on every GPS update. Re-queries DB when user moves beyond REFRESH_THRESHOLD.
  /// On every call, filters the cache to VIEW_RADIUS and updates state.prismas.
  Future<void> refreshPrismasIfNeeded(LatLng pos) async {
    // Check threshold or first fetch
    final shouldFetch = _lastFetchPos == null ||
        Geolocator.distanceBetween(
          _lastFetchPos!.latitude, _lastFetchPos!.longitude,
          pos.latitude, pos.longitude,
        ) >= AppConstants.prismaRefreshThreshold;

    if (shouldFetch) {
      _lastFetchPos = pos; // mark immediately to prevent concurrent re-fetches
      _cachedPrismas = await fetchPrismasInRadius(pos, AppConstants.prismaFetchRadius);

      // Refresh cooldowns for new cache (merge with existing)
      if (_cachedPrismas.isNotEmpty) {
        final cooldowns = await _fetchPrismaCooldowns(_cachedPrismas);
        final merged = Map<String, PrismaCooldown>.from(state.prismaCooldowns);
        merged.addAll(cooldowns);
        state = state.copyWith(prismaCooldowns: merged);
      }
    }

    // Filter cache to view radius on every call
    final visible = _cachedPrismas.where((p) {
      final d = Geolocator.distanceBetween(
        pos.latitude, pos.longitude,
        p.location.latitude, p.location.longitude,
      );
      return d <= AppConstants.prismaViewRadius;
    }).toList();

    state = state.copyWith(prismas: visible);
  }

  // [MAPD-013C] refreshPublicTrailsIfNeeded — loads public trails once on first GPS fix.
  Future<void> refreshPublicTrailsIfNeeded() async {
    if (_trailsLoaded) return;
    _trailsLoaded = true;
    try {
      final trails = await _fetchPublicTrails();
      state = state.copyWith(publicTrails: trails);
    } catch (e) {
      _log.warn('refreshPublicTrailsIfNeeded error: $e');
    }
  }

  // [MAPD-014] _fetchPrismaCooldowns — loads the current user's collection history from user_prisma_collections
  // and builds PrismaCooldown objects using each prisma's respawn_hours from the prisma list.
  Future<Map<String, PrismaCooldown>> _fetchPrismaCooldowns(List<PrismaItem> prismas) async {
    final user = SupabaseConfig.currentUser;
    if (user == null || prismas.isEmpty) {
      _log.info('_fetchPrismaCooldowns: user=$user, prismas.length=${prismas.length} → returning empty');
      return {};
    }

    try {
      final prismaIds = prismas.map((p) => p.id).toList();
      _log.info('_fetchPrismaCooldowns: querying ${prismaIds.length} prismas for user ${user.id.substring(0,8)}');

      final res = await SupabaseConfig.client
          .from('user_prisma_collections')
          .select('prisma_id, collected_at, shard_value')
          .eq('user_id', user.id)
          .inFilter('prisma_id', prismaIds);

      final rows = res as List<dynamic>? ?? [];
      _log.info('_fetchPrismaCooldowns: got ${rows.length} collection records from DB');

      final map = <String, PrismaCooldown>{};
      for (final row in rows) {
        final prismaId = row['prisma_id'] as String?;
        final collectedAt = DateTime.tryParse(row['collected_at'] as String? ?? '');
        if (prismaId == null || collectedAt == null) {
          _log.warn('  ⚠️ skipping row: prismaId=$prismaId collectedAt=${row['collected_at']}');
          continue;
        }
        final prisma = prismas.firstWhere(
          (p) => p.id == prismaId,
          orElse: () => const PrismaItem(id: '', location: LatLng(0, 0), rarity: 'common', shardValue: 0, respawnHours: 1),
        );
        if (prisma.id.isEmpty) {
          _log.warn('  ⚠️ skipping: prisma $prismaId not found in local list');
          continue;
        }
        map[prismaId] = PrismaCooldown(
          prismaId: prismaId,
          collectedAt: collectedAt,
          respawnHours: prisma.respawnHours,
        );
        _log.info('  🔒 loaded cooldown: ${prismaId.substring(0,8)} ${prisma.rarity} collected=${collectedAt.toIso8601String()} respawn=${prisma.respawnHours}h expired=${map[prismaId]!.isExpired}');
      }
      return map;
    } catch (e) {
      _log.warn('Cooldown fetch error: $e');
      return state.prismaCooldowns;
    }
  }

  // [MAPD-015] _fetchPublicTrails — loads public trail segments from the public_trails view.
  Future<List<PublicTrailSegment>> _fetchPublicTrails() async {
    try {
      final res = await SupabaseConfig.client
          .from('public_trails')
          .select()
          .order('recorded_at', ascending: false)
          .limit(2000);

      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => PublicTrailSegment.fromJson(r as Map<String, dynamic>)).toList();
    } catch (e) {
      _log.warn('Public trails error: $e');
      return state.publicTrails;
    }
  }

  // [MAPD-016] collectPrisma — auto-collects a prisma when the user is within range.
  /// Flow: (1) optimistic cooldown → (2) DB upsert → (3) increment shards (via RPC) → (4) social feed (non-critical).
  /// On critical DB failure, the optimistic cooldown is reverted.
  /// Returns true if the DB persistence succeeded.
  Future<bool> collectPrisma(String prismaId, int shardValue, int respawnHours, {String rarity = 'bronce'}) async {
    if (_collecting.contains(prismaId)) {
      _log.info('⚠️ collectPrisma skipped: $prismaId already being collected');
      return false;
    }

    // Safety: reject if this prisma is already on cooldown
    if (state.isPrismaOnCooldown(prismaId)) {
      _log.info('⚠️ collectPrisma BLOCKED: $prismaId is on cooldown');
      return false;
    }

    _collecting.add(prismaId);

    final user = SupabaseConfig.currentUser;
    if (user == null) {
      _log.info('⚠️ collectPrisma skipped: no authenticated user');
      _collecting.remove(prismaId);
      return false;
    }

    final collectedAt = DateTime.now().toUtc();

    // 1. Optimistic UI — register local cooldown FIRST so the marker ghosts immediately
    _log.info('🔒 Setting cooldown for $prismaId (respawn: ${respawnHours}h, value: +$shardValue)');
    final updatedCooldowns = Map<String, PrismaCooldown>.from(state.prismaCooldowns);
    updatedCooldowns[prismaId] = PrismaCooldown(
      prismaId: prismaId,
      collectedAt: collectedAt,
      respawnHours: respawnHours,
    );
    state = state.copyWith(prismaCooldowns: updatedCooldowns);

    try {
      // 2. Upsert collection log — use composite unique constraint for conflict detection
      _log.info('💾 Upserting collection log for $prismaId');
      await SupabaseConfig.client.from('user_prisma_collections').upsert({
        'user_id': user.id,
        'prisma_id': prismaId,
        'collected_at': collectedAt.toIso8601String(),
        'shard_value': shardValue,
      }, onConflict: 'user_id, prisma_id');

      // 3. Increment profile shards atomically via RPC
      _log.info('💎 Incrementing shards by $shardValue (RPC)');
      await SupabaseConfig.client.rpc('increment_prisma_shards', params: {
        'p_user_id': user.id,
        'p_amount': shardValue,
      });

      // 4. Insert social feed event (non-critical — do not block UI on failure)
      try {
        await _ref.read(socialFeedProvider.notifier).insertPrismaFeedEvent(
          prismaId: prismaId,
          shardValue: shardValue,
          rarity: rarity,
          isPublic: false,
        );
      } catch (feedError) {
        _log.warn('⚠️ social_feed insert failed (non-critical): $feedError');
      }

      _log.info('✅ Collected prisma $prismaId (+$shardValue shards)');
      return true;
    } catch (e) {
      _log.error('collectPrisma DB error — reverting cooldown: $e');
      // On critical DB failure, revert the optimistic cooldown so the user can retry
      final reverted = Map<String, PrismaCooldown>.from(state.prismaCooldowns);
      reverted.remove(prismaId);
      state = state.copyWith(prismaCooldowns: reverted);
      return false;
    } finally {
      _collecting.remove(prismaId);
    }
  }
}

// [MAPD-017] mapDataProvider — Riverpod provider for map data state.
final mapDataProvider = StateNotifierProvider<MapDataNotifier, MapDataState>(
  (ref) => MapDataNotifier(ref),
);
