import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';

import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/core/constants/app_constants.dart';
import 'package:hakuy/core/constants/supabase_schema.dart';
import 'package:hakuy/core/extensions/error_mapper.dart';
import 'package:hakuy/core/utils/app_logger.dart';
import 'package:hakuy/shared/models/alleycat_event.dart';
import 'package:hakuy/shared/models/alleycat_run.dart';
import 'package:hakuy/shared/services/supabase_config.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/services/clock_sync_service.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/services/live_position_provider.dart';
import '../../../shared/services/location_integrity_service.dart';
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/services/retry_vector_tile_provider.dart';
import '../../../shared/utils/map_camera_animator.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../tracking/screens/ride_summary_screen.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../providers/alleycat_config_providers.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';
import '../qr/alleycat_qr_sheet.dart';
import '../utils/alleycat_camera_math.dart';
import '../widgets/alleycat_bolt.dart';
import '../widgets/alleycat_celebration.dart';

// [ALLC-031] Event-map camera behaviours:
//  * free  — the rider marker keeps updating but the camera never follows.
//  * rider — "Player Follow": the bottom-right button centers the rider on
//            screen and keeps it there as they move.
//  * goal  — "Location + player follow": CameraFit frames the selected station
//            (soft goal) together with the rider.
enum _AlleyCatCameraMode { free, rider, goal }

// [ALLC-020] AlleyCat event screen — a live map of the checkpoints over a
// hideable bottom panel. Collapsed it is a slim bar (handle + summary +
// Registrarme/Continuar). Tapping the handle slides it up to cover the bottom
// half of the screen, leaving the map visible on top and turning the panel
// into a horizontal carousel of station cards (lettered A–Z badges + name +
// live distance; visited cards grey out and stamp their check-in time).
class AlleyCatEventScreen extends ConsumerStatefulWidget {
  final AlleyCatEvent event;
  const AlleyCatEventScreen({super.key, required this.event});

  @override
  ConsumerState<AlleyCatEventScreen> createState() =>
      _AlleyCatEventScreenState();
}

class _AlleyCatEventScreenState extends ConsumerState<AlleyCatEventScreen>
    with SingleTickerProviderStateMixin {
  final _log = AppLogger('AlleyCatEvent');
  final _mapController = MapController();
  final _pageController = PageController(viewportFraction: 0.86);
  MapCameraAnimator? _cameraAnimInstance;

  MapCameraAnimator get _cameraAnim => _cameraAnimInstance ??=
      MapCameraAnimator(vsync: this, controller: _mapController);

  // Live rider mirrors — fed by the shared [livePositionProvider] (the same
  // single geolocator stream the home map uses), never by a per-screen stream.
  LatLng? _userPos;
  double _userAccuracyM = -1;
  bool _locating = false;

  // Camera behaviour: default "Location + player follow"; the bottom-right
  // button switches to "Player Follow"; panning switches to Free.
  _AlleyCatCameraMode _cameraMode = _AlleyCatCameraMode.goal;
  LatLng? _lastFollowPos;

  bool _expanded = false;
  int _selected = 0;
  bool _fitDone = false;
  bool _starting = false;

  // [ALLC-031] Chrome measurements (px, inset from the map's top edge) so every
  // camera mode frames inside the strip visible between the HUD and the panel.
  final GlobalKey _hudKey = GlobalKey();
  double _hudBottomPx = 0;

  // Goal-mode re-fit throttle (see alleycatGoalRefitMin* constants).
  LatLng? _lastGoalFitPos;
  DateTime? _lastGoalFitAt;

  // Panel height at layout time — used to fit the selected checkpoint + the
  // rider's dot into the map area that stays visible ABOVE the carousel.
  double _panelHeightPx = 0;

  // Checkpoint id → check-in time, loaded from the run's visit stamps.
  Map<String, DateTime> _visitedAt = {};
  String? _visitedForRunId;

  // [ALLC-033] When this screen opens on an ACTIVE run (e.g. app was
  // restarted mid-run and the rider is still on the event map), hydrate the
  // run provider so stations convert to golden checks live as the rider rides.
  String? _hydratingRunId;
  ProviderSubscription<Position?>? _liveSub;

  // [ALLC-036] Run lifecycle now lives on this map screen (there is no separate
  // run screen): finishing, ride save/link, and the event-window watchdog.
  bool _finishing = false;
  bool _finishHandled = false;
  Timer? _eventWatchdog;

  @override
  void initState() {
    super.initState();
    // [ALLC-033] Live pass-by stamping from the shared 1 s GPS while this
    // screen is on top with an active run — same mechanism as the home-map
    // prisma live collect.
    _liveSub = ref.listenManual<Position?>(
      livePositionProvider,
      (previous, next) => _onLiveFix(next),
    );
    // [ALLC-036] The rally window can close while a run is active; poll for it
    // so the rider can still save the recorded ride.
    _eventWatchdog = Timer.periodic(const Duration(seconds: 5), (_) {
      _checkEventEnded();
    });
    // [ALLC-QR] Retry the activation-config fetch once the first frame is up:
    // a transient fetch failure must not pin the gate to the 0-minute fallback
    // (which would block legitimate pre-start arrivals).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.invalidate(alleycatActivationMinutesProvider);
    });
  }

  @override
  void dispose() {
    _liveSub?.close();
    _eventWatchdog?.cancel();
    _cameraAnimInstance?.dispose();
    _pageController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // [ALLC-033] A live fix arrives at ~1 Hz. When an active run is hydrated and
  // this route is the topmost screen, stamp any unvisited station whose radius
  // the fix is inside. Throttling/concurrency live in the run notifier.
  void _onLiveFix(Position? fix) {
    if (!mounted || fix == null) return;
    if (!_eventLive()) return;
    if (_integrityBlocked) return;
    final currentRoute = ModalRoute.of(context);
    if (currentRoute != null && !currentRoute.isCurrent) return;
    final run = _runForThisEvent();
    if (run == null || run.finished || run.abandoned || _finishing) return;
    final notifier = ref.read(alleycatRunProvider.notifier);
    final target = nearestTarget(run, fix.latitude, fix.longitude);
    if (target != null) {
      // [ALLC-QR-002] GPS arrival (never the legacy `alleycat_check_in`). For
      // non-QR events this also auto-confirms server-side; for QR events it
      // only registers the arrival and unlocks the rotating code.
      unawaited(notifier.arriveAt(
        target.id,
        fix.latitude,
        fix.longitude,
        accuracyM: fix.accuracy,
        mock: fix.isMocked,
      ));
    }
    // [ALLC-QR-002] The start line is excluded from `nearestTarget`, but a QR
    // event still needs an `alleycat_arrive` there to generate the start QR
    // (`alleycat_start` only auto-stamps the visit, never an arrival).
    if (run.qrEnabled &&
        !run.arrivedIds.contains(run.startCheckpoint.id) &&
        isAtStart(run, fix.latitude, fix.longitude)) {
      unawaited(notifier.arriveAt(
        run.startCheckpoint.id,
        fix.latitude,
        fix.longitude,
        accuracyM: fix.accuracy,
        mock: fix.isMocked,
      ));
    }
    // A stamp (or a prior lap) may have completed the set — finish when back
    // at the start.
    _tryFinish(LatLng(fix.latitude, fix.longitude));
  }

  // ── Run lifecycle ───────────────────────────────────────────────────────────

  // [ALLC-SEC-004] In PROD builds a compromised device (mock GPS / emulator /
  // root / mock app) cannot participate in AlleyCat. Dev builds are unaffected.
  bool get _integrityBlocked =>
      AlleyCatIntegrityGate.blocks(ref.read(locationIntegrityProvider));

  // Integrity report sent to the server for auditing/flagging (never trusted
  // for enforcement — a client can lie; the RPCs remain the authority).
  Map<String, dynamic> _integrityPayload() {
    final i = ref.read(locationIntegrityProvider);
    return {
      'enforced': AlleyCatIntegrityGate.enforced,
      'compromised': i.isCompromised,
      'status': i.isCompromised ? 'flagged' : 'clean',
      'reasons': i.reasons,
      'audit': i.auditReasons,
    };
  }

  Future<void> _startTrackingRide() async {
    final tracking = ref.read(trackingProvider).asData?.value;
    if (tracking == null || tracking.status == TrackingStatus.idle) {
      await ref.read(trackingProvider.notifier).startTracking();
    }
  }

  // Attempt the server-verified finish only when every checkpoint is stamped
  // AND the rider is back inside the start radius — throttled so a rider
  // parked at the start can't spam the RPC on every live fix.
  void _tryFinish(LatLng pos) {
    if (_finishing || _finishHandled) return;
    if (_integrityBlocked) return;
    final run = _runForThisEvent();
    if (run == null || run.abandoned || !run.allVisited) return;
    // [ALLC-QR-002] QR events are finished by a staff scan at the start line,
    // never by GPS (`alleycat_finish` refuses them with `qr_required`).
    if (run.qrEnabled) return;
    if (!isAtStart(run, pos.latitude, pos.longitude)) return;
    final notifier = ref.read(alleycatRunProvider.notifier);
    if (!notifier.shouldTryFinish(pos.latitude, pos.longitude)) return;
    notifier.markFinishAttempted();
    unawaited(_attemptFinish(pos));
  }

  Future<void> _attemptFinish(LatLng pos) async {
    if (_finishing) return;
    setState(() => _finishing = true);
    final ok = await ref
        .read(alleycatRunProvider.notifier)
        .finish(pos.latitude, pos.longitude);
    if (!mounted) return;
    if (ok) {
      final l10n = AppLocalizations.of(context);
      _snack(l10n.alleycatResultTitle);
      await _completeRide();
    } else {
      setState(() => _finishing = false);
    }
  }

  // [ALLC-023] Stop the device ride, then hand off to the privacy/publish
  // summary. After it closes, refresh the run/event state and stay on the map.
  Future<void> _completeRide() async {
    if (_finishHandled) return;
    _finishHandled = true;

    final l10n = AppLocalizations.of(context);
    final run = ref.read(alleycatRunProvider);
    if (run == null) {
      if (mounted) setState(() => _finishing = false);
      return;
    }
    final runId = run.runId;

    await ref.read(trackingProvider.notifier).stopTracking();
    if (!mounted) return;

    // [ALLC-FINISH] GPS events finish automatically (no QR sheet), so the
    // celebration is shown here; QR events already celebrated in the sheet.
    if (!run.qrEnabled) {
      await showAlleyCatFinishCelebration(context);
      if (!mounted) return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RideSummaryScreen(
          isCompetition: true,
          onRideSaved: (rideId) =>
              ref.read(alleycatRunProvider.notifier).linkRideTo(runId, rideId),
        ),
      ),
    );
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.alleycatRideSavedNote)),
    );
    _refreshAfterReturn();
    if (mounted) setState(() => _finishing = false);
  }

  // [ALLC-036] The event window closed mid-run: no finish can be stamped, so
  // stop the ride and hand it to the normal save/publish summary.
  void _checkEventEnded() {
    if (!mounted || _finishHandled) return;
    final run = _runForThisEvent();
    if (run == null || run.finished || run.abandoned) return;
    if (!_eventLive()) {
      unawaited(_exitAfterEventEnd());
    }
  }

  // [ALLC-QR] Backend-open check (activation window) on the server-synced
  // clock. While the config is still loading the activation window is unknown,
  // so we do not gate participation on it: a live event that has not ended is
  // treated as open (the backend still enforces the real window). When the
  // value IS known the strict `[starts_at - activation, ends_at]` bound holds.
  bool _eventLive() {
    final now = ref.read(clockSyncProvider).serverNow();
    final activation = ref.read(alleycatActivationMinutesProvider).value;
    if (activation == null) {
      return widget.event.status == 'live' && !now.isAfter(widget.event.endsAt);
    }
    return widget.event.isOpenAt(now, activationMinutes: activation);
  }

  Future<void> _exitAfterEventEnd() async {
    if (_finishHandled || _finishing) return;
    _finishHandled = true;
    setState(() => _finishing = true);
    await ref.read(trackingProvider.notifier).stopTracking();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const RideSummaryScreen(),
      ),
    );
    _refreshAfterReturn();
    if (mounted) setState(() => _finishing = false);
  }

  // [ALLC-ABANDON] Safety guard in front of the carousel ABANDONAR action (and
  // the tracking-screen finish warning delegates here through the run provider).
  Future<void> _confirmAbandon() async {
    if (_finishing) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatAbandonTitle,
      message: l10n.alleycatAbandonMessage,
      confirmText: l10n.alleycatAbandonConfirm,
      cancelText: l10n.alleycatAbandonStay,
      isDestructive: true,
    );
    if (confirmed == true && mounted) {
      await _abandonRun();
    }
  }

  // [ALLC-ABANDON] Mark the run abandoned server-side (visits are kept), stop
  // and discard the recorded ride, and stay on the map so the carousel shows
  // the "Abandonaste" state.
  Future<void> _abandonRun() async {
    if (_finishHandled) return;
    setState(() => _finishing = true);
    final ok = await ref.read(alleycatRunProvider.notifier).abandon();
    if (!ok) {
      if (mounted) {
        setState(() => _finishing = false);
        _snack(AppLocalizations.of(context).alleycatAbandonFailed);
      }
      return;
    }
    _finishHandled = true;
    await ref.read(trackingProvider.notifier).stopTracking();
    ref.read(trackingProvider.notifier).discardRide();
    _refreshAfterReturn();
    if (mounted) setState(() => _finishing = false);
  }

  // [ALLC-033] A resumed active run seen on this screen is brought into the
  // run provider (visited set + stamp times from the DB) WITHOUT navigating to
  // the run screen, so the map/carousel already reflect every stamped station.
  Future<void> _hydrateActiveRun(AlleyCatRun myRun) async {
    final existing = ref.read(alleycatRunProvider);
    if (existing != null && existing.runId == myRun.runId) return;
    if (_hydratingRunId == myRun.runId) return;
    _hydratingRunId = myRun.runId;
    try {
      // [ALLC-SEC-005] Anchor the clock on a cold open of an active run.
      unawaited(ref.read(clockSyncProvider.notifier).syncNow());
      final cps =
          await ref.read(alleycatCheckpointsProvider(widget.event.id).future);
      if (!mounted) return;
      await _loadVisits(myRun.runId);
      if (!mounted) return;
      ref.read(alleycatRunProvider.notifier).init(
            runId: myRun.runId,
            eventId: widget.event.id,
            eventName: widget.event.name,
            checkpoints: cps,
            startedAtUtc: myRun.startedAt?.toUtc() ?? DateTime.now().toUtc(),
            visited: _visitedAt.keys.toSet(),
            visitTimes: _visitedAt,
            qrEnabled: widget.event.qrEnabled,
          );
      // [ALLC-QR-002] Pick up GPS arrivals (and any staff confirmations that
      // landed before this screen opened) so the QR state machine resumes.
      await ref.read(alleycatRunProvider.notifier).refreshFromServer();
      if (!mounted) return;
      // [ALLC-036] Re-opening the map on a live run resumes ride recording.
      await _startTrackingRide();
    } catch (e, st) {
      _log.warn('hydrate active run failed run=${myRun.runId}', e, st);
    } finally {
      _hydratingRunId = null;
    }
  }

  // ── Live position ───────────────────────────────────────────────────────────

  // [ALLC-029] Mirror the app-wide live position into _userPos/_userAccuracyM
  // during build (no per-screen stream — mock providers like Waydroid starve
  // extra geolocator subscriptions, which is why the home map moved while this
  // screen looked frozen). When the rider actually moves, the follow camera
  // reframes so movement is always visible.
  void _syncLivePosition(Position? fix) {
    if (fix == null) return;
    final latLng = LatLng(fix.latitude, fix.longitude);
    final accuracy = fix.accuracy;
    final current = _userPos;
    final moved = current == null ||
        Geolocator.distanceBetween(current.latitude, current.longitude,
                latLng.latitude, latLng.longitude) >=
            1.0;
    if (!moved && _userAccuracyM == accuracy) return;
    _userPos = latLng;
    _userAccuracyM = accuracy;
    _log.debug('event map live fix acc=${accuracy}m '
        '${latLng.latitude.toStringAsFixed(6)},'
        '${latLng.longitude.toStringAsFixed(6)}');
    if (moved) _maybeFollowRider();
  }

  // One bounded one-shot GPS fix (fallback for the Register action when the
  // shared position has not produced a fix yet — emulators without a location
  // set will hit the 10 s timeout and we show a friendly message instead of
  // spinning forever).
  Future<Position?> _oneShotFix() async {
    if (_locating) return null;
    _locating = true;
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: mapLocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 10),
        ),
      );
    } catch (e) {
      _log.warn('event map one-shot fix failed', e);
      return null;
    } finally {
      _locating = false;
    }
  }

  // ── Data ────────────────────────────────────────────────────────────────────

  Future<void> _loadVisits(String runId) async {
    try {
      final rows = (await SupabaseConfig.client
          .from(SupabaseSchema.alleycatVisits)
          .select(
              '${SupabaseSchema.colCheckpointId},${SupabaseSchema.colVerifiedAt},'
              '${SupabaseSchema.colConfirmedByUserId}')
          .eq(SupabaseSchema.colRunId, runId)
          .eq(SupabaseSchema.colIsFinish, false)) as List<dynamic>?;
      final stamps = <String, DateTime>{};
      for (final r in rows ?? []) {
        if (r is! Map<String, dynamic>) continue;
        // [ALLC-QR-002] For QR events only a staff-confirmed row counts; the
        // start's GPS-registration row (`confirmed_by_user_id IS NULL`) must
        // not be shown as a confirmed check-in.
        if (widget.event.qrEnabled &&
            r[SupabaseSchema.colConfirmedByUserId] == null) {
          continue;
        }
        final id = r[SupabaseSchema.colCheckpointId];
        final raw = r[SupabaseSchema.colVerifiedAt];
        final at = DateTime.tryParse(raw is String ? raw : '');
        if (id is String && at != null) stamps[id] = at;
      }
      // [ALLC-QR] The functional timestamp is the GPS arrival; overlay it onto
      // already-confirmed stations so a staff scan only validates (never times
      // the leg). Unconfirmed arrivals are deliberately ignored so they cannot
      // mark a station as visited.
      final arrivals = (await SupabaseConfig.client
          .from(SupabaseSchema.alleycatArrivals)
          .select('${SupabaseSchema.colCheckpointId},'
              '${SupabaseSchema.colArrivedAt}')
          .eq(SupabaseSchema.colRunId, runId)) as List<dynamic>?;
      for (final r in arrivals ?? []) {
        if (r is! Map<String, dynamic>) continue;
        final id = r[SupabaseSchema.colCheckpointId];
        final raw = r[SupabaseSchema.colArrivedAt];
        final at = DateTime.tryParse(raw is String ? raw : '');
        if (id is String && at != null && stamps.containsKey(id)) {
          stamps[id] = at;
        }
      }
      if (mounted) {
        setState(() {
          _visitedAt = stamps;
          _visitedForRunId = runId;
        });
      }
    } catch (e, st) {
      _log.warn('load visits failed run=$runId', e, st);
    }
  }

  // [ALLC-033] A checkpoint is visited when the live run state stamped it
  // (updates the instant a check-in verifies) or a DB visit stamp says so.
  // The run provider is a single app-wide notifier, so its state is only
  // trusted when it belongs to the event being shown.
  bool _isVisitedCp(String cpId) {
    final run = _runForThisEvent();
    if (run != null && run.visitedIds.contains(cpId)) return true;
    return _visitedAt.containsKey(cpId);
  }

  // Stamp time for a checkpoint: the GPS ARRIVAL is the functional timestamp
  // (a QR scan only validates / is logged, never times the leg). Live state
  // first, DB visits as the fallback (finished runs, cold loads).
  DateTime? _stampTimeOf(String cpId) {
    final run = _runForThisEvent();
    if (run != null) {
      final arrival = run.arrivalTimes[cpId];
      if (arrival != null) return arrival;
      final t = run.visitTimes[cpId];
      if (t != null) return t;
    }
    return _visitedAt[cpId];
  }

  // ── QR state machine (participant) ───────────────────────────────────────────

  DateTime? _arrivalTimeOf(String cpId) =>
      _runForThisEvent()?.arrivalTimes[cpId];

  // "arrived, QR-required, not confirmed" → the pulsating QR affordance.
  bool _needsQrCheckIn(String cpId) {
    final run = _runForThisEvent();
    if (run == null || !run.qrEnabled || run.abandoned) return false;
    return run.uiStatusFor(cpId) == AlleyCatCheckpointUiStatus.arrivedQrPending;
  }

  // [ALLC-QR-002] Finish affordance: every non-start station confirmed and the
  // rider back inside the start radius. The start QR re-opens as the finish
  // code (the staff scanner infers the finish phase).
  bool _shouldShowFinishQr() {
    final run = _runForThisEvent();
    if (run == null || !run.qrEnabled || run.finished || run.abandoned) {
      return false;
    }
    if (!run.allStationsConfirmed) return false;
    final pos = _userPos;
    if (pos == null) return false;
    return isAtStart(run, pos.latitude, pos.longitude);
  }

  // Opens the rotating-code sheet for one checkpoint, then converges from the
  // server (a staff scan may have confirmed it — or ended the run — meanwhile).
  Future<void> _openCheckpointQr(
      String checkpointId, String checkpointName) async {
    final run = _runForThisEvent();
    if (run == null) return;
    await showAlleyCatQrSheet(
      context,
      ref,
      runId: run.runId,
      checkpointId: checkpointId,
      checkpointName: checkpointName,
    );
    if (!mounted) return;
    await ref.read(alleycatRunProvider.notifier).refreshFromServer();
  }

  Future<void> _openFinishQr() async {
    final run = _runForThisEvent();
    if (run == null) return;
    await _openCheckpointQr(run.startCheckpoint.id, run.startCheckpoint.name);
  }

  // Compact HH:MM (device-local) for an arrival stamp.
  String _arrivalLabel(DateTime utc) {
    final local = utc.toLocal();
    final h = local.hour.toString().padLeft(2, '0');
    final m = local.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  AlleyCatRunState? _runForThisEvent() {
    final run = ref.read(alleycatRunProvider);
    if (run == null || run.eventId != widget.event.id) return null;
    return run;
  }

  // Chronologically ordered functional stamp times (arrival wins over visit,
  // live state over DB stamps) used to compute the split between two stations.
  List<DateTime> _orderedStampTimes() {
    final merged = <String, DateTime>{};
    merged.addAll(_visitedAt);
    final run = _runForThisEvent();
    if (run != null) {
      merged.addAll(run.visitTimes);
      merged.addAll(run.arrivalTimes);
    }
    return merged.values.toList()..sort();
  }

  DateTime? _previousStampTime(DateTime t) {
    DateTime? prev;
    for (final v in _orderedStampTimes()) {
      if (v.isBefore(t) && (prev == null || v.isAfter(prev))) prev = v;
    }
    return prev;
  }

  // [ALLC-034] Segment under a visited station card: time elapsed between the
  // PREVIOUS stamped location and this one (visits are chronological, route
  // order is never enforced). Null for the start station (no previous).
  Duration? _segmentForCp(String cpId) {
    final t = _stampTimeOf(cpId);
    if (t == null) return null;
    final prev = _previousStampTime(t);
    if (prev == null) return null;
    return t.difference(prev);
  }

  // Label shown under the ✓ of a visited card: "PARTIDA" on the start station,
  // the split time since the previous stamped location everywhere else.
  String? _stampLabel(AlleyCatCheckpoint cp, AppLocalizations l10n) {
    if (cp.isStart) return l10n.alleycatPartida;
    final seg = _segmentForCp(cp.id);
    if (seg == null) return null;
    return '+${formatElapsed(seg)}';
  }

  // ── Camera ──────────────────────────────────────────────────────────────────

  // [ALLC-031] Top inset: the measured HUD bottom + a gutter. The HUD sits
  // under the status bar (SafeArea), so this already includes the notch inset.
  double get _topInsetPx => _hudBottomPx + AppConstants.alleycatMapPaddingTop;

  // Bottom inset: the panel is bottom-aligned, so its top is (mapHeight -
  // panelHeight); the distance from the map bottom is just the panel height.
  double get _bottomInsetPx =>
      _panelHeightPx + AppConstants.alleycatMapPaddingBottom;

  // Padding used by every CameraFit, derived from the measured HUD/panel so it
  // tracks the carousel expanding/collapsing.
  EdgeInsets _framePadding() {
    return EdgeInsets.fromLTRB(
      AppConstants.alleycatMapPaddingLeft,
      _topInsetPx,
      AppConstants.alleycatMapPaddingRight,
      _bottomInsetPx,
    );
  }

  // Measure the HUD each frame so the camera framing follows its real position.
  void _measureChrome() {
    final box = _hudKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final hudBottom = box.localToGlobal(Offset.zero).dy + box.size.height;
    if ((hudBottom - _hudBottomPx).abs() > 0.5) {
      setState(() => _hudBottomPx = hudBottom);
    }
  }

  void _fitToEvent(List<AlleyCatCheckpoint> checkpoints) {
    if (_fitDone || checkpoints.isEmpty) return;
    final points = <LatLng>[
      for (final cp in checkpoints)
        if (cp.location != null) cp.location!,
    ];
    if (_userPos != null) points.add(_userPos!);
    if (points.isEmpty) return;
    _fitDone = true;
    _lastFollowPos = _userPos;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _cameraAnim.animateFit(
        CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          // Clear the top HUD and leave room for the (collapsed) panel.
          padding: _framePadding(),
          maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
        ),
        duration: const Duration(milliseconds: 600),
      );
    });
  }

  // [ALLC-031] The three modes are mutually exclusive:
  //  * free  → the camera never reacts to position updates.
  //  * rider → pan only (zoom untouched) so the rider sits at the centre of the
  //            VISIBLE map area, then follow on each later fix.
  //  * goal  → CameraFit rider + selected station, re-run on throttled fixes.
  // Manual pan/zoom drops to free; the center button picks rider; selecting a
  // station picks goal.
  void _maybeFollowRider() {
    final mode = _cameraMode;
    if (mode == _AlleyCatCameraMode.free) return;
    final pos = _userPos;
    if (pos == null) return;

    if (mode == _AlleyCatCameraMode.rider) {
      final last = _lastFollowPos;
      if (last != null &&
          distFrom(last, pos) < AppConstants.alleycatFollowMinMoveMeters) {
        return;
      }
      _lastFollowPos = pos;
      _centerRider(pos);
      return;
    }

    _fitRiderAndSelected(pos);
  }

  // Goal mode: always frame the rider together with the selected station (zoom
  // as needed), throttled by distance moved OR elapsed time to avoid 1 Hz zoom
  // jitter.
  void _fitRiderAndSelected(LatLng pos, {bool force = false}) {
    final goal = _selectedLocation();
    if (goal == null) return;
    if (!force) {
      final last = _lastGoalFitPos;
      final lastAt = _lastGoalFitAt;
      final movedEnough = last == null ||
          distFrom(last, pos) >= AppConstants.alleycatGoalRefitMinMoveMeters;
      final timeEnough = lastAt == null ||
          DateTime.now().difference(lastAt).inSeconds >=
              AppConstants.alleycatGoalRefitMinIntervalSeconds;
      if (!movedEnough || !timeEnough) return;
    }
    _lastGoalFitPos = pos;
    _lastGoalFitAt = DateTime.now();
    _framePoints([pos, goal]);
  }

  LatLng? _selectedLocation() {
    final checkpoints =
        ref.read(alleycatCheckpointsProvider(widget.event.id)).asData?.value ??
            const <AlleyCatCheckpoint>[];
    if (checkpoints.isEmpty) return null;
    return checkpoints[_selected.clamp(0, checkpoints.length - 1)].location;
  }

  double distFrom(LatLng a, LatLng b) => Geolocator.distanceBetween(
      a.latitude, a.longitude, b.latitude, b.longitude);

  // Player Follow — park the rider at the centre of the visible map area while
  // keeping the current zoom.
  void _centerRider(LatLng pos) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cam = _tryCamera();
      if (cam == null) return;
      final center = AlleyCatCameraMath.centerToPlaceTarget(
        target: pos,
        targetScreen: AlleyCatCameraMath.visibleCenter(
          Size(cam.nonRotatedSize.x, cam.nonRotatedSize.y),
          _topInsetPx,
          _bottomInsetPx,
        ),
        zoom: cam.zoom,
        size: cam.nonRotatedSize,
        project: (ll, z) => cam.project(ll, z),
        unproject: (p, z) => cam.unproject(p, z),
      );
      _cameraAnim.animateTo(
        center,
        cam.zoom,
        duration: const Duration(milliseconds: 300),
      );
    });
  }

  MapCamera? _tryCamera() {
    try {
      return _mapController.camera;
    } catch (_) {
      return null;
    }
  }

  void _framePoints(List<LatLng> points) {
    if (points.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _panelHeightPx <= 0) return;
      _cameraAnim.animateFit(
        CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          padding: _framePadding(),
          maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
        ),
        duration: const Duration(milliseconds: 450),
      );
    });
  }

  // [ALLC-027] Station selected (carousel swipe/tap or map marker): switch to
  // "position + location" and frame the rider + that station immediately.
  void _recenterSelected(AlleyCatCheckpoint cp) {
    final loc = cp.location;
    if (loc == null) return;
    setState(() => _cameraMode = _AlleyCatCameraMode.goal);
    // A fresh selection must fit at once, not wait for the throttle window.
    _lastGoalFitPos = _userPos;
    _lastGoalFitAt = DateTime.now();
    final points = <LatLng>[
      if (_userPos != null) _userPos!,
      loc,
    ];
    _framePoints(points);
  }

  // Manual pan/zoom switches the camera to Free. Programmatic camera moves
  // (mapController source — follow glides and CameraFit animations) do not.
  void _onMapEvent(MapEvent event) {
    if (event is MapEventMove &&
        event.source != MapEventSource.mapController &&
        _cameraMode != _AlleyCatCameraMode.free) {
      setState(() => _cameraMode = _AlleyCatCameraMode.free);
    }
  }

  // Bottom-right camera button — switches to Player Follow and centers the
  // rider in the visible map area.
  void _onCenterButton() {
    final pos = _userPos;
    if (pos == null) return;
    setState(() => _cameraMode = _AlleyCatCameraMode.rider);
    _lastFollowPos = pos;
    _centerRider(pos);
  }

  // ── Actions ─────────────────────────────────────────────────────────────────

  Future<void> _handleJoin() async {
    final l10n = AppLocalizations.of(context);
    if (_starting) return;
    if (_integrityBlocked) {
      _snack(l10n.alleycatMockBlocked);
      return;
    }
    // [ALLC-ABANDON] Participation conditions: the ride is public and an
    // abandon deletes it (visited stations are kept). Accept before registering.
    final accepted = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatJoinConditionsTitle,
      message: l10n.alleycatJoinConditionsMessage,
      confirmText: l10n.alleycatJoinConditionsConfirm,
      cancelText: l10n.cancel,
    );
    if (accepted != true || !mounted) return;
    setState(() => _starting = true);
    try {
      if (!await LocationPermissionService.ensureForegroundPermission()) {
        if (mounted) _snack(l10n.alleycatLocationDenied);
        return;
      }
      Position? fix;
      if (_userPos != null) {
        fix = Position(
          latitude: _userPos!.latitude,
          longitude: _userPos!.longitude,
          timestamp: DateTime.now(),
          accuracy: _userAccuracyM > 0 ? _userAccuracyM : 0,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 0,
          speedAccuracy: 0,
        );
      } else {
        fix = await _oneShotFix();
      }
      if (fix == null || !mounted) {
        // Edge case only (e.g. an emulator with no location set) — never leave
        // the button spinning.
        _snack(l10n.alleycatLocationUnavailable);
        return;
      }

      final cps =
          await ref.read(alleycatCheckpointsProvider(widget.event.id).future);
      if (!mounted) return;
      if (cps.isEmpty) {
        _snack(l10n.alleycatLoadError);
        return;
      }
      final startCp = cps.firstWhere((c) => c.isStart);
      final startLoc = startCp.location;
      if (startLoc == null) return;
      final dist = Geolocator.distanceBetween(
          fix.latitude, fix.longitude, startLoc.latitude, startLoc.longitude);
      if (dist > startCp.radiusM) {
        _snack(l10n.alleycatNotNearStart((dist / 1000).toStringAsFixed(2)));
        return;
      }

      final sentAt = DateTime.now().toUtc();
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatStart,
        params: {
          'p_event_id': widget.event.id,
          'p_lat': fix.latitude,
          'p_lng': fix.longitude,
          'p_accuracy_m': fix.accuracy,
          'p_integrity': _integrityPayload(),
          'p_clock': {
            'device_now': sentAt.toIso8601String(),
            'lag_ms': ref.read(clockSyncProvider).roundTrip.inMilliseconds,
          },
        },
      ) as Map<String, dynamic>;

      // [ALLC-SEC-005] Anchor the local clock to the server timeline from the
      // start response itself, so the timer always runs even if the device
      // clock is off.
      ref.read(clockSyncProvider.notifier).sampleFromServer(
            serverNowRaw: res['server_now'],
            deviceSentAt: sentAt,
            deviceReceivedAt: DateTime.now().toUtc(),
          );

      final runId = res['run_id'] as String;
      final startedAt = DateTime.tryParse(res['started_at'] as String? ?? '') ??
          DateTime.now().toUtc();
      if (!mounted) return;

      ref.read(alleycatRunProvider.notifier).init(
            runId: runId,
            eventId: widget.event.id,
            eventName: widget.event.name,
            checkpoints: cps,
            startedAtUtc: startedAt.toUtc(),
            qrEnabled: widget.event.qrEnabled,
          );
      _log.info('run started: $runId');

      // [ALLC-QR-002] Register the GPS arrival at the start line immediately so
      // the start QR is available without waiting for the next live fix.
      if (widget.event.qrEnabled) {
        unawaited(ref.read(alleycatRunProvider.notifier).arriveAt(
              startCp.id,
              fix.latitude,
              fix.longitude,
              accuracyM: fix.accuracy,
              mock: fix.isMocked,
            ));
      }

      // [ALLC-036] Start recording the ride and stay on the map — the map +
      // carousel ARE the live run HUD (no separate run screen).
      await _startTrackingRide();
      if (!mounted) return;
      ref.invalidate(alleycatMyRunProvider(widget.event.id));
      _snack(l10n.alleycatRunStarted);
    } catch (e, st) {
      _log.error('start run failed', e, st);
      if (mounted) _snack(l10n.alleycatStartFailed(e.toAppError().message));
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  // [ALLC-036] An active run needs no manual "continue": opening this screen
  // hydrates the run (visited stamps + live timer) and resumes ride recording
  // automatically. See `_hydrateActiveRun`.

  void _refreshAfterReturn() {
    ref.invalidate(alleycatMyRunProvider(widget.event.id));
    ref.invalidate(alleycatEventsProvider);
    final runId = _visitedForRunId;
    if (runId != null) {
      // Re-fetch stamps/times — the run just produced new visits.
      _loadVisits(runId);
    }
  }

  void _snack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final e = widget.event;

    final cpsAsync = ref.watch(alleycatCheckpointsProvider(e.id));
    final myRunAsync = ref.watch(alleycatMyRunProvider(e.id));
    final myRun = myRunAsync.whenOrNull(data: (r) => r);
    final myRunLoading = myRunAsync.isLoading;

    // [ALLC-QR] The backend-open window (activation minutes before `starts_at`
    // through `ends_at`) is evaluated on the SERVER-synced clock, so a desynced
    // device clock cannot make a live event look closed. While the config
    // loads, an un-ended live event is treated as open rather than blocked.
    final serverNow = ref.watch(clockSyncProvider).serverNow();
    final activationMinutes =
        ref.watch(alleycatActivationMinutesProvider).value;
    final live = activationMinutes == null
        ? (e.status == 'live' && !serverNow.isAfter(e.endsAt))
        : e.isOpenAt(serverNow, activationMinutes: activationMinutes);

    // [ALLC-033] Rebuild live when the run provider stamps a station (active
    // run on this map, or a scan done by the run screen underneath).
    ref.watch(alleycatRunProvider);

    // [ALLC-QR-002] A staff finish scan flips the server run to `finished` and
    // `refreshFromServer` mirrors it here; run the normal save/summary exit.
    ref.listen<AlleyCatRunState?>(alleycatRunProvider, (prev, next) {
      if (next == null || next.eventId != e.id || !next.qrEnabled) return;
      if (!next.finished || _finishHandled || _finishing) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_completeRide());
      });
    });

    // [ALLC-SEC-004] Anti-cheat gate (PROD builds only).
    final integrity = ref.watch(locationIntegrityProvider);
    final blocked = AlleyCatIntegrityGate.blocks(integrity);

    // [ALLC-029] Mirror the app-wide live position (same single geolocator
    // stream as the home map — no per-screen stream). The follow camera then
    // reframes when the rider moves so the dot is never frozen off-frame.
    _syncLivePosition(ref.watch(livePositionProvider));

    // Live-update the visited set when an active run loads/refreshes.
    ref.listen<AsyncValue<AlleyCatRun?>>(alleycatMyRunProvider(e.id),
        (prev, next) {
      final run = next.whenOrNull(data: (r) => r);
      if (run != null && run.runId != _visitedForRunId) {
        _loadVisits(run.runId);
      }
    });

    // [ALLC-033] A server-active run with no in-memory state yet (app restarted
    // mid-run, or this screen re-opened) is hydrated so stations convert live.
    if (myRun != null &&
        myRun.isActive &&
        ref.read(alleycatRunProvider) == null) {
      unawaited(_hydrateActiveRun(myRun));
    }

    final checkpoints =
        cpsAsync.whenOrNull(data: (c) => c) ?? const <AlleyCatCheckpoint>[];
    if (cpsAsync.isLoading == false && !_fitDone) {
      _fitToEvent(checkpoints);
    }

    final selectedCp = checkpoints.isEmpty
        ? null
        : checkpoints[_selected.clamp(0, checkpoints.length - 1)];

    return Scaffold(
      backgroundColor: colors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          // [ALLC-031] Keep the camera framing in sync with the real chrome.
          WidgetsBinding.instance.addPostFrameCallback((_) => _measureChrome());
          return Stack(
            children: [
              // ── Map ───────────────────────────────────────────
              Positioned.fill(child: _buildMap(checkpoints, selectedCp)),
              // ── Top header ────────────────────────────────────
              SafeArea(
                child: Padding(
                  key: _hudKey,
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.sm, AppSpacing.xs, AppSpacing.sm, 0),
                  child: Row(
                    children: [
                      _RoundHeaderButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.of(context).pop(),
                        semanticLabel:
                            MaterialLocalizations.of(context).backButtonTooltip,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: PremiumCard(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm),
                          // [ALLC-031] Match the home/map HUD card idiom
                          // (AppRadius.card) rather than a bespoke radius.
                          borderRadius: AppRadius.card,
                          blur: 14,
                          opacity: 0.12,
                          child: Row(
                            children: [
                              const AlleyCatBolt(size: 18),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(e.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.headlineSmall(
                                        colors.primary)),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              _HeaderStatusChip(event: e, live: live),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // ── Bottom panel ──────────────────────────────────
              Align(
                alignment: Alignment.bottomCenter,
                child: _buildPanel(constraints.maxHeight, checkpoints, myRun,
                    myRunLoading, live, l10n, colors),
              ),
              // [ALLC-SEC-004] Anti-cheat banner (PROD): the rally is disabled
              // while a mock/rooted/emulator device is detected.
              if (blocked)
                Positioned(
                  left: AppSpacing.md,
                  right: AppSpacing.md,
                  bottom: _panelHeightPx + AppSpacing.lg,
                  child: _IntegrityBlockedBanner(
                      colors: colors, l10n: l10n, reasons: integrity.reasons),
                ),
              // [ALLC-031] Camera control (bottom-right). Tap = Player Follow:
              // centers the rider on screen. Selecting a station switches to
              // "Location + player follow"; panning frees the camera.
              if (_userPos != null)
                Positioned(
                  right: AppSpacing.md,
                  bottom: _panelHeightPx + AppSpacing.lg,
                  child: Semantics(
                    button: true,
                    label: l10n.alleycatCameraRecenter,
                    child: GestureDetector(
                      onTap: _onCenterButton,
                      child: Builder(builder: (context) {
                        final isRider =
                            _cameraMode == _AlleyCatCameraMode.rider;
                        final buttonBg = isRider
                            ? colors.accent
                            : colors.surface.withValues(alpha: 0.95);
                        return Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: buttonBg,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isRider
                                  ? colors.surface
                                  : colors.textMuted.withValues(alpha: 0.2),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.18),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          // [ALLC-031] Readable icon on both backgrounds: black
                          // on the light surface, contrast on the accent.
                          child: Icon(
                            Icons.my_location,
                            color: isRider
                                ? alleycatOnColor(colors.accent)
                                : alleycatOnColor(colors.surface),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              if (_starting)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Container(
                      color: Colors.black26,
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(
                          color: colors.accentForeground),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMap(
      List<AlleyCatCheckpoint> checkpoints, AlleyCatCheckpoint? selectedCp) {
    final colors = context.hakuyColors;
    final themeAsync = ref.watch(themeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mapTheme =
        isDark ? ProtomapsThemes.darkV4() : ProtomapsThemes.lightV4();
    final resolvedTheme =
        mapTheme.copyWith(id: isDark ? 'dark_v4' : 'light_v4');
    final tileProvider = RetryVectorTileProvider(
      delegate: NetworkVectorTileProvider(
        urlTemplate: 'https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt',
        maximumZoom: 15,
      ),
    );

    final center = _userPos ??
        (checkpoints.isNotEmpty && checkpoints.first.location != null
            ? checkpoints.first.location!
            : const LatLng(
                AppConstants.defaultLatitude, AppConstants.defaultLongitude));

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: center,
        initialZoom: AppConstants.defaultMapZoom,
        maxZoom: 19,
        onMapEvent: _onMapEvent,
      ),
      children: [
        VectorTileLayer(
          key: ValueKey(
              themeAsync.whenOrNull(data: (t) => t.effectiveTheme.name) ??
                  'light'),
          tileProviders: TileProviders({'protomaps': tileProvider}),
          theme: resolvedTheme,
          maximumZoom: 19,
        ),
        // Selected checkpoint radius (in meters).
        if (selectedCp?.location != null)
          CircleLayer(
            circles: [
              CircleMarker(
                point: selectedCp!.location!,
                radius: selectedCp.radiusM,
                useRadiusInMeter: true,
                color: colors.accent.withValues(alpha: 0.12),
                borderColor: colors.accent.withValues(alpha: 0.55),
                borderStrokeWidth: 1.5,
              ),
            ],
          ),
        if (checkpoints.isNotEmpty)
          MarkerLayer(
            markers: [
              for (final (i, cp) in checkpoints.indexed)
                if (cp.location != null)
                  Marker(
                    point: cp.location!,
                    width: 56,
                    height: 56,
                    child: _CheckpointMapMarker(
                      letter: _stationBadge(checkpoints, i),
                      isStart: cp.isStart,
                      isVisited: _isVisitedCp(cp.id),
                      isSelected: i == _selected,
                      onTap: () {
                        setState(() {
                          _selected = i;
                          _expanded = true;
                        });
                        _recenterSelected(cp);
                        if (_pageController.hasClients) {
                          _pageController.animateToPage(
                            i,
                            duration: AppDurations.normal,
                            curve: Curves.easeOut,
                          );
                        }
                      },
                    ),
                  ),
            ],
          ),
        // Rider position — bike marker + accuracy halo (capped so a bad mock
        // accuracy can never scale the marker off the map).
        if (_userPos != null)
          MarkerLayer(
            markers: [
              Marker(
                point: _userPos!,
                width: _riderMarkerSize,
                height: _riderMarkerSize,
                child: _RiderMarker(colors: colors),
              ),
            ],
          ),
      ],
    );
  }

  double get _riderMarkerSize {
    if (_userAccuracyM <= 0) return 64;
    return (_userAccuracyM * 2).clamp(64.0, 160.0);
  }

  // [ALLC-028] Expanded panel must always leave enough room for the carousel
  // cards (image + name + distance). 52% of the map height on short devices
  // squeezes the cards and causes RenderFlex overflows — never go below a
  // comfortable minimum, and never cover more than the map can spare. The
  // minimum grows with the user's text size so large type is not clipped.
  // Expanded panel height: ~half the map, always leaving map on top.
  double _expandedPanelHeight(double h, double textScale) {
    final minH = 260.0 * textScale;
    final upper = max(h * 0.8, minH);
    return (h * 0.5).clamp(minH, upper);
  }

  Widget _buildPanel(
    double maxHeight,
    List<AlleyCatCheckpoint> checkpoints,
    AlleyCatRun? myRun,
    bool myRunLoading,
    bool live,
    AppLocalizations l10n,
    HakuyColorScheme colors,
  ) {
    // [ALLC-028] Both heights scale with the user's text size so dynamic type
    // cannot clip the bar/panel content. The resulting height is still stored
    // in [_panelHeightPx] so the camera fit insets track the real chrome.
    final collapsedH =
        AppSpacing.scale(context, 64.0) + MediaQuery.paddingOf(context).bottom;
    final height = _expanded
        ? _expandedPanelHeight(
            maxHeight, MediaQuery.textScalerOf(context).scale(1))
        : collapsedH;
    _panelHeightPx = height;

    // No height animation: laying the expanded Column out at intermediate
    // heights (86 → full) overflowed its fixed header/CTA chrome. Content and
    // height switch in the same frame instead.
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.96),
        borderRadius:
            const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: _expanded
            ? _buildExpandedPanel(
                checkpoints, myRun, myRunLoading, live, l10n, colors)
            : _buildCollapsedBar(
                checkpoints, myRun, myRunLoading, live, l10n, colors),
      ),
    );
  }

  Widget _buildCollapsedBar(
    List<AlleyCatCheckpoint> checkpoints,
    AlleyCatRun? myRun,
    bool myRunLoading,
    bool live,
    AppLocalizations l10n,
    HakuyColorScheme colors,
  ) {
    // [ALLC-QR-002] Selected station's QR state drives the compact affordance.
    final selectedCp = checkpoints.isEmpty
        ? null
        : checkpoints[_selected.clamp(0, checkpoints.length - 1)];
    final finishQr = _shouldShowFinishQr();
    final showQr =
        !finishQr && selectedCp != null && _needsQrCheckIn(selectedCp.id);
    // [ALLC-QR-003] Single source of truth for "already registered": the live
    // notifier. The cached provider row is only a fallback while it loads.
    // [ALLC-ABANDON] In-memory state wins; the server row covers a cold open.
    final runState = _runForThisEvent();
    final abandoned =
        (runState?.abandoned ?? false) || (myRun?.isAbandoned ?? false);
    final runActive =
        (runState != null && !runState.finished && !runState.abandoned) ||
            (myRun?.isActive ?? false);
    return AlleyCatCollapsedBar(
      l10n: l10n,
      colors: colors,
      checkpointCount: checkpoints.length,
      myRun: myRun,
      loading: myRunLoading,
      live: live,
      event: widget.event,
      finishQr: finishQr,
      showQr: showQr,
      abandoned: abandoned,
      runActive: runActive,
      onAbandon: _confirmAbandon,
      onExpand: () => _setExpanded(true),
      onJoin: _handleJoin,
      onFinishQr: _openFinishQr,
      onCheckpointQr: selectedCp == null
          ? null
          : () => _openCheckpointQr(selectedCp.id, selectedCp.name),
    );
  }

  Widget _buildExpandedPanel(
    List<AlleyCatCheckpoint> checkpoints,
    AlleyCatRun? myRun,
    bool myRunLoading,
    bool live,
    AppLocalizations l10n,
    HakuyColorScheme colors,
  ) {
    final finishQr = _shouldShowFinishQr();
    // [ALLC-ABANDON] Mirror the collapsed bar's abandon state.
    final runState = _runForThisEvent();
    final abandoned =
        (runState?.abandoned ?? false) || (myRun?.isAbandoned ?? false);
    final runActive =
        (runState != null && !runState.finished && !runState.abandoned) ||
            (myRun?.isActive ?? false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _setExpanded(false),
          child: Semantics(
            button: true,
            label: l10n.close,
            child: Padding(
              // [ALLC-036] Title and the collapse chevron share ONE row so the
              // chevron's top spacing equals its right spacing (both lg) and it
              // centres on the title.
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
              child: Row(
                children: [
                  Expanded(
                    child: Text(l10n.alleycatStationsListTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headlineSmall(colors.primary)),
                  ),
                  if (myRun != null && myRun.isActive) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                        '${l10n.alleycatStationsShort} ${checkpoints.where((c) => _isVisitedCp(c.id)).length}/${checkpoints.length}',
                        style:
                            AppTypography.labelMedium(colors.accentForeground)),
                  ],
                  const SizedBox(width: AppSpacing.sm),
                  Icon(Icons.keyboard_arrow_down, color: colors.textMuted),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (checkpoints.isEmpty)
          Expanded(
            child: Center(
              child: Text(l10n.alleycatLoadError,
                  style: AppTypography.bodySmall(colors.textMuted)),
            ),
          )
        else
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: checkpoints.length,
              onPageChanged: (i) {
                setState(() => _selected = i);
                if (checkpoints[i].location != null) {
                  _recenterSelected(checkpoints[i]);
                }
              },
              itemBuilder: (context, i) {
                final cp = checkpoints[i];
                final arrivalAt = _arrivalTimeOf(cp.id);
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() => _selected = i);
                    _recenterSelected(cp);
                    if (_pageController.hasClients) {
                      _pageController.animateToPage(
                        i,
                        duration: AppDurations.normal,
                        curve: Curves.easeOutCubic,
                      );
                    }
                  },
                  child: _StationCard(
                    checkpoint: cp,
                    letter: _stationBadge(checkpoints, i),
                    distanceM: _distanceTo(cp),
                    insideRadius: _insideRadius(cp),
                    isVisited: _isVisitedCp(cp.id),
                    needsQr: _needsQrCheckIn(cp.id),
                    arrivalLabel:
                        arrivalAt == null ? null : _arrivalLabel(arrivalAt),
                    stampLabel: _stampLabel(cp, l10n),
                    onQrTap: () => _openCheckpointQr(cp.id, cp.name),
                    l10n: l10n,
                    colors: colors,
                  ),
                );
              },
            ),
          ),
        Padding(
          padding: EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Text('${_selected + 1} / ${checkpoints.length}',
                    style: AppTypography.labelMedium(colors.textMuted)),
              ),
              if (finishQr) ...[
                Flexible(
                  child: _FinishQrButton(
                    colors: colors,
                    onTap: _openFinishQr,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              _PrimaryCta(
                myRun: myRun,
                loading: myRunLoading,
                live: live,
                event: widget.event,
                onJoin: _handleJoin,
                l10n: l10n,
                colors: colors,
                liveRunActive: runActive,
                abandoned: abandoned,
                onAbandon: _confirmAbandon,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // [ALLC-027] Expand/collapse the station panel. The camera framing always
  // tracks the measured panel height, so after the height change we reframe:
  // on expand to frame the selected station (+rider); on collapse to re-fit
  // rider+station or re-centre the rider. Free mode is left untouched.
  void _setExpanded(bool value) {
    if (_expanded == value) return;
    setState(() => _expanded = value);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_cameraMode == _AlleyCatCameraMode.free) return;
      if (value) {
        final cps = ref
            .read(alleycatCheckpointsProvider(widget.event.id))
            .asData
            ?.value;
        if (cps == null || cps.isEmpty) return;
        _recenterSelected(cps[_selected.clamp(0, cps.length - 1)]);
        return;
      }
      final pos = _userPos;
      if (pos == null) return;
      if (_cameraMode == _AlleyCatCameraMode.rider) {
        _centerRider(pos);
      } else {
        _fitRiderAndSelected(pos, force: true);
      }
    });
  }

  double? _distanceTo(AlleyCatCheckpoint cp) {
    final pos = _userPos;
    final loc = cp.location;
    if (pos == null || loc == null) return null;
    return Geolocator.distanceBetween(
        pos.latitude, pos.longitude, loc.latitude, loc.longitude);
  }

  bool _insideRadius(AlleyCatCheckpoint cp) {
    final d = _distanceTo(cp);
    return d != null && d <= cp.radiusM;
  }
}

// ── Collapsed bottom bar ─────────────────────────────────────────────────────
// [ALLC-036] Extracted from the screen state so the two-line compact join CTA
// and the single-line title can be pumped in isolation (see
// test/features/alleycat/alleycat_collapsed_bar_test.dart) at large text
// scales without booting the whole map/geolocator stack.
class AlleyCatCollapsedBar extends StatelessWidget {
  final AppLocalizations l10n;
  final HakuyColorScheme colors;
  final int checkpointCount;
  final AlleyCatRun? myRun;
  final bool loading;
  final bool live;
  final AlleyCatEvent event;
  final bool finishQr;
  final bool showQr;
  // [ALLC-ABANDON] The run was abandoned / is still active, plus the abandon
  // action (red text, no background) surfaced by the carousel footer.
  final bool abandoned;
  final bool runActive;
  final VoidCallback onAbandon;
  final VoidCallback onExpand;
  final Future<void> Function() onJoin;
  final VoidCallback onFinishQr;
  final VoidCallback? onCheckpointQr;

  const AlleyCatCollapsedBar({
    super.key,
    required this.l10n,
    required this.colors,
    required this.checkpointCount,
    required this.myRun,
    required this.loading,
    required this.live,
    required this.event,
    required this.finishQr,
    required this.showQr,
    required this.onExpand,
    required this.onJoin,
    required this.onFinishQr,
    this.abandoned = false,
    this.runActive = false,
    this.onAbandon = _noop,
    this.onCheckpointQr,
  });

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onExpand,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        child: Row(
          children: [
            _DragHandle(colors: colors),
            const SizedBox(width: AppSpacing.md),
            // [ALLC-036] The title keeps a single line; the compact CTA renders
            // "Registrarme" / "(estoy en la salida)" as two explicit lines, so
            // the title is never squeezed into wrapping.
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.alleycatStationsListTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelMedium(colors.primary)),
                  Text(l10n.alleycatStations(checkpointCount),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelSmall(colors.textMuted)),
                ],
              ),
            ),
            // [ALLC-QR-003] The join CTA and a QR action are mutually
            // exclusive: once a run exists the only trailing action is the QR
            // (or the finish QR). When no QR action is due the CTA trails;
            // otherwise the QR is the RIGHTMOST element, and the flexible title
            // pushes it flush to the bar's trailing edge.
            if (finishQr) ...[
              const SizedBox(width: AppSpacing.sm),
              _FinishQrButton(
                colors: colors,
                compact: true,
                onTap: onFinishQr,
              ),
            ] else if (showQr && onCheckpointQr != null) ...[
              const SizedBox(width: AppSpacing.sm),
              _QrCheckInBadge(
                colors: colors,
                compact: true,
                onTap: onCheckpointQr!,
              ),
            ] else
              Flexible(
                child: _PrimaryCta(
                    myRun: myRun,
                    loading: loading,
                    live: live,
                    event: event,
                    onJoin: onJoin,
                    l10n: l10n,
                    colors: colors,
                    compact: true,
                    liveRunActive: runActive,
                    abandoned: abandoned,
                    onAbandon: onAbandon),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Primary CTA (Registrarme / ABANDONAR / COMPLETADO) ───────────────────────
//  * no run + live        → "Registrarme" (golden button).
//  * run active           → red, background-less "ABANDONAR" (guarded popup).
//  * run abandoned        → red all-caps "ABANDONASTE" label, not tappable.
//  * run finished         → an accent ALL-CAPS "COMPLETADO"/"FINISHED" label,
//                           no background, not tappable.
//  * no run + not live    → muted "Finalizado"/"No abierto" label.

class _PrimaryCta extends StatelessWidget {
  final AlleyCatRun? myRun;
  final bool loading;
  final bool live;
  final AlleyCatEvent event;
  final Future<void> Function() onJoin;
  final AppLocalizations l10n;
  final HakuyColorScheme colors;

  // [ALLC-036] Collapsed-bar variant: the join CTA renders as two explicit
  // lines ("Registrarme" / "(estoy en la salida)") instead of soft-wrapping.
  final bool compact;

  // [ALLC-QR-003] A live run exists in the notifier for this event. This is the
  // single source of truth for "already registered", so the CTA and the QR
  // affordances can never both render (the provider lookup and the notifier
  // used to disagree during the post-join refresh).
  final bool liveRunActive;

  // [ALLC-ABANDON] The run was abandoned, and the guarded abandon action.
  final bool abandoned;
  final VoidCallback onAbandon;

  const _PrimaryCta({
    required this.myRun,
    required this.loading,
    required this.live,
    required this.event,
    required this.onJoin,
    required this.l10n,
    required this.colors,
    this.compact = false,
    this.liveRunActive = false,
    this.abandoned = false,
    this.onAbandon = _noop,
  });

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    final run = myRun; // local alias — fields don't promote.

    // Wait for the run lookup before offering "Registrarme" (avoids a flash
    // that would fail with "already have a run").
    if (loading) return const SizedBox.shrink();

    // Abandoned: red status word only, no background.
    if (abandoned) {
      return _statusLabel(
          l10n.alleycatAbandoned.toUpperCase(), HakuyColors.error);
    }

    // Active run: the carousel action is the red, background-less ABANDONAR,
    // which always goes through the safety popup.
    if (liveRunActive || (run != null && run.isActive)) {
      return _textAction(
          l10n.alleycatAbandonButton, HakuyColors.error, onAbandon);
    }

    // Finished: status word only, all caps, no background.
    if (run != null) {
      return _statusLabel(
          l10n.alleycatCompleted.toUpperCase(), colors.accentForeground);
    }

    if (live) {
      // [ALLC-036] Collapsed bar renders the two lines explicitly; the expanded
      // panel keeps the single soft-wrapping label.
      if (compact) {
        return _ctaButton(
          label: l10n.alleycatJoin,
          primary: l10n.alleycatJoinPrimary,
          secondary: l10n.alleycatJoinSecondary,
          onTap: onJoin,
        );
      }
      return _ctaButton(label: l10n.alleycatJoin, onTap: onJoin);
    }

    // Live but window not open yet / event finished.
    final label = event.status == 'finished'
        ? l10n.alleycatFinished
        : l10n.alleycatNotOpen;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Text(label, style: AppTypography.labelSmall(colors.textMuted)),
    );
  }

  Widget _statusLabel(String label, Color color) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: Text(
          label,
          maxLines: 1,
          style: AppTypography.labelMedium(color).copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
      );

  // Red text, no background, with a 44 dp tap target.
  Widget _textAction(String label, Color color, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Text(
            label,
            maxLines: 1,
            style: AppTypography.labelMedium(color).copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
        ),
      );

  Widget _ctaButton({
    required String label,
    required VoidCallback onTap,
    String? primary,
    String? secondary,
  }) {
    final onAccent = alleycatOnColor(colors.accent);
    // [ALLC-036] Explicit two-line form: each line is a separate single-line
    // Text (never soft-wrapped) so the collapsed bar can clip/ellipsise safely
    // at small widths and large text scales without a RenderFlex overflow.
    final twoLine = primary != null && secondary != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // [ALLC-031] Keep the visual button compact but guarantee a 44 dp tap
        // target (the collapsed bar has the vertical room for it).
        constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
        alignment: Alignment.center,
        // The two-line compact CTA needs every pixel of the collapsed bar's
        // fixed height (a shorter 3-button nav inset + fallback font metrics
        // used to overflow the Column by ~2px).
        padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: twoLine ? AppSpacing.xs : AppSpacing.sm),
        decoration: BoxDecoration(
          color: colors.accent,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: twoLine
            ? Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    primary,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTypography.labelMedium(onAccent),
                  ),
                  Text(
                    secondary,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTypography.labelMedium(onAccent),
                  ),
                ],
              )
            // [ALLC-036] Expanded panel keeps the single label wrapping to at
            // most two lines.
            : Text(
                label,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: AppTypography.labelMedium(onAccent),
              ),
      ),
    );
  }
}

// ── Anti-cheat banner ────────────────────────────────────────────────────────
// [ALLC-SEC-004] Shown on the event map (PROD builds) when the device is
// flagged: mock GPS, mock-location app, emulator, or root.
class _IntegrityBlockedBanner extends StatelessWidget {
  final HakuyColorScheme colors;
  final AppLocalizations l10n;
  final List<String> reasons;

  const _IntegrityBlockedBanner({
    required this.colors,
    required this.l10n,
    required this.reasons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.error.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.gpp_bad, color: Colors.white, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              l10n.alleycatMockBlocked,
              style: AppTypography.labelSmall(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Station carousel card ────────────────────────────────────────────────────
// [ALLC-020] Card layout: top placeholder image area (real photo later) and a
// footer with the name + live distance on the left and the checkpoint's letter
// (start/finish: flag only) big and right-aligned. A visited card greys out and
// stamps its check over the image area; below the check is either the split
// time since the previously stamped location, or "PARTIDA" on the start.

class _StationCard extends StatelessWidget {
  final AlleyCatCheckpoint checkpoint;
  final String letter;
  final double? distanceM;
  final bool insideRadius;
  final bool isVisited;
  // [ALLC-QR-002] Arrived (GPS) but not confirmed → pulsating QR affordance.
  final bool needsQr;
  final String? arrivalLabel;
  final String? stampLabel;
  final VoidCallback onQrTap;
  final AppLocalizations l10n;
  final HakuyColorScheme colors;

  const _StationCard({
    required this.checkpoint,
    required this.letter,
    required this.distanceM,
    required this.insideRadius,
    required this.isVisited,
    required this.needsQr,
    required this.arrivalLabel,
    required this.stampLabel,
    required this.onQrTap,
    required this.l10n,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final cp = checkpoint;
    final visited = isVisited;
    final muted = colors.textMuted;
    final primary = colors.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs + 2),
      child: PremiumCard(
        padding: EdgeInsets.zero,
        borderRadius: AppRadius.xl,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // [ALLC-006] Station photo when seeded, gradient placeholder as
              // the backdrop/fallback (also while loading or on error).
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: visited
                              ? [
                                  muted.withValues(alpha: 0.22),
                                  muted.withValues(alpha: 0.05),
                                ]
                              : [
                                  colors.accent.withValues(alpha: 0.25),
                                  colors.accent.withValues(alpha: 0.05),
                                ],
                        ),
                      ),
                    ),
                    if (cp.imageUrl != null)
                      CachedNetworkImage(
                        imageUrl: cp.imageUrl!,
                        fit: BoxFit.cover,
                        fadeInDuration: const Duration(milliseconds: 200),
                        placeholder: (_, __) => const SizedBox.shrink(),
                        errorWidget: (_, __, ___) => const SizedBox.shrink(),
                      ),
                    // Grey scrim over a visited station's photo.
                    if (visited && cp.imageUrl != null)
                      Container(color: muted.withValues(alpha: 0.45)),
                    // [ALLC-QR-002] Arrived but awaiting a staff scan: the
                    // pulsating QR is the primary call to action.
                    if (needsQr && !visited)
                      Center(
                        child: _QrCheckInBadge(
                          colors: colors,
                          onTap: onQrTap,
                        ),
                      ),
                    // Visited stamp: success check + split time (or PARTIDA)
                    // over the image. Sized up so it reads clearly on a photo.
                    if (visited && stampLabel != null)
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                // Confirmed station → success, matching the
                                // QR sheet's terminal confirmation.
                                color: colors.success,
                                border: Border.all(
                                    color: alleycatOnColor(colors.success),
                                    width: 3),
                              ),
                              child: Icon(Icons.check,
                                  size: 38,
                                  color: alleycatOnColor(colors.success)),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(stampLabel!,
                                style: AppTypography.headlineSmall(
                                        alleycatOnColor(colors.success))
                                    .copyWith(
                                  fontWeight: FontWeight.w800,
                                  shadows: const [
                                    Shadow(
                                        color: Colors.black54,
                                        blurRadius: 6,
                                        offset: Offset(0, 1)),
                                  ],
                                )),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.sm),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(cp.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.bodyMedium(
                                        visited ? muted : primary)),
                              ),
                              if (cp.isStart)
                                Text(l10n.alleycatInicioMeta,
                                    style: AppTypography.labelSmall(muted)),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          if (needsQr && !visited)
                            _ArrivalRow(
                              arrivalLabel: arrivalLabel,
                            )
                          else
                            _DistanceRow(
                              distanceM: distanceM,
                              insideRadius: insideRadius,
                              isVisited: visited,
                              colors: colors,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    // Big letter (or the start flag) — matches the map marker.
                    if (cp.isStart || letter.isNotEmpty)
                      Text(
                        cp.isStart ? '⚑' : letter,
                        style: TextStyle(
                          fontSize: 36,
                          height: 1.0,
                          fontWeight: FontWeight.w800,
                          color: visited
                              ? muted.withValues(alpha: 0.7)
                              : primary.withValues(alpha: 0.7),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DistanceRow extends StatelessWidget {
  final double? distanceM;
  final bool insideRadius;
  final bool isVisited;
  final HakuyColorScheme colors;

  const _DistanceRow({
    required this.distanceM,
    required this.insideRadius,
    required this.isVisited,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final String text;
    if (distanceM == null) {
      text = '—';
    } else if (insideRadius) {
      text = '★';
    } else if (distanceM! < 1000) {
      text = '${distanceM!.round()} m';
    } else {
      text = '${(distanceM! / 1000).toStringAsFixed(2)} km';
    }
    final color =
        insideRadius && !isVisited ? colors.accentForeground : colors.textMuted;
    return Row(
      children: [
        Icon(Icons.near_me, size: 14, color: color),
        const SizedBox(width: AppSpacing.xs),
        Text(text, style: AppTypography.labelMedium(color)),
      ],
    );
  }
}

// [ALLC-QR-002] Compact arrival stamp shown while a QR station is arrived but
// not yet staff-confirmed (replaces the distance row).
class _ArrivalRow extends StatelessWidget {
  final String? arrivalLabel;

  const _ArrivalRow({required this.arrivalLabel});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = arrivalLabel == null
        ? l10n.alleycatQrPending
        : l10n.alleycatQrArrivalWithTime(arrivalLabel!);
    // [ALLC-QR-002] Arrived but not staff-confirmed = pending (warning).
    const pending = HakuyColors.warning;
    return Row(
      children: [
        const Icon(Icons.access_time, size: 14, color: pending),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelMedium(pending),
          ),
        ),
      ],
    );
  }
}

// [ALLC-QR-002] Pulsating QR glyph. Tapping it opens the rotating-code sheet
// for the checkpoint it belongs to. Compact form is used in the collapsed bar.
class _QrCheckInBadge extends StatefulWidget {
  final HakuyColorScheme colors;
  final VoidCallback onTap;
  final bool compact;

  const _QrCheckInBadge({
    required this.colors,
    required this.onTap,
    this.compact = false,
  });

  @override
  State<_QrCheckInBadge> createState() => _QrCheckInBadgeState();
}

class _QrCheckInBadgeState extends State<_QrCheckInBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.slow,
  )..repeat(reverse: true);
  late final Animation<double> _scale = Tween<double>(begin: 0.94, end: 1.08)
      .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // [ALLC-QR-002] The pulsating affordance uses the theme's monochrome
    // foreground — black in the light theme, white in the dark theme — never an
    // accent hue. Confirmed stations use success (see the QR sheet).
    final fill = widget.colors.primary;
    final onFill = alleycatOnColor(fill);
    if (widget.compact) {
      return Semantics(
        button: true,
        label: l10n.alleycatQrCheckIn,
        child: GestureDetector(
          onTap: widget.onTap,
          behavior: HitTestBehavior.opaque,
          child: ScaleTransition(
            scale: _scale,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: fill,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: fill.withValues(alpha: 0.45),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(Icons.qr_code_2, color: onFill, size: 22),
            ),
          ),
        ),
      );
    }
    return Semantics(
      button: true,
      label: l10n.alleycatQrCheckIn,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: ScaleTransition(
          scale: _scale,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: fill,
                  border: Border.all(color: onFill, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: fill.withValues(alpha: 0.5),
                      blurRadius: 16,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(Icons.qr_code_2, size: 38, color: onFill),
              ),
              const SizedBox(height: AppSpacing.sm),
              // Label on its own surface pill so it stays legible over an
              // arbitrary station photo.
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm, vertical: 2),
                decoration: BoxDecoration(
                  color: widget.colors.surface.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Text(
                  l10n.alleycatQrCheckIn,
                  style: AppTypography.labelMedium(fill)
                      .copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// [ALLC-QR-002] Prominent finish affordance: at the start line, once every
// station is confirmed, the participant shows the start QR again; the staff
// scanner infers it is the finish code.
class _FinishQrButton extends StatelessWidget {
  final HakuyColorScheme colors;
  final VoidCallback onTap;
  final bool compact;

  const _FinishQrButton({
    required this.colors,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Solid affordance: use the bright foreground accent so it is visible on
    // the dark map (raw #5C0000 is nearly invisible on black).
    final fill = colors.accentForeground;
    final onFill = alleycatOnColor(fill);
    return Semantics(
      button: true,
      label: l10n.alleycatQrFinish,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
            horizontal: compact ? AppSpacing.sm : AppSpacing.md,
            vertical: compact ? AppSpacing.xs : AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: [
              BoxShadow(
                color: fill.withValues(alpha: 0.4),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.qr_code_2, size: compact ? 16 : 20, color: onFill),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  compact ? l10n.alleycatQrFinishShort : l10n.alleycatQrFinish,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelMedium(onFill)
                      .copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Rider (current location) marker ───────────────────────────────────────────

class _RiderMarker extends StatelessWidget {
  final HakuyColorScheme colors;
  const _RiderMarker({required this.colors});

  @override
  Widget build(BuildContext context) {
    // Bright foreground accent: the raw dark-theme accent is invisible on the
    // dark map for a marker the rider must be able to spot.
    final accent = colors.accentForeground;
    final onMarker = alleycatOnColor(accent);
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent.withValues(alpha: 0.18),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Center(
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent,
            border: Border.all(color: onMarker, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.5),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(Icons.directions_bike, size: 24, color: onMarker),
        ),
      ),
    );
  }
}

// ── Map checkpoint marker ─────────────────────────────────────────────────────

class _CheckpointMapMarker extends StatelessWidget {
  final String letter; // '' means the start/finish (no letter).
  final bool isStart;
  final bool isVisited;
  final bool isSelected;
  final VoidCallback onTap;

  const _CheckpointMapMarker({
    required this.letter,
    required this.isStart,
    required this.isVisited,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    // Confirmed stations read success (same semantic as the QR sheet); the
    // start owns the flag and unvisited stations stay on primary.
    final bg = isVisited
        ? colors.success
        : isStart
            ? HakuyColors.prismaLegendary
            : colors.primary;
    final label = isVisited
        ? '✓'
        : isStart
            ? '⚑'
            : letter;
    // Only the letter (or flag) is drawn, centered exactly on the point.
    // Unvisited stations match the bike-marker badge size; visited stations
    // shrink to the compact size.
    final size = isVisited ? 34.0 : 42.0;
    final fontSize = isVisited ? 16.0 : 19.0;
    // [ALLC-031] Readable letter in every theme (black on white/gold, white on
    // the dark blood accent).
    final fg = alleycatOnColor(bg);

    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bg.withValues(alpha: isVisited ? 1 : 0.9),
            shape: BoxShape.circle,
            border: Border.all(
              color: fg,
              width: isSelected ? 3 : 2,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: bg.withValues(alpha: 0.6),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: fg,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Small chrome ─────────────────────────────────────────────────────────────

class _RoundHeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? semanticLabel;
  const _RoundHeaderButton({
    required this.icon,
    required this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: 0.9),
            shape: BoxShape.circle,
            border: Border.all(color: colors.textMuted.withValues(alpha: 0.2)),
          ),
          child: Icon(icon, color: colors.primary, size: 22),
        ),
      ),
    );
  }
}

class _DragHandle extends StatelessWidget {
  final HakuyColorScheme colors;
  const _DragHandle({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 5,
      decoration: BoxDecoration(
        color: colors.textMuted.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
    );
  }
}

// ── Header status: never "En vivo" ───────────────────────────────────────────
// [ALLC-035] Right side of the event title. While the event is live this shows
// the rider's TOTAL time since the start marker was stamped (server-anchored,
// ticking every second); with no run yet it shows a pulsing live dot; once the
// event is no longer live it reads FINALIZADO in red.

class _HeaderStatusChip extends ConsumerStatefulWidget {
  final AlleyCatEvent event;
  // [ALLC-SEC-005] Server-synced live flag passed down from the screen.
  final bool live;
  const _HeaderStatusChip({required this.event, required this.live});

  @override
  ConsumerState<_HeaderStatusChip> createState() => _HeaderStatusChipState();
}

class _HeaderStatusChipState extends ConsumerState<_HeaderStatusChip> {
  Timer? _ticker;
  bool _pulseOn = false;

  @override
  void initState() {
    super.initState();
    // [ALLC-SEC-005] Calibrate the device↔server offset so the elapsed timer is
    // anchored to the server timeline from the first frame (a desynced device
    // clock must not stall the timer at 00:00).
    Future.microtask(() => ref.read(clockSyncProvider.notifier).syncNow());
    // 1 s heartbeat: refreshes the ticking timer, and when nobody is running
    // yet it alternates the live-dot opacity for the pulse effect.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || !widget.live) return;
      setState(() => _pulseOn = !_pulseOn);
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final e = widget.event;

    // Live run state first (stamped stations / active run on this screen),
    // then the server run row for finished states. The run provider
    // is app-wide, so its state only counts when it belongs to this event.
    final runState = ref.watch(alleycatRunProvider);
    final sameEventRun =
        runState != null && runState.eventId == e.id ? runState : null;
    final myRun =
        ref.watch(alleycatMyRunProvider(e.id)).whenOrNull(data: (r) => r);

    if (!widget.live) {
      // A live event that simply has not reached its open window yet (or whose
      // activation config is still loading) must not read as "Finished" — only
      // a genuinely closed/over event does. `widget.live` already folds in the
      // activation lead time and the server-anchored clock.
      final now = ref.watch(clockSyncProvider).serverNow();
      final draft = e.status == 'draft';
      final cancelled = e.status == 'cancelled';
      final over = e.status == 'finished' || now.isAfter(e.endsAt);
      final closed = !draft && (cancelled || over);
      return _StatusPill(
        label: closed ? l10n.alleycatFinished : l10n.alleycatNotOpen,
        color: closed ? colors.error : colors.textMuted,
        colors: colors,
      );
    }

    // [ALLC-QR] A QR run's clock is anchored to the START STAFF SCAN: the server
    // re-anchors `started_at` to that instant. Until the start checkpoint is
    // confirmed the elapsed readout must not count from registration, so fall
    // through to the pulsing live dot instead.
    final qrStartConfirmed = !e.qrEnabled ||
        (sameEventRun?.visitedIds.contains(sameEventRun.startCheckpoint.id) ??
            false);
    DateTime? startedUtc;
    if (sameEventRun != null &&
        !sameEventRun.finished &&
        !sameEventRun.abandoned &&
        qrStartConfirmed) {
      startedUtc = sameEventRun.startedAtUtc;
    } else if (!e.qrEnabled && (myRun?.isActive ?? false)) {
      startedUtc = myRun!.startedAt?.toUtc();
    }

    if (startedUtc != null) {
      // [ALLC-SEC-005] Elapsed time is measured on the server timeline, so a
      // wrong/edited device clock cannot freeze or skew the rally timer.
      final clock = ref.watch(clockSyncProvider);
      var elapsed = clock.serverNow().difference(startedUtc);
      if (elapsed.isNegative) elapsed = Duration.zero;
      return _StatusPill(
        label: formatElapsed(elapsed),
        color: colors.accentForeground,
        colors: colors,
        // Tabular figures + a fixed floor keep the title from reflowing when
        // the readout flips M:SS → H:MM:SS.
        minWidth: 64,
      );
    }

    final finishedSeconds = sameEventRun?.finished == true
        ? sameEventRun?.totalSeconds
        : (myRun?.isFinished ?? false)
            ? myRun?.totalSeconds
            : null;
    if (finishedSeconds != null) {
      return _StatusPill(
        label: formatElapsed(Duration(seconds: finishedSeconds)),
        color: colors.accentForeground,
        colors: colors,
        minWidth: 64,
      );
    }

    // Live but nobody running yet → pulsing live dot (no text).
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.accentForeground.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: AnimatedOpacity(
        opacity: _pulseOn ? 0.35 : 1.0,
        duration: AppDurations.slow,
        curve: Curves.easeInOut,
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.accentForeground,
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final HakuyColorScheme colors;
  final double? minWidth;

  const _StatusPill({
    required this.label,
    required this.color,
    required this.colors,
    this.minWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: minWidth ?? 0),
        child: Text(
          label,
          textAlign: TextAlign.center,
          // [ALLC-035] Legible numeric style with equal-width digits so the
          // live timer stops jittering the header title every second.
          style: AppTypography.labelLarge(color).copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }
}

// ── Shared helpers ───────────────────────────────────────────────────────────

// [ALLC-031] Readable foreground for content drawn on a solid [bg] (marker
// letters, badges, icons). Picks near-black on light/gold/amber backgrounds
// (gold, warning, the dark theme's white primary) and white on dark ones — so
// content never vanishes as white-on-gold / white-on-amber. The 0.30 cutoff is
// tuned so the amber pending badge and the light-theme gold take dark content
// while the dark-theme accent keeps white.
Color alleycatOnColor(Color bg) =>
    bg.computeLuminance() > 0.30 ? Colors.black : Colors.white;

// [ALLC-020] Rally letter for the checkpoint at [index] of the (ordered)
// manifest [checkpoints]. Timed stations are lettered A, B, C… in route order;
// the start/finish checkpoint has no letter (it is flagged only).
String _stationBadge(List<AlleyCatCheckpoint> checkpoints, int index) {
  if (index < 0 || index >= checkpoints.length) return '';
  if (checkpoints[index].isStart) return '';
  var stationsBefore = 0;
  for (var k = 0; k < index; k++) {
    if (!checkpoints[k].isStart) stationsBefore++;
  }
  return stationsBefore >= 26 ? '' : String.fromCharCode(0x41 + stationsBefore);
}
