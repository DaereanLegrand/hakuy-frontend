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

// [ALLC-013] Live run screen state (server timestamps drive elapsed time).
class AlleyCatRunState {
  final String runId;
  final String eventId;
  final String eventName;
  final List<AlleyCatCheckpoint> checkpoints;
  final Set<String> visitedIds;
  // Checkpoint id → server `verified_at` stamp time. Drives the split/segment
  // times stamped under each visited station card in the event carousel.
  final Map<String, DateTime> visitTimes;
  final DateTime startedAtUtc;
  final bool finished;
  final DateTime? finishedAtUtc;
  final int? totalSeconds;
  final bool abandoned;
  final bool busy;
  final AlleyCatStampOutcome? lastStamp;
  final String? statusText;

  const AlleyCatRunState({
    required this.runId,
    required this.eventId,
    required this.eventName,
    required this.checkpoints,
    required this.visitedIds,
    this.visitTimes = const {},
    required this.startedAtUtc,
    this.finished = false,
    this.finishedAtUtc,
    this.totalSeconds,
    this.abandoned = false,
    this.busy = false,
    this.lastStamp,
    this.statusText,
  });

  AlleyCatCheckpoint get startCheckpoint =>
      checkpoints.firstWhere((c) => c.isStart);

  int get totalCount => checkpoints.length;

  int get visitedCount =>
      checkpoints.where((c) => visitedIds.contains(c.id)).length;

  bool get allVisited => visitedCount >= totalCount;

  AlleyCatRunState copyWith({
    bool? finished,
    DateTime? finishedAtUtc,
    int? totalSeconds,
    bool? abandoned,
    bool? busy,
    Set<String>? visitedIds,
    Map<String, DateTime>? visitTimes,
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
        visitTimes: visitTimes ?? this.visitTimes,
        startedAtUtc: startedAtUtc,
        finished: finished ?? this.finished,
        finishedAtUtc: finishedAtUtc ?? this.finishedAtUtc,
        totalSeconds: totalSeconds ?? this.totalSeconds,
        abandoned: abandoned ?? this.abandoned,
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
  }) {
    final sorted = [...checkpoints]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    final startCp = sorted.firstWhere((c) => c.isStart);
    state = AlleyCatRunState(
      runId: runId,
      eventId: eventId,
      eventName: eventName,
      checkpoints: sorted,
      visitedIds: visited ?? {startCp.id},
      visitTimes: visitTimes ?? const {},
      startedAtUtc: startedAtUtc,
    );
  }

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
    if (!run.allVisited || !isAtStart(run, lat, lng)) return false;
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
  // caller is back at the start checkpoint.
  Future<bool> finish(double lat, double lng) async {
    final run = state;
    if (run == null || run.finished || run.abandoned) return false;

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

  Future<void> abandon() async {
    final run = state;
    if (run == null || run.finished || run.abandoned) return;
    try {
      await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatDnf,
        params: {'p_run_id': run.runId},
      );
    } catch (e) {
      _log.warn('dnf RPC error', e);
    }
    state = state!.copyWith(abandoned: true, clearStamp: false);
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
    if (run.visitedIds.contains(cp.id) || run.startCheckpoint.id == cp.id) {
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
