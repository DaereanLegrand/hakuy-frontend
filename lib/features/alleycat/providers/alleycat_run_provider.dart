import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/services/clock_sync_service.dart';
import '../../../shared/services/location_integrity_service.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('AlleyCatRun');

// [ALLC-012] A transient result of one check-in attempt.
enum AlleyCatStampOutcome {
  verified,
  outsideRadius,
  alreadyVisited,
  tooSoon,
  tooFast,
  accuracyLow,
  runNotActive,
  eventClosed,
  error,
}

// [ALLC-QR-002] Result of one `alleycat_arrive` GPS attempt. `arrived` means a
// QR checkpoint was reached but still needs a staff scan; `confirmed` means a
// non-QR checkpoint was auto-confirmed by the same RPC (arrive == confirm).
enum AlleyCatArriveOutcome {
  arrived,
  confirmed,
  alreadyConfirmed,
  outsideRadius,
  tooSoon,
  tooFast,
  accuracyLow,
  runNotActive,
  eventClosed,
  error,
}

// [ALLC-QR-002] Per-checkpoint UI status for the participant state machine.
enum AlleyCatCheckpointUiStatus { notArrived, arrivedQrPending, confirmed }

// [ALLC-013] Live run screen state (server timestamps drive elapsed time).
class AlleyCatRunState {
  final String runId;
  final String eventId;
  final String eventName;
  final List<AlleyCatCheckpoint> checkpoints;
  final Set<String> visitedIds;
  // [ALLC-QR-002] GPS-arrived but not (yet) confirmed by a staff scan. For a QR
  // checkpoint the participant must show the rotating QR; for a non-QR
  // checkpoint arrival and confirmation happen in the same RPC.
  final Set<String> arrivedIds;
  // Checkpoint id → server `verified_at` stamp time. Drives the split/segment
  // times stamped under each visited station card in the event carousel.
  final Map<String, DateTime> visitTimes;
  // Checkpoint id → server `arrived_at` (GPS arrival). Used by the carousel's
  // compact arrival label while a QR checkpoint waits for its scan.
  final Map<String, DateTime> arrivalTimes;
  // [ALLC-QR-002] Event-level QR master switch, captured at init so the notifier
  // can filter staff-confirmed visits on refresh without re-reading the event.
  final bool qrEnabled;
  final DateTime startedAtUtc;
  final bool finished;
  // [ALLC-ABANDON] The rider left mid-rally. The server row is 'abandoned' and
  // the recorded ride is gone; the visited stations are kept.
  final bool abandoned;
  final DateTime? finishedAtUtc;
  final int? totalSeconds;
  final bool busy;
  final AlleyCatStampOutcome? lastStamp;
  final String? statusText;

  const AlleyCatRunState({
    required this.runId,
    required this.eventId,
    required this.eventName,
    required this.checkpoints,
    required this.visitedIds,
    this.arrivedIds = const {},
    this.visitTimes = const {},
    this.arrivalTimes = const {},
    this.qrEnabled = false,
    required this.startedAtUtc,
    this.finished = false,
    this.abandoned = false,
    this.finishedAtUtc,
    this.totalSeconds,
    this.busy = false,
    this.lastStamp,
    this.statusText,
  });

  AlleyCatCheckpoint get startCheckpoint =>
      checkpoints.firstWhere((c) => c.isStart);

  // [ALLC-ROUTE] The finish line: the is_finish checkpoint, or the start when
  // the payload predates the route-type columns (loop).
  AlleyCatCheckpoint get finishCheckpoint {
    for (final c in checkpoints) {
      if (c.isFinish) return c;
    }
    return startCheckpoint;
  }

  int get totalCount => checkpoints.length;

  int get visitedCount =>
      checkpoints.where((c) => visitedIds.contains(c.id)).length;

  // [ALLC-ROUTE] Every station except the finish must be visited. For a loop the
  // finish is the start (always GPS-registered), so this matches the old
  // "visitedCount >= totalCount" behaviour.
  bool get allVisited =>
      checkpoints.where((c) => !c.isFinish).every((c) => visitedIds.contains(c.id));

  int get arrivedCount =>
      checkpoints.where((c) => arrivedIds.contains(c.id)).length;

  // [ALLC-QR-002] QR finish gate: every station except the finish is
  // staff-confirmed. The finish is the terminal scan, so it must not be part of
  // its own precondition; for a loop the finish is the start.
  bool get allStationsConfirmed =>
      checkpoints.length > 1 &&
      checkpoints
          .where((c) => !c.isFinish)
          .every((c) => visitedIds.contains(c.id));

  bool isArrivedAt(String checkpointId) => arrivedIds.contains(checkpointId);

  bool isConfirmedAt(String checkpointId) => visitedIds.contains(checkpointId);

  // [ALLC-QR-002] Drives the participant-facing per-checkpoint state machine.
  AlleyCatCheckpointUiStatus uiStatusFor(String checkpointId) {
    if (visitedIds.contains(checkpointId)) {
      return AlleyCatCheckpointUiStatus.confirmed;
    }
    if (arrivedIds.contains(checkpointId)) {
      return AlleyCatCheckpointUiStatus.arrivedQrPending;
    }
    return AlleyCatCheckpointUiStatus.notArrived;
  }

  AlleyCatRunState copyWith({
    bool? finished,
    bool? abandoned,
    DateTime? finishedAtUtc,
    DateTime? startedAtUtc,
    int? totalSeconds,
    bool? busy,
    Set<String>? visitedIds,
    Map<String, DateTime>? visitTimes,
    Set<String>? arrivedIds,
    Map<String, DateTime>? arrivalTimes,
    bool? qrEnabled,
    bool clearArrived = false,
    bool clearArrivalTimes = false,
    AlleyCatStampOutcome? lastStamp,
    bool clearStamp = false,
    String? statusText,
    bool clearStatusText = false,
  }) =>
      AlleyCatRunState(
        runId: runId,
        eventId: eventId,
        eventName: eventName,
        checkpoints: checkpoints,
        visitedIds: visitedIds ?? this.visitedIds,
        arrivedIds: clearArrived ? const {} : (arrivedIds ?? this.arrivedIds),
        visitTimes: visitTimes ?? this.visitTimes,
        arrivalTimes:
            clearArrivalTimes ? const {} : (arrivalTimes ?? this.arrivalTimes),
        qrEnabled: qrEnabled ?? this.qrEnabled,
        startedAtUtc: startedAtUtc ?? this.startedAtUtc,
        finished: finished ?? this.finished,
        abandoned: abandoned ?? this.abandoned,
        finishedAtUtc: finishedAtUtc ?? this.finishedAtUtc,
        totalSeconds: totalSeconds ?? this.totalSeconds,
        busy: busy ?? this.busy,
        lastStamp: clearStamp ? null : (lastStamp ?? this.lastStamp),
        statusText: clearStatusText ? null : (statusText ?? this.statusText),
      );
}

// [ALLC-014] alleycatRunProvider — holds the in-progress run. Started by the
// event screen right after `alleycat_start` and stamped live from the shared
// position stream while the event map is open.
class AlleyCatRunNotifier extends Notifier<AlleyCatRunState?> {
  @override
  AlleyCatRunState? build() {
    ref.onDispose(() {});
    return null;
  }

  final Set<String> _inFlight = {};
  // [ALLC-033] Live pass-by stamping throttle/concurrency. The event map
  // listens to the shared live position and calls [checkInAt]; a single
  // serialized gate plus a per-checkpoint quiet window stop duplicate/replay
  // RPCs when the rider sits inside a radius.
  bool _scanInFlight = false;
  final Map<String, DateTime> _lastAttemptAt = {};

  // init(..) is called once the server has stamped the start. [ALLC-019]
  // `visited` (defaults to just the start checkpoint) lets a crashed/resumed
  // run rehydrate the visited set from the server; `visitTimes` carries the
  // same stamps' `verified_at` values (used for the carousel split times).
  void init({
    required String runId,
    required String eventId,
    required String eventName,
    required List<AlleyCatCheckpoint> checkpoints,
    required DateTime startedAtUtc,
    Set<String>? visited,
    Map<String, DateTime>? visitTimes,
    Set<String>? arrived,
    Map<String, DateTime>? arrivalTimes,
    bool qrEnabled = false,
  }) {
    final sorted = [...checkpoints]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    final startCp = sorted.firstWhere((c) => c.isStart);
    // [ALLC-QR-002] For QR events the start is only GPS-registered by
    // `alleycat_start`, NOT confirmed — it must still show the start QR until a
    // staff scan upgrades the row. Non-QR events keep today's behaviour where
    // the auto start visit counts immediately.
    final defaultVisited = qrEnabled ? <String>{} : {startCp.id};
    state = AlleyCatRunState(
      runId: runId,
      eventId: eventId,
      eventName: eventName,
      checkpoints: sorted,
      visitedIds: visited ?? defaultVisited,
      arrivedIds: arrived ?? const {},
      visitTimes: visitTimes ?? const {},
      arrivalTimes: arrivalTimes ?? const {},
      qrEnabled: qrEnabled,
      startedAtUtc: startedAtUtc,
    );
  }

  // [ALLC-QR-002] GPS-arrival entry point for the live event map. Serialized
  // like [checkInAt] via the same `_scanInFlight` gate + per-checkpoint throttle.
  // Throttled / already-satisfied attempts short-circuit without an RPC and
  // without mutating state (the returned enum is informational only; the event
  // map fire-and-forgets it).
  Future<AlleyCatArriveOutcome> arriveAt(
      String checkpointId, double lat, double lng,
      {double accuracyM = 0, bool mock = false}) async {
    if (_scanInFlight) return AlleyCatArriveOutcome.error;
    _scanInFlight = true;
    try {
      final run = state;
      if (run == null || run.finished || run.abandoned) {
        return AlleyCatArriveOutcome.runNotActive;
      }
      // Already confirmed or already arrived — no repeat RPC while inside the
      // radius (the server is idempotent, but this keeps the stream quiet).
      if (run.visitedIds.contains(checkpointId)) {
        return AlleyCatArriveOutcome.alreadyConfirmed;
      }
      if (run.arrivedIds.contains(checkpointId)) {
        return AlleyCatArriveOutcome.arrived;
      }
      final last = _lastAttemptAt[checkpointId];
      if (last != null && DateTime.now().difference(last).inSeconds < 2) {
        return AlleyCatArriveOutcome.tooSoon;
      }
      _lastAttemptAt[checkpointId] = DateTime.now();
      return await _arrive(checkpointId, lat, lng, accuracyM: accuracyM);
    } finally {
      _scanInFlight = false;
    }
  }

  // [ALLC-QR-002] Raw arrival RPC. The migration does not accept p_mock/p_clock
  // on `alleycat_arrive`, so only the documented parameters are sent.
  Future<AlleyCatArriveOutcome> _arrive(
      String checkpointId, double lat, double lng,
      {double accuracyM = 0}) async {
    final run = state;
    if (run == null || run.finished || run.abandoned) {
      return AlleyCatArriveOutcome.runNotActive;
    }
    if (_inFlight.contains(checkpointId)) return AlleyCatArriveOutcome.error;

    _inFlight.add(checkpointId);
    _setBusy(true);
    try {
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatArrive,
        params: {
          'p_run_id': run.runId,
          'p_checkpoint_id': checkpointId,
          'p_lat': lat,
          'p_lng': lng,
          'p_accuracy_m': accuracyM,
        },
      ) as Map<String, dynamic>;

      final status = res['status'] as String? ?? 'error';
      switch (status) {
        case 'ok':
          final qrRequired = res['qrRequired'] as bool? ?? false;
          final at = _parseUtc(res['arrivedAt']) ?? DateTime.now().toUtc();
          if (qrRequired) {
            // Arrival only — the checkpoint waits for a staff scan.
            state = state!.copyWith(
              arrivedIds: {...run.arrivedIds, checkpointId},
              arrivalTimes: Map<String, DateTime>.from(run.arrivalTimes)
                ..[checkpointId] = at,
              lastStamp: AlleyCatStampOutcome.verified,
              clearStatusText: true,
            );
            _log.info('arrived $checkpointId (QR check-in pending)');
            return AlleyCatArriveOutcome.arrived;
          }
          // Non-QR: the RPC also writes the confirmed visit, so record both.
          state = state!.copyWith(
            visitedIds: {...run.visitedIds, checkpointId},
            visitTimes: Map<String, DateTime>.from(run.visitTimes)
              ..[checkpointId] = at,
            arrivedIds: {...run.arrivedIds, checkpointId},
            arrivalTimes: Map<String, DateTime>.from(run.arrivalTimes)
              ..[checkpointId] = at,
            lastStamp: AlleyCatStampOutcome.verified,
            clearStatusText: true,
          );
          _log.info('confirmed $checkpointId '
              '(${run.visitedIds.length + 1}/${run.totalCount})');
          return AlleyCatArriveOutcome.confirmed;

        case 'already_confirmed':
          _markVisited(checkpointId);
          return AlleyCatArriveOutcome.alreadyConfirmed;
        case 'outside_radius':
          return AlleyCatArriveOutcome.outsideRadius;
        case 'too_soon':
          return AlleyCatArriveOutcome.tooSoon;
        case 'too_fast':
          return AlleyCatArriveOutcome.tooFast;
        case 'accuracy_low':
          return AlleyCatArriveOutcome.accuracyLow;
        case 'run_not_active':
          return AlleyCatArriveOutcome.runNotActive;
        case 'event_closed':
          return AlleyCatArriveOutcome.eventClosed;
        default:
          _log.warn('arrive unknown status=$status');
          return AlleyCatArriveOutcome.error;
      }
    } catch (e, st) {
      _log.warn('arrive RPC error', e, st);
      return AlleyCatArriveOutcome.error;
    } finally {
      _inFlight.remove(checkpointId);
      _setBusy(false);
    }
  }

  // [ALLC-QR-002] Called by the event screen after the QR sheet reports a staff
  // confirmation, so the station flips to its golden check without a full
  // refresh. [refreshFromServer] is still the authoritative follow-up.
  void confirmExternally(String checkpointId, {DateTime? at}) {
    final run = state;
    if (run == null || run.finished || run.abandoned) return;
    _markVisited(checkpointId, at: at);
  }

  void _markVisited(String checkpointId, {DateTime? at}) {
    final run = state;
    if (run == null) return;
    final visitTimes = Map<String, DateTime>.from(run.visitTimes);
    visitTimes[checkpointId] =
        at ?? visitTimes[checkpointId] ?? DateTime.now().toUtc();
    state = run.copyWith(
      visitedIds: {...run.visitedIds, checkpointId},
      visitTimes: visitTimes,
    );
  }

  // [ALLC-QR-002] Re-read the run's visits + arrivals (and lifecycle status)
  // from the server to converge after a QR sheet closes (a staff scan may have
  // happened while it was open, including the finish scan that ends the run).
  // Resilient by design: any failure is logged and ignored.
  Future<void> refreshFromServer() async {
    final run = state;
    if (run == null) return;
    try {
      final client = SupabaseConfig.client;

      final visitRows = (await client
          .from(SupabaseSchema.alleycatVisits)
          .select('${SupabaseSchema.colCheckpointId},'
              '${SupabaseSchema.colVerifiedAt},'
              '${SupabaseSchema.colConfirmedByUserId},'
              '${SupabaseSchema.colIsFinish}')
          .eq(SupabaseSchema.colRunId, run.runId)
          .eq(SupabaseSchema.colIsFinish, false)) as List<dynamic>?;

      final visited = <String>{};
      final visitTimes = <String, DateTime>{};
      for (final row in visitRows ?? []) {
        if (row is! Map<String, dynamic>) continue;
        final id = row[SupabaseSchema.colCheckpointId];
        if (id is! String) continue;
        // Exact semantics: QR events are confirmed only by a staff scan
        // (`confirmed_by_user_id` set). Non-QR keeps legacy/auto visits.
        if (run.qrEnabled && row[SupabaseSchema.colConfirmedByUserId] == null) {
          continue;
        }
        final at = _parseUtc(row[SupabaseSchema.colVerifiedAt]);
        visited.add(id);
        if (at != null) visitTimes[id] = at;
      }

      final arrivalRows = (await client
          .from(SupabaseSchema.alleycatArrivals)
          .select('${SupabaseSchema.colCheckpointId},'
              '${SupabaseSchema.colArrivedAt}')
          .eq(SupabaseSchema.colRunId, run.runId)) as List<dynamic>?;

      final arrived = <String>{};
      final arrivalTimes = <String, DateTime>{};
      for (final row in arrivalRows ?? []) {
        if (row is! Map<String, dynamic>) continue;
        final id = row[SupabaseSchema.colCheckpointId];
        if (id is! String) continue;
        final at = _parseUtc(row[SupabaseSchema.colArrivedAt]);
        arrived.add(id);
        if (at != null) arrivalTimes[id] = at;
      }

      // Lifecycle: a staff finish scan flips the server run to `finished`.
      // A run that never finishes simply stays `active`. `started_at` is
      // re-anchored by the server on the start staff scan, so pick it up here
      // (a QR run's timer must start at the scan, not at registration).
      var finished = run.finished;
      var abandoned = run.abandoned;
      var finishedAtUtc = run.finishedAtUtc;
      var totalSeconds = run.totalSeconds;
      var startedAtUtc = run.startedAtUtc;
      try {
        final runRows = (await client
            .from(SupabaseSchema.alleycatRuns)
            .select('status, ${SupabaseSchema.colStartedAt}, '
                '${SupabaseSchema.colFinishedAt}, '
                '${SupabaseSchema.colTotalSeconds}')
            .eq(SupabaseSchema.colId, run.runId)
            .limit(1)) as List<dynamic>?;
        final first =
            (runRows != null && runRows.isNotEmpty) ? runRows.first : null;
        if (first is Map<String, dynamic>) {
          final status = first['status'] as String?;
          finished = status == 'finished';
          abandoned = status == 'abandoned';
          startedAtUtc =
              _parseUtc(first[SupabaseSchema.colStartedAt]) ?? startedAtUtc;
          finishedAtUtc =
              _parseUtc(first[SupabaseSchema.colFinishedAt]) ?? finishedAtUtc;
          totalSeconds =
              (first[SupabaseSchema.colTotalSeconds] as num?)?.toInt() ??
                  totalSeconds;
        }
      } catch (e, st) {
        _log.warn('refreshFromServer run status failed', e, st);
      }

      final current = state;
      if (current == null) return;
      state = current.copyWith(
        visitedIds: visited,
        visitTimes: visitTimes,
        arrivedIds: arrived,
        arrivalTimes: arrivalTimes,
        startedAtUtc: startedAtUtc,
        finished: finished,
        abandoned: abandoned,
        finishedAtUtc: finishedAtUtc,
        totalSeconds: totalSeconds,
      );
      _log.info('refreshed run=${run.runId} visited=${visited.length} '
          'arrived=${arrived.length} finished=$finished');
    } catch (e, st) {
      _log.warn('refreshFromServer failed run=${run.runId}', e, st);
    }
  }

  DateTime? _parseUtc(dynamic raw) =>
      raw is String ? DateTime.tryParse(raw)?.toUtc() : null;

  // [ALLC-033] Check in at [checkpointId] with the live shared GPS fix.
  // Returns null when the attempt was throttled or a scan is already running
  // (callers treat null as "nothing to do"); otherwise mirrors [checkIn].
  Future<AlleyCatStampOutcome?> checkInAt(
      String checkpointId, double lat, double lng,
      {double accuracyM = 0, bool mock = false}) async {
    if (_scanInFlight) return null;
    _scanInFlight = true;
    try {
      final run = state;
      if (run == null || run.finished || run.abandoned) return null;
      if (run.visitedIds.contains(checkpointId)) return null;
      final last = _lastAttemptAt[checkpointId];
      if (last != null && DateTime.now().difference(last).inSeconds < 2) {
        return null;
      }
      _lastAttemptAt[checkpointId] = DateTime.now();
      return checkIn(checkpointId, lat, lng, accuracyM: accuracyM, mock: mock);
    } finally {
      _scanInFlight = false;
    }
  }

  bool shouldTryFinish(double lat, double lng) {
    final run = state;
    if (run == null || run.finished || run.abandoned) return false;
    if (!run.allVisited ||
        !isAtCheckpoint(run.finishCheckpoint, lat, lng)) {
      return false;
    }
    final last = _lastAttemptAt['__finish__'];
    if (last != null && DateTime.now().difference(last).inSeconds < 5) {
      return false;
    }
    return true;
  }

  void markFinishAttempted() => _lastAttemptAt['__finish__'] = DateTime.now();

  Future<AlleyCatStampOutcome> checkIn(
      String checkpointId, double lat, double lng,
      {double accuracyM = 0, bool mock = false}) async {
    final run = state;
    if (run == null || run.finished || run.abandoned) {
      return AlleyCatStampOutcome.runNotActive;
    }
    if (_inFlight.contains(checkpointId)) return AlleyCatStampOutcome.error;
    if (run.visitedIds.contains(checkpointId)) {
      return AlleyCatStampOutcome.alreadyVisited;
    }

    _inFlight.add(checkpointId);
    _setBusy(true);
    try {
      // [ALLC-SEC-001] Report a mock fix if this fix is flagged OR the app-wide
      // integrity latch already saw one (server records it, does not trust it).
      final integrityMock = ref.read(locationIntegrityProvider).mockFixSeen;
      // [ALLC-SEC-005] Report the device clock with each stamp so the server can
      // verify the offset stayed consistent (a moved offset = clock tampering).
      final sentAt = DateTime.now().toUtc();
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatCheckIn,
        params: {
          'p_run_id': run.runId,
          'p_checkpoint_id': checkpointId,
          'p_lat': lat,
          'p_lng': lng,
          'p_accuracy_m': accuracyM,
          'p_mock': mock || integrityMock,
          'p_clock': _clockPayload(sentAt),
        },
      ) as Map<String, dynamic>;
      ref.read(clockSyncProvider.notifier).sampleFromServer(
            serverNowRaw: res['server_now'],
            deviceSentAt: sentAt,
            deviceReceivedAt: DateTime.now().toUtc(),
          );

      final verified = res['verified'] as bool? ?? false;
      if (verified) {
        final visited = {...run.visitedIds, checkpointId};
        final rawAt = res['verified_at'];
        final at = DateTime.tryParse(rawAt is String ? rawAt : '')?.toUtc();
        final visitTimes = Map<String, DateTime>.from(run.visitTimes);
        if (at != null) visitTimes[checkpointId] = at;
        state = state!.copyWith(
          visitedIds: visited,
          visitTimes: visitTimes,
          lastStamp: AlleyCatStampOutcome.verified,
          clearStatusText: true,
        );
        _log.info(
            'stamped $checkpointId — ${visited.length}/${run.totalCount}');
        return AlleyCatStampOutcome.verified;
      }

      final message = res['message'] as String? ?? 'error';
      final outcome = _mapMessage(message);
      state = state!.copyWith(
        lastStamp: outcome,
        clearStamp: false,
        statusText: null,
        clearStatusText: true,
      );
      return outcome;
    } catch (e) {
      _log.warn('check_in RPC error', e);
      _setLastOutcome(AlleyCatStampOutcome.error);
      return AlleyCatStampOutcome.error;
    } finally {
      _inFlight.remove(checkpointId);
      _setBusy(false);
    }
  }

  // finish(..) — only meaningful once all checkpoints are visited AND the
  // caller is back at the start checkpoint. QR events must NOT use this path
  // (the server refuses it with `qr_required`); their finish is a staff scan.
  Future<bool> finish(double lat, double lng) async {
    final run = state;
    if (run == null || run.finished || run.abandoned) return false;
    if (run.qrEnabled) return false;

    try {
      final sentAt = DateTime.now().toUtc();
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatFinish,
        params: {
          'p_run_id': run.runId,
          'p_lat': lat,
          'p_lng': lng,
          'p_accuracy_m': 0,
          'p_clock': _clockPayload(sentAt),
        },
      ) as Map<String, dynamic>;
      ref.read(clockSyncProvider.notifier).sampleFromServer(
            serverNowRaw: res['server_now'],
            deviceSentAt: sentAt,
            deviceReceivedAt: DateTime.now().toUtc(),
          );

      final ok = res['ok'] as bool? ?? false;
      if (ok) {
        final totalSeconds = (res['total_seconds'] as num?)?.toInt();
        final finishedAt =
            DateTime.tryParse(res['finished_at'] as String? ?? '');
        state = state!.copyWith(
          finished: true,
          totalSeconds: totalSeconds,
          finishedAtUtc: finishedAt?.toUtc(),
        );
        _log.info('finished run ${run.runId} in ${totalSeconds}s');
        return true;
      }
      final reason = res['reason'] as String? ?? 'unknown';
      state = state!.copyWith(
        statusText: reason == 'not_at_start' ? 'not_at_start' : 'remaining',
        clearStamp: false,
      );
      return false;
    } catch (e) {
      _log.warn('finish RPC error', e);
      _setLastOutcome(AlleyCatStampOutcome.error);
      return false;
    }
  }

  // [ALLC-ABANDON] Owner-only DNF. The server marks the run 'abandoned' and
  // deletes the recorded ride, but keeps every visited station. The state flips
  // to abandoned so the map shows the "Abandonaste" label and stops stamping.
  Future<bool> abandon() async {
    final run = state;
    if (run == null || run.abandoned) return false;
    try {
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatAbandon,
        params: {'p_run_id': run.runId},
      ) as Map<String, dynamic>;
      final status = res['status'] as String? ?? 'error';
      if (status == 'ok') {
        state = state!.copyWith(abandoned: true, clearStamp: true);
        _log.info('abandoned run ${run.runId}');
        return true;
      }
      _log.warn('abandon status=$status run=${run.runId}');
      return false;
    } catch (e, st) {
      _log.warn('abandon RPC error run=${run.runId}', e, st);
      return false;
    }
  }

  // linkRide(..) is called by the summary screen callback after the user saves
  // or publishes the recorded ride (privacy is decided by the user).
  Future<void> linkRideTo(String runId, String rideId) async {
    try {
      await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatLinkRide,
        params: {'p_run_id': runId, 'p_ride_id': rideId},
      );
      _log.info('linked ride $rideId to run $runId');
    } catch (e) {
      _log.warn('link_ride RPC error', e);
    }
  }

  // [ALLC-SEC-005] Device clock report attached to each server RPC. `lag_ms`
  // is the client's last measured round trip (network, not clock) so the server
  // can separate a desynced clock from a changed one.
  Map<String, dynamic> _clockPayload(DateTime sentAt) => {
        'device_now': sentAt.toIso8601String(),
        'lag_ms': ref.read(clockSyncProvider).roundTrip.inMilliseconds,
      };

  AlleyCatStampOutcome _mapMessage(String message) {
    switch (message) {
      case 'outside_radius':
        return AlleyCatStampOutcome.outsideRadius;
      case 'already_visited':
        return AlleyCatStampOutcome.alreadyVisited;
      case 'too_soon':
        return AlleyCatStampOutcome.tooSoon;
      case 'too_fast':
        return AlleyCatStampOutcome.tooFast;
      case 'accuracy_low':
        return AlleyCatStampOutcome.accuracyLow;
      case 'run_not_active':
        return AlleyCatStampOutcome.runNotActive;
      case 'event_closed':
        return AlleyCatStampOutcome.eventClosed;
      default:
        return AlleyCatStampOutcome.error;
    }
  }

  void _setBusy(bool busy) {
    final run = state;
    if (run != null) state = run.copyWith(busy: busy, clearStamp: false);
  }

  void _setLastOutcome(AlleyCatStampOutcome outcome) {
    final run = state;
    if (run != null) {
      state = run.copyWith(lastStamp: outcome, clearStamp: false);
    }
  }

  void setStatusText(String? text) {
    final run = state;
    if (run != null) state = run.copyWith(statusText: text, clearStamp: false);
  }
}

final alleycatRunProvider =
    NotifierProvider<AlleyCatRunNotifier, AlleyCatRunState?>(
  AlleyCatRunNotifier.new,
);

// [ALLC-015] Helper shared by the run screen: pick the nearest unvisited
// checkpoint whose radius the position is inside of.
AlleyCatCheckpoint? nearestTarget(
    AlleyCatRunState run, double lat, double lng) {
  AlleyCatCheckpoint? best;
  var bestDist = double.infinity;
  for (final cp in run.checkpoints) {
    final loc = cp.location;
    if (loc == null) continue;
    if (run.visitedIds.contains(cp.id) ||
        run.arrivedIds.contains(cp.id) ||
        run.startCheckpoint.id == cp.id) {
      continue;
    }
    final d = Geolocator.distanceBetween(lat, lng, loc.latitude, loc.longitude);
    if (d <= cp.radiusM && d < bestDist) {
      bestDist = d;
      best = cp;
    }
  }
  return best;
}

bool isAtCheckpoint(AlleyCatCheckpoint cp, double lat, double lng) {
  final loc = cp.location;
  if (loc == null) return false;
  return Geolocator.distanceBetween(lat, lng, loc.latitude, loc.longitude) <=
      cp.radiusM;
}

bool isAtStart(AlleyCatRunState run, double lat, double lng) =>
    isAtCheckpoint(run.startCheckpoint, lat, lng);

// [ALLC-016] Format an elapsed duration as HH:MM:SS (or MM:SS under an hour).
String formatElapsed(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}
