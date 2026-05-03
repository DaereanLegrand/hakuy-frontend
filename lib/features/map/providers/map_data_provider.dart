import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../shared/services/supabase_config.dart';

// ── WKB / GeoJSON geography parser ────────────────────────────────────────────
/// Parses a PostGIS geography column value.
/// Handles both GeoJSON (`{"type":"Point","coordinates":[lng,lat]}`)
/// and EWKB hex strings (`0101000020E6100000...`).
LatLng parseGeography(dynamic raw) {
  if (raw == null) return const LatLng(0, 0);

  // GeoJSON format
  if (raw is Map<String, dynamic>) {
    final coords = raw['coordinates'] as List<dynamic>?;
    if (coords != null && coords.length >= 2) {
      return LatLng((coords[1] as num).toDouble(), (coords[0] as num).toDouble());
    }
    return const LatLng(0, 0);
  }

  // EWKB hex string format (e.g. "0101000020E61000003C4ED1915CE251C0...")
  if (raw is String) {
    try {
      final hex = raw.trim();
      if (hex.length < 50) return const LatLng(0, 0);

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

class PrismaItem {
  final String id;
  final LatLng location;
  final String rarity;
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

  bool get isExpired => DateTime.now().isAfter(availableAt);

  Duration get remaining => availableAt.difference(DateTime.now());
}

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

  bool isPrismaOnCooldown(String prismaId) {
    final cd = prismaCooldowns[prismaId];
    if (cd == null) return false;
    return !cd.isExpired;
  }

  PrismaCooldown? getPrismaCooldown(String prismaId) => prismaCooldowns[prismaId];
}

// ── Notifier ──────────────────────────────────────────────────────────────────
class MapDataNotifier extends StateNotifier<MapDataState> {
  MapDataNotifier() : super(const MapDataState());

  final Set<String> _collecting = {};

  Future<void> fetchAll() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final pitStops = await _fetchPitStops();
      final prismas = await _fetchPrismas();
      final publicTrails = await _fetchPublicTrails();
      final cooldowns = await _fetchPrismaCooldowns(prismas);

      if (kDebugMode) {
        print('[MapData] Loaded ${pitStops.length} pit stops, ${prismas.length} prismas, ${publicTrails.length} trail segments');
      }

      state = state.copyWith(
        pitStops: pitStops,
        prismas: prismas,
        publicTrails: publicTrails,
        prismaCooldowns: cooldowns,
        loading: false,
      );
    } catch (e) {
      if (kDebugMode) print('[MapData] fetchAll error: $e');
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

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
      if (kDebugMode) print('[MapData] Pit stops error: $e');
      return state.pitStops;
    }
  }

  Future<List<PrismaItem>> _fetchPrismas() async {
    try {
      final res = await SupabaseConfig.client
          .from('prismas')
          .select()
          .eq('is_map_visible', true)
          .limit(500);

      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => PrismaItem.fromJson(r as Map<String, dynamic>)).toList();
    } catch (e) {
      if (kDebugMode) print('[MapData] Prismas error: $e');
      return state.prismas;
    }
  }

  Future<Map<String, PrismaCooldown>> _fetchPrismaCooldowns(List<PrismaItem> prismas) async {
    final user = SupabaseConfig.currentUser;
    if (user == null || prismas.isEmpty) return {};

    try {
      final res = await SupabaseConfig.client
          .from('user_prisma_collections')
          .select('prisma_id, collected_at, shard_value')
          .eq('user_id', user.id)
          .inFilter('prisma_id', prismas.map((p) => p.id).toList());

      final rows = res as List<dynamic>? ?? [];
      final map = <String, PrismaCooldown>{};
      for (final row in rows) {
        final prismaId = row['prisma_id'] as String?;
        final collectedAt = DateTime.tryParse(row['collected_at'] as String? ?? '');
        if (prismaId == null || collectedAt == null) continue;
        final prisma = prismas.firstWhere(
          (p) => p.id == prismaId,
          orElse: () => const PrismaItem(id: '', location: LatLng(0, 0), rarity: 'common', shardValue: 0, respawnHours: 1),
        );
        if (prisma.id.isEmpty) continue;
        map[prismaId] = PrismaCooldown(
          prismaId: prismaId,
          collectedAt: collectedAt,
          respawnHours: prisma.respawnHours,
        );
      }
      return map;
    } catch (e) {
      if (kDebugMode) print('[MapData] Cooldown fetch error: $e');
      return state.prismaCooldowns;
    }
  }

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
      if (kDebugMode) print('[MapData] Public trails error: $e');
      return state.publicTrails;
    }
  }

  /// Auto-collect a prisma when the user is within range.
  /// Inserts into user_prisma_collections, increments profile shards, inserts social feed.
  Future<void> collectPrisma(String prismaId, int shardValue, int respawnHours) async {
    if (_collecting.contains(prismaId)) return;
    _collecting.add(prismaId);

    final user = SupabaseConfig.currentUser;
    if (user == null) {
      _collecting.remove(prismaId);
      return;
    }

    try {
      // 1. Upsert collection log (unique constraint handles overwrite)
      await SupabaseConfig.client.from('user_prisma_collections').upsert({
        'user_id': user.id,
        'prisma_id': prismaId,
        'collected_at': DateTime.now().toIso8601String(),
        'shard_value': shardValue,
      });

      // 2. Increment profile shards
      final profileRes = await SupabaseConfig.client
          .from('profiles')
          .select('prisma_shards')
          .eq('id', user.id)
          .single();
      final currentShards = (profileRes['prisma_shards'] as num?)?.toInt() ?? 0;
      await SupabaseConfig.client.from('profiles').update({
        'prisma_shards': currentShards + shardValue,
      }).eq('id', user.id);

      // 3. Insert social feed event
      await SupabaseConfig.client.from('social_feed').insert({
        'user_id': user.id,
        'type': 'prisma_earned',
        'payload': {
          'prisma_id': prismaId,
          'shard_value': shardValue,
        },
        'is_public': false,
      });

      // 4. Register local cooldown so UI switches to ghosted state immediately
      final updatedCooldowns = Map<String, PrismaCooldown>.from(state.prismaCooldowns);
      updatedCooldowns[prismaId] = PrismaCooldown(
        prismaId: prismaId,
        collectedAt: DateTime.now(),
        respawnHours: respawnHours,
      );
      state = state.copyWith(prismaCooldowns: updatedCooldowns);

      if (kDebugMode) print('[MapData] Collected prisma $prismaId (+$shardValue shards)');
    } catch (e) {
      if (kDebugMode) print('[MapData] collectPrisma error: $e');
    } finally {
      _collecting.remove(prismaId);
    }
  }
}

final mapDataProvider = StateNotifierProvider<MapDataNotifier, MapDataState>(
  (ref) => MapDataNotifier(),
);
