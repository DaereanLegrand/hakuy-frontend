import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/pit_stop.dart';
import '../../../shared/models/prisma_item.dart';
import '../../../shared/models/prisma_cooldown.dart';
import '../../../shared/models/public_trail_segment.dart';
import '../../../shared/services/supabase_config.dart';
import '../utils/prisma_generator.dart';

final _log = AppLogger('MapData');

/// [MAPD-001] parseGeography — Parses a PostGIS geography column value.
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

/// [MAPD-001B] parseLineStringGeography — Parses a PostGIS LINESTRING column value.
/// Handles GeoJSON (`{"type":"LineString","coordinates":[[lng,lat],...]}`)
/// and EWKB hex strings.
List<LatLng> parseLineStringGeography(dynamic raw) {
  if (raw == null) {
    _log.warn('parseLineStringGeography: raw is null');
    return [];
  }

  // GeoJSON format
  if (raw is Map<String, dynamic>) {
    if (raw['type'] != 'LineString') {
      _log.warn('parseLineStringGeography: unexpected GeoJSON type=${raw['type']}');
      return [];
    }
    final coords = raw['coordinates'] as List<dynamic>?;
    if (coords == null || coords.isEmpty) {
      _log.warn('parseLineStringGeography: GeoJSON has no coordinates');
      return [];
    }
    final points = coords.map((c) {
      final lng = (c[0] as num).toDouble();
      final lat = (c[1] as num).toDouble();
      return LatLng(lat, lng);
    }).toList();
    _log.info('parseLineStringGeography: GeoJSON ${points.length} points');
    return points;
  }

  // EWKB hex string format
  if (raw is String) {
    try {
      final hex = raw.trim();
      if (hex.length < 50) {
        _log.warn('parseLineStringGeography: EWKB hex too short len=${hex.length}');
        return [];
      }
      if (hex.length % 2 != 0) {
        _log.warn('parseLineStringGeography: EWKB hex odd length');
        return [];
      }

      final bytes = <int>[];
      for (int i = 0; i < hex.length; i += 2) {
        bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
      }

      final byteData = ByteData.sublistView(Uint8List.fromList(bytes));
      final littleEndian = byteData.getUint8(0) == 1;
      final endian = littleEndian ? Endian.little : Endian.big;

      final type = byteData.getUint32(1, endian);
      final hasSrid = (type & 0x20000000) != 0;
      final geometryType = type & 0x0FFFFFFF;

      if (geometryType != 2) {
        _log.warn('parseLineStringGeography: EWKB unsupported type=$geometryType');
        return [];
      }

      int offset = 5;
      if (hasSrid) offset += 4;

      final numPoints = byteData.getUint32(offset, endian);
      if (numPoints > 100000) {
        _log.warn('parseLineStringGeography: EWKB suspicious point count=$numPoints');
        return [];
      }
      offset += 4;

      final result = <LatLng>[];
      for (int i = 0; i < numPoints; i++) {
        final x = byteData.getFloat64(offset, endian);     // longitude
        final y = byteData.getFloat64(offset + 8, endian); // latitude
        result.add(LatLng(y, x));
        offset += 16;
      }

      _log.info('parseLineStringGeography: EWKB ${result.length} points');
      return result;
    } catch (e, st) {
      _log.warn('parseLineStringGeography: EWKB parse failed', e, st);
      return [];
    }
  }

  _log.warn('parseLineStringGeography: unknown format type=${raw.runtimeType}');
  return [];
}

// ── State ─────────────────────────────────────────────────────────────────────

// [MAPD-006] MapDataState — holds all map-rendered entities and per-user prisma cooldowns.
class MapDataState {
  final List<PitStop> pitStops;
  final List<PrismaItem> prismas;
  final List<PublicTrailSegment> publicTrails;
  final Map<String, PrismaCooldown> prismaCooldowns;

  const MapDataState({
    this.pitStops = const [],
    this.prismas = const [],
    this.publicTrails = const [],
    this.prismaCooldowns = const {},
  });

  // [MAPD-007]
  MapDataState copyWith({
    List<PitStop>? pitStops,
    List<PrismaItem>? prismas,
    List<PublicTrailSegment>? publicTrails,
    Map<String, PrismaCooldown>? prismaCooldowns,
  }) =>
      MapDataState(
        pitStops: pitStops ?? this.pitStops,
        prismas: prismas ?? this.prismas,
        publicTrails: publicTrails ?? this.publicTrails,
        prismaCooldowns: prismaCooldowns ?? this.prismaCooldowns,
      );

  // [MAPD-008]
  bool isPrismaOnCooldown(String prismaId) {
    final cd = prismaCooldowns[prismaId];
    if (cd == null) return false;
    return !cd.isExpired;
  }

  // [MAPD-009]
  PrismaCooldown? getPrismaCooldown(String prismaId) => prismaCooldowns[prismaId];
}

// ── Notifier ──────────────────────────────────────────────────────────────────

// [MAPD-010] MapDataNotifier — manages fetching map data (prismas, pit-stops, trails, cooldowns)
// and orchestrating prisma collection with optimistic UI updates.
class MapDataNotifier extends AsyncNotifier<MapDataState> {
  @override
  Future<MapDataState> build() async {  // [MAPD-011]
    try {
      final pitStops = await _fetchPitStops();

      _log.info('Loaded ${pitStops.length} pit stops (prismas deferred to GPS)');

      final cooldowns = await _fetchPrismaCooldowns();

      final prismas = _pendingPrismas ?? [];
      if (_pendingPrismas != null) {
        _log.info('build: recovered ${prismas.length} pending prismas');
        _pendingPrismas = null;
      }

      return MapDataState(pitStops: pitStops, prismaCooldowns: cooldowns, prismas: prismas);
    } catch (e) {
      _log.error('fetchAll error: $e');
      throw e.toAppError();
    }
  }

  final Set<String> _collecting = {};

  // Radius-based prisma querying state (see [CONST-006B])
  LatLng? _lastFetchPos;
  List<PrismaItem> _cachedPrismas = [];
  bool _trailsLoaded = false;
  List<PrismaItem>? _pendingPrismas;

  Future<void> fetchCooldowns() async {
    final cooldowns = await _fetchPrismaCooldowns();
    final current = state.valueOrNull;
    if (current != null) {
      state = AsyncData(current.copyWith(prismaCooldowns: cooldowns));
    }
  }

  // [MAPD-012] _fetchPitStops — queries active pit stops from Supabase.
  Future<List<PitStop>> _fetchPitStops() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.pitStops)
          .select()
          .eq(SupabaseSchema.colIsActive, true)
          .limit(500);

      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => PitStop.fromJson(r as Map<String, dynamic>)).toList();
    } catch (e) {
      _log.warn('Pit stops error: $e');
      return state.valueOrNull?.pitStops ?? [];
    }
  }

  // [MAPD-013B] refreshPrismasIfNeeded — regenerates prismas from daily seed when user moves.
  /// Called on every GPS update. Regenerates prismas locally using PrismaGenerator
  /// when user moves beyond REFRESH_THRESHOLD (RADIUS/2). Filters to VIEW_RADIUS.
  void refreshPrismasIfNeeded(LatLng pos, String seed) {
    final shouldRefresh = _lastFetchPos == null ||
        Geolocator.distanceBetween(
          _lastFetchPos!.latitude, _lastFetchPos!.longitude,
          pos.latitude, pos.longitude,
        ) >= AppConstants.prismaRefreshThreshold;

    if (shouldRefresh) {
      _lastFetchPos = pos;
      _cachedPrismas = PrismaGenerator.generate(
        seed: seed,
        center: pos,
        radiusM: AppConstants.prismaViewRadius,
      );
      _log.info('refreshPrismasIfNeeded: generated ${_cachedPrismas.length} prismas for seed=$seed');
    }

    final visible = _cachedPrismas.where((p) {
      final d = Geolocator.distanceBetween(
        pos.latitude, pos.longitude,
        p.location.latitude, p.location.longitude,
      );
      return d <= AppConstants.prismaViewRadius;
    }).toList();

    final current = state.valueOrNull;
    if (current != null) {
      _log.info('refreshPrismasIfNeeded: applying ${visible.length} prismas to live state');
      state = AsyncData(current.copyWith(prismas: visible));
    } else {
      _pendingPrismas = visible;
      _log.info('refreshPrismasIfNeeded: state is loading, stashed ${visible.length} prismas in _pendingPrismas');
    }
  }

  // [MAPD-013C] refreshPublicTrailsIfNeeded — loads public trails once on first GPS fix.
  Future<void> refreshPublicTrailsIfNeeded() async {
    if (_trailsLoaded) return;
    _trailsLoaded = true;
    try {
      final trails = await _fetchPublicTrails();
      final current = state.valueOrNull;
      if (current != null) {
        state = AsyncData(current.copyWith(publicTrails: trails));
      }
    } catch (e) {
      _log.warn('refreshPublicTrailsIfNeeded error: $e');
    }
  }

  // [MAPD-014] _fetchPrismaCooldowns — loads the current user's collection history.
  /// Queries user_prisma_collections for all cooldowns, reading respawn_hours
  /// directly from the row (no longer needs a PrismaItem lookup).
  Future<Map<String, PrismaCooldown>> _fetchPrismaCooldowns() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) {
      _log.info('_fetchPrismaCooldowns: no user → returning empty');
      return {};
    }

    try {
      _log.info('_fetchPrismaCooldowns: querying for user ${user.id.substring(0, 8)}');

      final res = await SupabaseConfig.client
          .from(SupabaseSchema.userPrismaCollections)
          .select('${SupabaseSchema.colPrismaId}, ${SupabaseSchema.colCollectedAt}, ${SupabaseSchema.colRespawnHours}')
          .eq(SupabaseSchema.colUserId, user.id);

      final rows = res as List<dynamic>? ?? [];
      _log.info('_fetchPrismaCooldowns: got ${rows.length} collection records from DB');

      final map = <String, PrismaCooldown>{};
      for (final row in rows) {
        final prismaId = row['prisma_id'] as String?;
        final collectedAt = DateTime.tryParse(row['collected_at'] as String? ?? '');
        final respawnHours = (row['respawn_hours'] as num?)?.toInt() ?? 6;
        if (prismaId == null || collectedAt == null) {
          _log.warn('  skipping row: prismaId=$prismaId collectedAt=${row['collected_at']}');
          continue;
        }
        map[prismaId] = PrismaCooldown(
          prismaId: prismaId,
          collectedAt: collectedAt,
          respawnHours: respawnHours,
        );
        _log.info('  loaded cooldown: ${prismaId.substring(0, 8)} collected=${collectedAt.toIso8601String()} respawn=${respawnHours}h expired=${map[prismaId]!.isExpired}');
      }
      return map;
    } catch (e) {
      _log.warn('Cooldown fetch error: $e');
      return state.valueOrNull?.prismaCooldowns ?? {};
    }
  }

  // [MAPD-015] _fetchPublicTrails — loads public trail segments from the public_trails view.
  Future<List<PublicTrailSegment>> _fetchPublicTrails() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.publicTrails)
          .select()
          .order(SupabaseSchema.colRecordedAt, ascending: false)
          .limit(2000);

      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => PublicTrailSegment.fromJson(r as Map<String, dynamic>)).toList();
    } catch (e) {
      _log.warn('Public trails error: $e');
      return state.valueOrNull?.publicTrails ?? [];
    }
  }

  // [MAPD-016] collectPrisma — auto-collects a prisma when the user is within range.
  /// Flow: (1) optimistic cooldown → (2) DB upsert → (3) increment shards (via RPC) → (4) social feed (non-critical).
  /// On critical DB failure, the optimistic cooldown is reverted.
  /// Returns true if the DB persistence succeeded.
  Future<bool> collectPrisma(String prismaId, int shardValue, int respawnHours, {String rarity = 'bronce'}) async {
    if (_collecting.contains(prismaId)) {
      _log.info('skip collectPrisma: $prismaId already being collected');
      return false;
    }

    if (state.valueOrNull?.isPrismaOnCooldown(prismaId) ?? false) {
      _log.info('block collectPrisma: $prismaId is on cooldown');
      return false;
    }

    _collecting.add(prismaId);

    final user = SupabaseConfig.currentUser;
    if (user == null) {
      _log.info('skip collectPrisma: no authenticated user');
      _collecting.remove(prismaId);
      return false;
    }

    final collectedAt = DateTime.now().toUtc();

    final current = state.valueOrNull;
    if (current == null) {
      _collecting.remove(prismaId);
      return false;
    }
    final updatedCooldowns = Map<String, PrismaCooldown>.from(current.prismaCooldowns);
    updatedCooldowns[prismaId] = PrismaCooldown(
      prismaId: prismaId,
      collectedAt: collectedAt,
      respawnHours: respawnHours,
    );
    state = AsyncData(current.copyWith(prismaCooldowns: updatedCooldowns));

    try {
      await SupabaseConfig.client.from(SupabaseSchema.userPrismaCollections).upsert({
        'user_id': user.id,
        'prisma_id': prismaId,
        'collected_at': collectedAt.toIso8601String(),
        'shard_value': shardValue,
        'respawn_hours': respawnHours,
      }, onConflict: 'user_id, prisma_id');

      await SupabaseConfig.client.rpc('increment_prisma_shards', params: {
        'p_user_id': user.id,
        'p_amount': shardValue,
      });

      _log.info('collected prisma $prismaId (+$shardValue shards)');
      return true;
    } catch (e) {
      _log.error('collectPrisma DB error: $e');
      final reverted = Map<String, PrismaCooldown>.from(state.valueOrNull?.prismaCooldowns ?? {});
      reverted.remove(prismaId);
      if (state.valueOrNull != null) {
        state = AsyncData(state.valueOrNull!.copyWith(prismaCooldowns: reverted));
      }
      return false;
    } finally {
      _collecting.remove(prismaId);
    }
  }
}

// [MAPD-017] mapDataProvider — Riverpod provider for map data state.
final mapDataProvider = AsyncNotifierProvider<MapDataNotifier, MapDataState>(
  MapDataNotifier.new,
);
