import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/models/alleycat_event.dart';
import '../../../shared/models/alleycat_run.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('AlleyCat');

// [ALLC-008] Hub row: an event + the count of active checkpoints + the
// caller's run (if any) — everything the home list needs in one load.
class AlleyCatEventInfo {
  final AlleyCatEvent event;
  final int checkpointCount;
  final AlleyCatRun? myRun;

  const AlleyCatEventInfo({
    required this.event,
    required this.checkpointCount,
    this.myRun,
  });
}

// [ALLC-009] alleycatEventsProvider — fetches all events plus per-event
// checkpoint counts and the caller's runs.
class AlleyCatEventsNotifier extends AsyncNotifier<List<AlleyCatEventInfo>> {
  @override
  Future<List<AlleyCatEventInfo>> build() async {
    try {
      final client = SupabaseConfig.client;
      final rows = (await client
          .from(SupabaseSchema.alleycatEvents)
          .select()
          .order(SupabaseSchema.colStartsAt, ascending: false)
          .limit(100)) as List<dynamic>?;

      final events = <AlleyCatEvent>[];
      for (final r in rows ?? []) {
        final e = AlleyCatEvent.fromJson(r as Map<String, dynamic>);
        if (e.id.isEmpty) continue;
        events.add(e);
      }
      if (events.isEmpty) return [];

      final ids = events.map((e) => e.id).toList();

      // Active checkpoint counts, grouped client-side (avoids N+1).
      final counts = <String, int>{};
      for (final e in events) {
        counts[e.id] = 0;
      }
      final cpRows = (await client
          .from(SupabaseSchema.alleycatCheckpoints)
          .select('event_id, is_active')
          .eq(SupabaseSchema.colIsActive, true)
          .inFilter(SupabaseSchema.colEventId, ids)) as List<dynamic>?;
      for (final r in cpRows ?? []) {
        final map = r as Map<String, dynamic>;
        final eventId = map[SupabaseSchema.colEventId] as String?;
        if (eventId != null && counts.containsKey(eventId)) {
          counts[eventId] = counts[eventId]! + 1;
        }
      }

      // Caller's runs for these events.
      final myRuns = <String, AlleyCatRun>{};
      final uid = SupabaseConfig.currentUser?.id;
      if (uid != null) {
        final runRows = (await client
            .from(SupabaseSchema.alleycatRuns)
            .select()
            .eq(SupabaseSchema.colUserId, uid)
            .inFilter(SupabaseSchema.colEventId, ids)) as List<dynamic>?;
        for (final r in runRows ?? []) {
          if (r is! Map<String, dynamic>) continue;
          final run = alleycatRunFromRow(r);
          final eventId = r[SupabaseSchema.colEventId] as String?;
          if (eventId != null && run != null) myRuns[eventId] = run;
        }
      }

      final liveFirst = [...events]..sort((a, b) {
          final aLive = a.isLive ? 0 : 1;
          final bLive = b.isLive ? 0 : 1;
          if (aLive != bLive) return aLive - bLive;
          return b.startsAt.compareTo(a.startsAt);
        });

      return [
        for (final e in liveFirst)
          AlleyCatEventInfo(
            event: e,
            checkpointCount: counts[e.id] ?? 0,
            myRun: myRuns[e.id],
          ),
      ];
    } catch (e, st) {
      _log.error('alleycatEvents fetch error', e, st);
      throw e.toAppError();
    }
  }
}

final alleycatEventsProvider =
    AsyncNotifierProvider<AlleyCatEventsNotifier, List<AlleyCatEventInfo>>(
  AlleyCatEventsNotifier.new,
);

// [ALLC-010] alleycatCheckpointsProvider — active checkpoints of an event,
// ordered start-first then by sort_order (the manifest). Start-first guarantees
// the start/finish station is index 0 (default selection, carousel head).
final alleycatCheckpointsProvider = FutureProvider.autoDispose
    .family<List<AlleyCatCheckpoint>, String>((ref, eventId) async {
  final rows = (await SupabaseConfig.client
      .from(SupabaseSchema.alleycatCheckpoints)
      .select()
      .eq(SupabaseSchema.colEventId, eventId)
      .eq(SupabaseSchema.colIsActive, true)
      .order(SupabaseSchema.colIsStart, ascending: false)
      .order(SupabaseSchema.colSortOrder)) as List<dynamic>?;

  final result = <AlleyCatCheckpoint>[];
  for (final r in rows ?? []) {
    if (r is! Map<String, dynamic>) continue;
    final cp = AlleyCatCheckpoint.fromJson(r);
    if (cp.location != null) result.add(cp); // [S-CQ-007] never fake 0,0
  }
  return result;
});

// [ALLC-011] alleycatMyRunProvider — the caller's run for an event (if any),
// read straight from `alleycat_runs` (RLS: own rows only). Drives the
// "Registrarme / Continuar / Volver" state of the event screen without needing
// the server-side standings RPC.
final alleycatMyRunProvider = FutureProvider.autoDispose
    .family<AlleyCatRun?, String>((ref, eventId) async {
  final uid = SupabaseConfig.currentUser?.id;
  if (uid == null) return null;
  final rows = (await SupabaseConfig.client
      .from(SupabaseSchema.alleycatRuns)
      .select()
      .eq(SupabaseSchema.colUserId, uid)
      .eq(SupabaseSchema.colEventId, eventId)
      .limit(1)) as List<dynamic>?;
  if (rows == null || rows.isEmpty) return null;
  final row = rows.first;
  return row is Map<String, dynamic> ? alleycatRunFromRow(row) : null;
});

// [ALLC-011b] Parses a raw `alleycat_runs` row into an [AlleyCatRun]. The table
// stores the id under `id` while the model + RPC responses use `run_id`.
AlleyCatRun? alleycatRunFromRow(Map<String, dynamic> row) {
  final runId = row['id'] as String?;
  if (runId == null || runId.isEmpty) return null;
  return AlleyCatRun.fromJson({
    'run_id': runId,
    'status': row['status'],
    'started_at': row['started_at'],
    'finished_at': row['finished_at'],
    'total_seconds': row['total_seconds'],
    'distance_m': row['distance_m'],
    'elevation_gain_m': row['elevation_gain_m'],
    'ride_id': row['ride_id'],
  });
}
