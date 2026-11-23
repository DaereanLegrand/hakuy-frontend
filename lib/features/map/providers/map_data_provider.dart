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
import '../../social/providers/social_feed_provider.dart';
import '../utils/prisma_generator.dart';

final _log = AppLogger('MapData');

// [MAPD-001] parseGeography — defined in lib/shared/utils/geography_parser.dart
// [MAPD-001B] parseLineStringGeography — defined in lib/shared/utils/geography_parser.dart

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
    final current = state.asData?.value;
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
      final pitStops = <PitStop>[];
      for (final r in rows) {
        final pit = PitStop.fromJson(r as Map<String, dynamic>);
        if (pit.location == null) {
          // [S-CQ-007] Drop rows with unparseable locations — never (0,0).
          _log.warn('_fetchPitStops: skipping pit stop with null location id=${pit.id}');
          continue;
        }
        pitStops.add(pit);
      }
      return pitStops;
    } catch (e) {
      _log.warn('Pit stops error: $e');
      return state.asData?.value?.pitStops ?? [];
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
      final location = p.location;
      if (location == null) return false; // [S-CQ-007] never fabricate (0,0)
      final d = Geolocator.distanceBetween(
        pos.latitude, pos.longitude,
        location.latitude, location.longitude,
      );
      return d <= AppConstants.prismaViewRadius;
    }).toList();

    final current = state.asData?.value;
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
      final current = state.asData?.value;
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
      return state.asData?.value?.prismaCooldowns ?? {};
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
      final segments = <PublicTrailSegment>[];
      for (final r in rows) {
        final seg = PublicTrailSegment.fromJson(r as Map<String, dynamic>);
        if (seg.point == null) {
          // [S-CQ-007] Drop rows with unparseable points — never (0,0).
          _log.warn('_fetchPublicTrails: skipping trail segment with null point id=${seg.id}');
          continue;
        }
        segments.add(seg);
      }
      return segments;
    } catch (e) {
      _log.warn('Public trails error: $e');
      return state.asData?.value?.publicTrails ?? [];
    }
  }

  // [MAPD-016] collectPrisma — auto-collects a prisma when the user is within range.
  /// Flow: (1) optimistic cooldown → (2) DB upsert → (3) increment shards (via RPC) → (4) social feed (non-critical).
  /// On critical DB failure, the optimistic cooldown is reverted.
  /// Returns the authoritative new shard total (the `new_total` INT returned by
  /// the `collect_prisma` RPC — the increment is already committed in the DB),
  /// or `null` when the collection was skipped (dedup/cooldown/no user) or the
  /// DB write failed. [S-CQ-009] Callers must apply the returned total
  /// directly — re-adding a client-side increment would double-count.
  Future<int?> collectPrisma(String prismaId, int shardValue, int respawnHours, {String rarity = 'bronce'}) async {
    if (_collecting.contains(prismaId)) {
      _log.info('skip collectPrisma: $prismaId already being collected');
      return null;
    }

    if (state.asData?.value?.isPrismaOnCooldown(prismaId) ?? false) {
      _log.info('block collectPrisma: $prismaId is on cooldown');
      return null;
    }

    _collecting.add(prismaId);

    final user = SupabaseConfig.currentUser;
    if (user == null) {
      _log.info('skip collectPrisma: no authenticated user');
      _collecting.remove(prismaId);
      return null;
    }

    final collectedAt = DateTime.now().toUtc();

    final current = state.asData?.value;
    if (current == null) {
      _collecting.remove(prismaId);
      return null;
    }
    final updatedCooldowns = Map<String, PrismaCooldown>.from(current.prismaCooldowns);
    updatedCooldowns[prismaId] = PrismaCooldown(
      prismaId: prismaId,
      collectedAt: collectedAt,
      respawnHours: respawnHours,
    );
    state = AsyncData(current.copyWith(prismaCooldowns: updatedCooldowns));

    try {
      // [S-CQ-009] The RPC commits the increment and returns the authoritative
      // new shard total — never recompute it client-side.
      final newTotal = await SupabaseConfig.client.rpc(
        SupabaseSchema.collectPrisma,
        params: {
          'p_prisma_id': prismaId,
          'p_shard_value': shardValue,
          'p_respawn_hours': respawnHours,
        },
      );

      _log.info('collected prisma $prismaId (+$shardValue shards, new total: $newTotal)');

      // [FEED-010] Non-critical: the shards are already committed by the RPC,
      // so a feed failure must never undo (or surface as) a failed collection.
      try {
        await ref.read(socialFeedProvider.notifier).insertPrismaFeedEvent(rarity: rarity);
      } catch (e) {
        _log.warn('collectPrisma: social feed insert failed (collection kept)', e);
      }

      return (newTotal as num?)?.toInt();
    } catch (e) {
      _log.error('collectPrisma DB error: $e');
      final reverted = Map<String, PrismaCooldown>.from(state.asData?.value?.prismaCooldowns ?? {});
      reverted.remove(prismaId);
      if (state.asData?.value != null) {
        state = AsyncData(state.asData!.value.copyWith(prismaCooldowns: reverted));
      }
      return null;
    } finally {
      _collecting.remove(prismaId);
    }
  }
}

// [MAPD-017] mapDataProvider — Riverpod provider for map data state.
final mapDataProvider = AsyncNotifierProvider<MapDataNotifier, MapDataState>(
  MapDataNotifier.new,
);
