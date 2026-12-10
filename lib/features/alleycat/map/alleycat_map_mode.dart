import 'dart:async';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/core/constants/supabase_schema.dart';
import 'package:hakuy/core/extensions/error_mapper.dart';
import 'package:hakuy/core/utils/app_logger.dart';
import 'package:hakuy/shared/models/alleycat_event.dart';
import 'package:hakuy/shared/models/alleycat_run.dart';
import 'package:hakuy/shared/services/supabase_config.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/services/clock_sync_service.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/services/live_position_provider.dart';
import '../../../shared/services/location_integrity_service.dart';
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/utils/map_camera_animator.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../tracking/screens/ride_summary_screen.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../providers/alleycat_config_providers.dart';
import '../providers/alleycat_mode_provider.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';
import '../qr/alleycat_qr_sheet.dart';
import '../utils/alleycat_camera_math.dart';
import '../widgets/alleycat_celebration.dart';
import '../widgets/alleycat_checkpoint_marker.dart';
import '../widgets/alleycat_colors.dart';

// [ALLC-SHELL] The AlleyCat rally surface, hosted by the home map. The map owns
// the single [FlutterMap]; this mixin contributes the checkpoint layers, the
// three camera behaviours, the bottom station carousel (which replaces the
// NavBar) and the whole run lifecycle (register → GPS arrivals → rotating QR →
// finish/abandon → ride save) exactly as the retired event map screen did.
//
// Host contract:
//  * [alleyCatMapController] / [alleyCatCameraAnim] — the host map's controller.
//  * [alleyCatHudKey] — the host must attach this key to its top HUD so the
//    camera framing tracks the real chrome.
//  * call [alleyCatInit]/[alleyCatDispose] from the host's initState/dispose,
//    [alleyCatBuild] at the top of build, and [alleyCatOnMapEvent] from the
//    map's onMapEvent callback.
enum EventCameraMode { free, rider, goal }

// Floor for the initial event fit: ~a few km visible, so a bad/short bounds can
// never leave the rally map zoomed out to city/global scale.
const double _minFitZoom = 12.0;

mixin EventMapMode<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  final _log = AppLogger('AlleyCatMap');

  // ── Host-provided ────────────────────────────────────────────────────────────
  MapController get alleyCatMapController;
  MapCameraAnimator get alleyCatCameraAnim;

  // Attached by the host to its top HUD.
  final GlobalKey alleyCatHudKey = GlobalKey();

  // ── State ────────────────────────────────────────────────────────────────────
  EventCameraMode _cameraMode = EventCameraMode.goal;
  LatLng? _userPos;
  double _userAccuracyM = -1;
  bool _locating = false;
  LatLng? _lastFollowPos;
  bool _expanded = false;
  int _selected = 0;
  bool _fitDone = false;
  bool _starting = false;
  double _hudBottomPx = 0;
  LatLng? _lastGoalFitPos;
  DateTime? _lastGoalFitAt;
  double _panelHeightPx = 0;
  Map<String, DateTime> _visitedAt = {};
  String? _visitedForRunId;
  String? _hydratingRunId;
  ProviderSubscription<Position?>? _liveSub;
  bool _finishing = false;
  bool _finishHandled = false;
  Timer? _eventWatchdog;
  // [ALLC-QR-DIAG] One-shot state fingerprint so the console shows exactly what
  // drives the carousel QR affordances without spamming every map rebuild.
  String _lastQrDiag = '';

  // Latest data mirrored by [alleyCatBuild] for the host to render.
  List<AlleyCatCheckpoint> _checkpoints = const [];
  AlleyCatRun? _myRun;
  bool _myRunLoading = false;
  bool _live = false;
  String? _lastEventId;

  // ── Lifecycle hooks (called by the host) ─────────────────────────────────────

  void alleyCatInit() {
    _log.info('EventMapMode init (host map instance)');
    _liveSub = ref.listenManual<Position?>(
      livePositionProvider,
      (previous, next) => _onLiveFix(next),
    );
    _eventWatchdog = Timer.periodic(const Duration(seconds: 5), (_) {
      _checkEventEnded();
    });
  }

  void alleyCatDispose() {
    _liveSub?.close();
    _eventWatchdog?.cancel();
    _pageController.dispose();
  }

  // Mirrors the retired screen's build-time side effects. Safe to call with no
  // active mode (it is a no-op then).
  void alleyCatBuild(BuildContext context) {
    if (!alleyCatActive) return;
    final e = _alleyEvent!;

    // [ALLC-SHELL] A newly selected event starts with clean mode-local state so
    // a stale fit/selection/visited set from a previous event can't leak in.
    if (_lastEventId != e.id) {
      _lastEventId = e.id;
      _fitDone = false;
      _selected = 0;
      _expanded = false;
      _visitedAt = {};
      _visitedForRunId = null;
      _cameraMode = EventCameraMode.goal;
      _lastFollowPos = null;
      _lastGoalFitPos = null;
      _lastGoalFitAt = null;
      _log.info('event-mode enter: id=${e.id} name="${e.name}" '
          'qr=${e.qrEnabled} status=${e.status}');
    }

    final cpsAsync = ref.watch(alleycatCheckpointsProvider(e.id));
    final myRunAsync = ref.watch(alleycatMyRunProvider(e.id));
    _myRun = myRunAsync.whenOrNull(data: (r) => r);
    _myRunLoading = myRunAsync.isLoading;

    final serverNow = ref.watch(clockSyncProvider).serverNow();
    final activationMinutes =
        ref.watch(alleycatActivationMinutesProvider).value;
    _live = activationMinutes == null
        ? (e.status == 'live' && !serverNow.isAfter(e.endsAt))
        : e.isOpenAt(serverNow, activationMinutes: activationMinutes);

    ref.watch(alleycatRunProvider);

    ref.listen<AlleyCatRunState?>(alleycatRunProvider, (prev, next) {
      if (next == null || next.eventId != e.id || !next.qrEnabled) return;
      if (!next.finished || _finishHandled || _finishing) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_completeRide());
      });
    });

    _syncLivePosition(ref.watch(livePositionProvider));

    ref.listen<AsyncValue<AlleyCatRun?>>(alleycatMyRunProvider(e.id),
        (prev, next) {
      final run = next.whenOrNull(data: (r) => r);
      if (run != null && run.runId != _visitedForRunId) {
        _loadVisits(run.runId);
      }
    });

    final myRun = _myRun;
    if (myRun != null &&
        myRun.isActive &&
        ref.read(alleycatRunProvider) == null) {
      unawaited(_hydrateActiveRun(myRun));
    }

    _checkpoints =
        cpsAsync.whenOrNull(data: (c) => c) ?? const <AlleyCatCheckpoint>[];
    if (cpsAsync.isLoading == false && !_fitDone) {
      _fitToEvent(_checkpoints);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => _measureChrome());
  }

  bool get alleyCatActive => ref.read(eventModeProvider).active;

  // AlleyCat is the current concrete [Event]; other event types cast here.
  AlleyCatEvent? get _alleyEvent {
    final e = ref.read(eventModeProvider).event;
    return e is AlleyCatEvent ? e : null;
  }

  void alleyCatExit() {
    _log.info('event-mode exit: id=$_lastEventId (run keeps recording)');
    _lastEventId = null;
    _fitDone = false;
    ref.read(eventModeProvider.notifier).exit();
  }

  double get alleyCatPanelHeightPx => _panelHeightPx;

  int get alleyCatSelected => _selected;

  bool get alleyCatIntegrityBlocked => _integrityBlocked;

  List<AlleyCatCheckpoint> get alleyCatCheckpoints => _checkpoints;

  bool get alleyCatLive => _live;

  // ── Live fixes ───────────────────────────────────────────────────────────────

  void _onLiveFix(Position? fix) {
    if (!mounted || fix == null) return;
    if (!alleyCatActive) return;
    if (!_eventLive()) return;
    if (_integrityBlocked) return;
    final currentRoute = ModalRoute.of(context);
    if (currentRoute != null && !currentRoute.isCurrent) return;
    final run = _runForThisEvent();
    if (run == null || run.finished || run.abandoned || _finishing) return;
    final notifier = ref.read(alleycatRunProvider.notifier);
    final target = nearestTarget(run, fix.latitude, fix.longitude);
    if (target != null) {
      unawaited(notifier.arriveAt(
        target.id,
        fix.latitude,
        fix.longitude,
        accuracyM: fix.accuracy,
        mock: fix.isMocked,
      ));
    }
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
    _tryFinish(LatLng(fix.latitude, fix.longitude));
  }

  // ── Run lifecycle ───────────────────────────────────────────────────────────

  bool get _integrityBlocked =>
      AlleyCatIntegrityGate.blocks(ref.read(locationIntegrityProvider));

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

  void _tryFinish(LatLng pos) {
    if (_finishing || _finishHandled) return;
    if (_integrityBlocked) return;
    final run = _runForThisEvent();
    if (run == null || run.abandoned || !run.allVisited) return;
    if (run.qrEnabled) return;
    if (!isAtCheckpoint(run.finishCheckpoint, pos.latitude, pos.longitude)) {
      return;
    }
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

  void _checkEventEnded() {
    if (!mounted || _finishHandled) return;
    if (!alleyCatActive) return;
    final run = _runForThisEvent();
    if (run == null || run.finished || run.abandoned) return;
    if (!_eventLive()) {
      unawaited(_exitAfterEventEnd());
    }
  }

  bool _eventLive() {
    final e = _alleyEvent;
    if (e == null) return false;
    final now = ref.read(clockSyncProvider).serverNow();
    final activation = ref.read(alleycatActivationMinutesProvider).value;
    if (activation == null) {
      return e.status == 'live' && !now.isAfter(e.endsAt);
    }
    return e.isOpenAt(now, activationMinutes: activation);
  }

  Future<void> _exitAfterEventEnd() async {
    if (_finishHandled || _finishing) return;
    _finishHandled = true;
    setState(() => _finishing = true);

    final run = _runForThisEvent();
    // [ALLC-036] The event closed before every station was reached: mark the
    // run abandoned (visited stations are kept server-side) and drop the
    // recorded ride, instead of leaving the run 'active' forever.
    final incomplete = run != null && !run.allVisited;
    if (incomplete) {
      await ref.read(alleycatRunProvider.notifier).abandon();
    }

    await ref.read(trackingProvider.notifier).stopTracking();
    if (incomplete) {
      ref.read(trackingProvider.notifier).discardRide();
    }
    if (!mounted) return;

    if (incomplete) {
      _snack(AppLocalizations.of(context).alleycatAbandoned);
      _refreshAfterReturn();
      if (mounted) setState(() => _finishing = false);
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const RideSummaryScreen(),
      ),
    );
    _refreshAfterReturn();
    if (mounted) setState(() => _finishing = false);
  }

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

  Future<void> _hydrateActiveRun(AlleyCatRun myRun) async {
    final e = _alleyEvent;
    if (e == null) return;
    final existing = ref.read(alleycatRunProvider);
    if (existing != null && existing.runId == myRun.runId) return;
    if (_hydratingRunId == myRun.runId) return;
    _hydratingRunId = myRun.runId;
    try {
      unawaited(ref.read(clockSyncProvider.notifier).syncNow());
      final cps =
          await ref.read(alleycatCheckpointsProvider(e.id).future);
      if (!mounted) return;
      await _loadVisits(myRun.runId);
      if (!mounted) return;
      ref.read(alleycatRunProvider.notifier).init(
            runId: myRun.runId,
            eventId: e.id,
            eventName: e.name,
            checkpoints: cps,
            startedAtUtc: myRun.startedAt?.toUtc() ?? DateTime.now().toUtc(),
            visited: _visitedAt.keys.toSet(),
            visitTimes: _visitedAt,
            qrEnabled: e.qrEnabled,
          );
      await ref.read(alleycatRunProvider.notifier).refreshFromServer();
      if (!mounted) return;
      await _startTrackingRide();
    } catch (err, st) {
      _log.warn('hydrate active run failed run=${myRun.runId}', err, st);
    } finally {
      _hydratingRunId = null;
    }
  }

  // ── Live position ───────────────────────────────────────────────────────────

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
    if (moved) _maybeFollowRider();
  }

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
    } catch (err) {
      _log.warn('alleycat one-shot fix failed', err);
      return null;
    } finally {
      _locating = false;
    }
  }

  // ── Data ────────────────────────────────────────────────────────────────────

  Future<void> _loadVisits(String runId) async {
    final e = _alleyEvent;
    if (e == null) return;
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
        if (e.qrEnabled &&
            r[SupabaseSchema.colConfirmedByUserId] == null) {
          continue;
        }
        final id = r[SupabaseSchema.colCheckpointId];
        final raw = r[SupabaseSchema.colVerifiedAt];
        final at = DateTime.tryParse(raw is String ? raw : '');
        if (id is String && at != null) stamps[id] = at;
      }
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
    } catch (err, st) {
      _log.warn('load visits failed run=$runId', err, st);
    }
  }

  bool _isVisitedCp(String cpId) {
    final run = _runForThisEvent();
    if (run != null && run.visitedIds.contains(cpId)) return true;
    return _visitedAt.containsKey(cpId);
  }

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

  // [ALLC-QR-002] Participant QR state per station. Whether QR is in play comes
  // from the EVENT master switch (never from the in-memory run's captured copy,
  // which can lag/desync); the per-station status comes from the live run when
  // present, else from server-loaded confirmations. This keeps the affordances
  // correct even before the run is hydrated and while it re-syncs.
  bool get _participantQrEnabled => _alleyEvent?.qrEnabled ?? false;

  AlleyCatCheckpointUiStatus _uiStatusFor(String cpId) {
    final run = _runForThisEvent();
    if (run == null) {
      return _isVisitedCp(cpId)
          ? AlleyCatCheckpointUiStatus.confirmed
          : AlleyCatCheckpointUiStatus.notArrived;
    }
    return run.uiStatusFor(cpId);
  }

  bool _needsQrCheckIn(String cpId) {
    final run = _runForThisEvent();
    if (run == null || run.abandoned) return false;
    return _uiStatusFor(cpId) == AlleyCatCheckpointUiStatus.arrivedQrPending;
  }

  // [ALLC-QR-004] Client-side proximity gate. The code is location-gated on the
  // server; the client mirrors the same radius (+ the server's 30 m jitter
  // grace) so the live affordance disappears the moment the rider walks away
  // instead of relying on a failed round-trip.
  bool _withinRadius(AlleyCatCheckpoint cp) {
    final d = _distanceTo(cp);
    return d != null && d <= cp.radiusM + AppConstants.alleycatGpsGraceMeters;
  }

  bool get _isAbandonedRun {
    final run = _runForThisEvent();
    if (run != null && run.abandoned) return true;
    return _myRun?.isAbandoned ?? false;
  }

  // [ALLC-QR-002] The locked QR preview: a QR-enabled event, station not
  // confirmed and not currently live. On an abandoned run this is the ONLY
  // non-visited state — the start's register affordance and the check-in badge
  // are both suppressed, so a rider who abandoned cannot show a code.
  bool _qrLockedFor(String cpId, {required bool active}) {
    if (!_participantQrEnabled) return false;
    if (_isVisitedCp(cpId)) return false;
    if (!_isAbandonedRun) {
      final run = _runForThisEvent();
      if (run != null && run.finished) return false;
    }
    return !active;
  }

  // [ALLC-QR-REGISTER] Unregistered rider physically at the start of a QR rally:
  // the start card's locked preview becomes a live "Register and Check In"
  // affordance instead. Mirrors the CTA's "Registrarme (estoy en la salida)"
  // gate: QR event, open window, no run yet, and inside the start radius.
  AlleyCatCheckpoint? get _startCheckpoint {
    for (final cp in _checkpoints) {
      if (cp.isStart) return cp;
    }
    return null;
  }

  bool get _canRegisterHere {
    if (!_participantQrEnabled || !_live) return false;
    if (_runForThisEvent() != null || _myRun != null) return false;
    final start = _startCheckpoint;
    if (start == null) return false;
    return _withinRadius(start);
  }

  // One-tap register + check-in from the start card's live badge.
  Future<void> _registerAndCheckIn() async {
    final start = _startCheckpoint;
    if (start == null) return;
    await _handleJoin();
    if (!mounted) return;
    if (_runForThisEvent() == null) return; // cancelled or failed
    await _openCheckpointQr(start.id, start.name);
  }

  bool _shouldShowFinishQr() {
    final run = _runForThisEvent();
    if (run == null || !run.qrEnabled || run.finished || run.abandoned) {
      return false;
    }
    if (!run.allStationsConfirmed) return false;
    final pos = _userPos;
    if (pos == null) return false;
    return isAtCheckpoint(
        run.finishCheckpoint, pos.latitude, pos.longitude);
  }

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
    await _openCheckpointQr(
        run.finishCheckpoint.id, run.finishCheckpoint.name);
  }

  String _arrivalLabel(DateTime utc) {
    final local = utc.toLocal();
    final h = local.hour.toString().padLeft(2, '0');
    final m = local.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  AlleyCatRunState? _runForThisEvent() {
    final e = _alleyEvent;
    if (e == null) return null;
    final run = ref.read(alleycatRunProvider);
    if (run == null || run.eventId != e.id) return null;
    return run;
  }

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

  Duration? _segmentForCp(String cpId) {
    final t = _stampTimeOf(cpId);
    if (t == null) return null;
    final prev = _previousStampTime(t);
    if (prev == null) return null;
    return t.difference(prev);
  }

  String? _stampLabel(AlleyCatCheckpoint cp, AppLocalizations l10n) {
    if (cp.isStart) return l10n.alleycatPartida;
    final seg = _segmentForCp(cp.id);
    if (seg == null) return null;
    return '+${formatElapsed(seg)}';
  }

  // ── Camera ──────────────────────────────────────────────────────────────────

  double get _topInsetPx => _hudBottomPx + AppConstants.alleycatMapPaddingTop;

  double get _bottomInsetPx =>
      _panelHeightPx + AppConstants.alleycatMapPaddingBottom;

  // [ALLC-SHELL] Insets must never consume the whole viewport. A stale/oversized
  // measurement used to make (top + bottom) >= height, collapsing the usable
  // strip to the 1px guard and throwing the camera off by kilometres — and the
  // fit's size to 0 → -Infinity zoom (partial tile rendering).
  ({double top, double bottom}) _clampedInsets(Point<double>? size) {
    var top = _topInsetPx;
    var bottom = _bottomInsetPx;
    if (size != null) {
      final maxTotal = size.y - 1;
      if (maxTotal <= 0) {
        top = 0;
        bottom = 0;
      } else if (top + bottom > maxTotal) {
        final scale = maxTotal / (top + bottom);
        top *= scale;
        bottom *= scale;
      }
    }
    if (top < 0) top = 0;
    if (bottom < 0) bottom = 0;
    return (top: top, bottom: bottom);
  }

  EdgeInsets _framePaddingFor(MapCamera? cam) {
    final insets = _clampedInsets(cam?.nonRotatedSize);
    return EdgeInsets.fromLTRB(
      AppConstants.alleycatMapPaddingLeft,
      insets.top,
      AppConstants.alleycatMapPaddingRight,
      insets.bottom,
    );
  }

  void _measureChrome() {
    final box = alleyCatHudKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final hudBottom = box.localToGlobal(Offset.zero).dy + box.size.height;
    if ((hudBottom - _hudBottomPx).abs() > 0.5) {
      setState(() => _hudBottomPx = hudBottom);
    }
  }

  void _fitToEvent(List<AlleyCatCheckpoint> checkpoints) {
    if (_fitDone || checkpoints.isEmpty) return;
    final cpPoints = <LatLng>[
      for (final cp in checkpoints)
        if (cp.location != null) cp.location!,
    ];
    if (cpPoints.isEmpty) return;
    // [ALLC-SHELL] Frame the EVENT, not the rider. A stale/emulator fix far from
    // the event (or a bad coordinate) used to blow the bounds up to city/global
    // scale — the "zoomed way out" symptom. The rider is only included when they
    // are actually inside the event's box.
    final bounds = LatLngBounds.fromPoints(cpPoints);
    final points = [...cpPoints];
    final user = _userPos;
    if (user != null && bounds.contains(user)) points.add(user);
    _fitDone = true;
    _lastFollowPos = _userPos;
    _log.info('fitToEvent: checkpoints=${checkpoints.length} '
        'points=${points.length} userPos=$user userInEventBox='
        '${user != null && bounds.contains(user)} bounds='
        '(${bounds.south},${bounds.west})-(${bounds.north},${bounds.east})');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cam = _tryCamera();
      final padding = _framePaddingFor(cam);
      final fit = CameraFit.bounds(
        bounds: bounds,
        padding: padding,
        maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
      );
      final targetZoom = cam == null ? null : fit.fit(cam).zoom;
      _log.info('fitToEvent(apply): panelHeight=$_panelHeightPx '
          'hudBottom=$_hudBottomPx padding=$padding '
          'camSize=${cam?.nonRotatedSize} camZoom=${cam?.zoom} '
          'targetZoom=$targetZoom');
      if (_panelHeightPx <= 0) {
        _log.warn('fitToEvent(apply): panel height still 0 — fit zoom may be '
            'wrong; the camera will not be refit automatically');
      }
      if (cam == null) {
        alleyCatCameraAnim.animateFit(fit,
            duration: const Duration(milliseconds: 600));
        return;
      }
      // Never fit below a neighbourhood scale: a degenerate/bad bounds would
      // otherwise leave the map far more zoomed out than the home default.
      final rawZoom = fit.fit(cam).zoom;
      final zoom = rawZoom.clamp(_minFitZoom, AppConstants.topHalfHUDMapFitMaxZoom);
      if (zoom != rawZoom) {
        _log.warn('fitToEvent: clamped zoom ${rawZoom.toStringAsFixed(3)} -> '
            '${zoom.toStringAsFixed(3)} (floor $_minFitZoom)');
      }
      alleyCatCameraAnim.animateTo(
        fit.fit(cam).center,
        zoom,
        duration: const Duration(milliseconds: 600),
      );
    });
  }

  void _maybeFollowRider() {
    final mode = _cameraMode;
    if (mode == EventCameraMode.free) return;
    final pos = _userPos;
    if (pos == null) return;

    if (mode == EventCameraMode.rider) {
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
    if (_checkpoints.isEmpty) return null;
    return _checkpoints[_selected.clamp(0, _checkpoints.length - 1)].location;
  }

  double distFrom(LatLng a, LatLng b) => Geolocator.distanceBetween(
      a.latitude, a.longitude, b.latitude, b.longitude);

  void _centerRider(LatLng pos) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cam = _tryCamera();
      if (cam == null) return;
      // [ALLC-SHELL] Offset parking is a requisite ONLY while the carousel is
      // expanded: the rider is parked at the midpoint of the strip visible
      // above the panel. Collapsed, the rider is centred exactly.
      if (!_expanded) {
        alleyCatCameraAnim.animateTo(
          pos,
          cam.zoom,
          duration: const Duration(milliseconds: 300),
        );
        return;
      }
      final insets = _clampedInsets(cam.nonRotatedSize);
      final center = AlleyCatCameraMath.centerToPlaceTarget(
        target: pos,
        targetScreen: AlleyCatCameraMath.visibleCenter(
          Size(cam.nonRotatedSize.x, cam.nonRotatedSize.y),
          insets.top,
          insets.bottom,
        ),
        zoom: cam.zoom,
        size: cam.nonRotatedSize,
        project: (ll, z) => cam.project(ll, z),
        unproject: (p, z) => cam.unproject(p, z),
      );
      alleyCatCameraAnim.animateTo(
        center,
        cam.zoom,
        duration: const Duration(milliseconds: 300),
      );
    });
  }

  MapCamera? _tryCamera() {
    try {
      return alleyCatMapController.camera;
    } catch (_) {
      return null;
    }
  }

  void _framePoints(List<LatLng> points) {
    if (points.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _panelHeightPx <= 0) return;
      final cam = _tryCamera();
      alleyCatCameraAnim.animateFit(
        CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          padding: _framePaddingFor(cam),
          maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
        ),
        duration: const Duration(milliseconds: 450),
      );
    });
  }

  void _recenterSelected(AlleyCatCheckpoint cp) {
    final loc = cp.location;
    if (loc == null) return;
    setState(() => _cameraMode = EventCameraMode.goal);
    _lastGoalFitPos = _userPos;
    _lastGoalFitAt = DateTime.now();
    final points = <LatLng>[
      ?_userPos,
      loc,
    ];
    _framePoints(points);
  }

  // The host map's onMapEvent delegates here so a manual pan drops AlleyCat to
  // Free (programmatic moves keep the current mode).
  void alleyCatOnMapEvent(MapEvent event) {
    if (!alleyCatActive) return;
    if (event is MapEventMove &&
        event.source != MapEventSource.mapController &&
        _cameraMode != EventCameraMode.free) {
      setState(() => _cameraMode = EventCameraMode.free);
    }
  }

  // [ALLC-SHELL] The single shared location control's AlleyCat action:
  // "Current location" camera view (exact when collapsed; parked above the
  // carousel when expanded — see [_centerRider]).
  void alleyCatCenterOnUser() {
    final pos = _userPos;
    if (pos == null) return;
    setState(() => _cameraMode = EventCameraMode.rider);
    _lastFollowPos = pos;
    _centerRider(pos);
  }

  /// Whether the AlleyCat "Current location" view is following the rider. Used
  /// by the host to show its one location button only when not following.
  bool get alleyCatFollowing => _cameraMode == EventCameraMode.rider;

  // ── Station selection (carousel swipe/tap or map marker) ─────────────────────

  void alleyCatSelectStation(int index,
      {bool expand = false, bool syncCarousel = true}) {
    if (index < 0 || index >= _checkpoints.length) return;
    setState(() {
      _selected = index;
      if (expand) _expanded = true;
    });
    _recenterSelected(_checkpoints[index]);
    if (syncCarousel) _syncCarouselTo(index);
  }

  // Keeps the PageView in lockstep with `_selected` on programmatic selection
  // (card tap, map marker). A user swipe already owns the PageView position, so
  // `onPageChanged` updates selection with `syncCarousel: false` and never
  // fights the in-flight gesture. If the carousel is not mounted yet (marker
  // tap while collapsed), the sync is deferred to the next frame.
  void _syncCarouselTo(int index) {
    void sync() {
      if (!mounted || !_pageController.hasClients) return;
      if ((_pageController.page ?? 0).round() == index) return;
      _pageController.animateToPage(
        index,
        duration: AppDurations.normal,
        curve: Curves.easeOutCubic,
      );
    }

    if (_pageController.hasClients) {
      sync();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => sync());
    }
  }

  void alleyCatToggleExpanded([bool? value]) {
    final next = value ?? !_expanded;
    if (_expanded == next) return;
    _log.info('carousel $next (panelHeight=$_panelHeightPx)');
    setState(() => _expanded = next);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_cameraMode == EventCameraMode.free) return;
      if (next) {
        if (_checkpoints.isEmpty) return;
        _recenterSelected(_checkpoints[_selected.clamp(0, _checkpoints.length - 1)]);
        _syncCarouselTo(_selected);
        return;
      }
      final pos = _userPos;
      if (pos == null) return;
      if (_cameraMode == EventCameraMode.rider) {
        _centerRider(pos);
      } else {
        _fitRiderAndSelected(pos, force: true);
      }
    });
  }

  // ── Actions ─────────────────────────────────────────────────────────────────

  Future<void> _handleJoin() async {
    final e = _alleyEvent;
    if (e == null) return;
    final l10n = AppLocalizations.of(context);
    if (_starting) return;
    if (_integrityBlocked) {
      _snack(l10n.alleycatMockBlocked);
      return;
    }
    _log.info('register tap: event=${e.id} userPos=$_userPos acc=$_userAccuracyM');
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
        _snack(l10n.alleycatLocationUnavailable);
        return;
      }

      final cps = await ref.read(alleycatCheckpointsProvider(e.id).future);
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
          'p_event_id': e.id,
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
            eventId: e.id,
            eventName: e.name,
            checkpoints: cps,
            startedAtUtc: startedAt.toUtc(),
            qrEnabled: e.qrEnabled,
          );
      _log.info('run started: $runId');

      if (e.qrEnabled) {
        unawaited(ref.read(alleycatRunProvider.notifier).arriveAt(
              startCp.id,
              fix.latitude,
              fix.longitude,
              accuracyM: fix.accuracy,
              mock: fix.isMocked,
            ));
      }

      await _startTrackingRide();
      if (!mounted) return;
      ref.invalidate(alleycatMyRunProvider(e.id));
      _snack(l10n.alleycatRunStarted);
    } catch (err, st) {
      _log.error('start run failed', err, st);
      if (mounted) _snack(l10n.alleycatStartFailed(err.toAppError().message));
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  void _refreshAfterReturn() {
    final e = _alleyEvent;
    if (e == null) return;
    ref.invalidate(alleycatMyRunProvider(e.id));
    ref.invalidate(alleycatEventsProvider);
    final runId = _visitedForRunId;
    if (runId != null) {
      _loadVisits(runId);
    }
  }

  void _snack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ── Map layers (inserted into the host FlutterMap) ──────────────────────────

  List<Widget> alleyCatMapLayers() {
    if (!alleyCatActive) return const [];
    final colors = context.hakuyColors;
    final checkpoints = _checkpoints;
    final selectedCp = checkpoints.isEmpty
        ? null
        : checkpoints[_selected.clamp(0, checkpoints.length - 1)];

    return [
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
                  child: EventCheckpointMarker(
                    letter: eventStationBadge(checkpoints, i),
                    isStart: cp.isStart,
                    isFinish: cp.isFinish,
                    isVisited: _isVisitedCp(cp.id),
                    isSelected: i == _selected,
                    onTap: () => alleyCatSelectStation(i, expand: true),
                  ),
                ),
          ],
        ),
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
    ];
  }

  double get _riderMarkerSize {
    if (_userAccuracyM <= 0) return 64;
    return (_userAccuracyM * 2).clamp(64.0, 160.0);
  }

  // ── Panel (the NavBar replacement) ──────────────────────────────────────────

  double _expandedPanelHeight(double h, double textScale) {
    final minH = 260.0 * textScale;
    final upper = max(h * 0.8, minH);
    return (h * 0.5).clamp(minH, upper);
  }

  Widget alleyCatPanel(double maxHeight, {Duration motion = AppDurations.normal}) {
    if (!alleyCatActive) return const SizedBox.shrink();
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    // [ALLC-SHELL] Reserve the true safe-area inset, never the
    // Scaffold-adjusted `padding` — the host's NavBar raises the body's
    // padding.bottom to its own height while it animates away, which must not
    // leak into the carousel's height.
    final viewPadding = MediaQuery.viewPaddingOf(context);
    final bottomInset = viewPadding.bottom;
    final collapsedH = AppSpacing.scale(context, 64.0) + bottomInset;
    final height = _expanded
        ? _expandedPanelHeight(
            maxHeight, MediaQuery.textScalerOf(context).scale(1))
        : collapsedH;
    _panelHeightPx = height;

    // [ALLC-SHELL] Collapsed↔expanded eases the strip's height. The host's
    // bottom controls and banner read [alleyCatPanelHeightPx] and animate over
    // the same duration, so they stay locked to the panel edge.
    final anim = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : motion;

    return AnimatedSize(
      duration: anim,
      curve: Curves.easeOutCubic,
      alignment: Alignment.bottomCenter,
      child: Container(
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
        child: Padding(
          padding: EdgeInsets.only(
            left: viewPadding.left,
            right: viewPadding.right,
            bottom: bottomInset,
          ),
          child: _expanded
              ? _buildExpandedPanel(l10n, colors)
              : _buildCollapsedBar(l10n, colors),
        ),
      ),
    );
  }

  Widget _buildCollapsedBar(AppLocalizations l10n, HakuyColorScheme colors) {
    final e = _alleyEvent!;
    final checkpoints = _checkpoints;
    final myRun = _myRun;
    final selectedCp = checkpoints.isEmpty
        ? null
        : checkpoints[_selected.clamp(0, checkpoints.length - 1)];
    final finishQr = _shouldShowFinishQr();
    final showQr = !finishQr &&
        selectedCp != null &&
        _needsQrCheckIn(selectedCp.id) &&
        _withinRadius(selectedCp);
    final runState = _runForThisEvent();
    final abandoned =
        (runState?.abandoned ?? false) || (myRun?.isAbandoned ?? false);
    final runActive =
        (runState != null && !runState.finished && !runState.abandoned) ||
            (myRun?.isActive ?? false);
    return _EventCollapsedBar(
      l10n: l10n,
      colors: colors,
      checkpointCount: checkpoints.length,
      myRun: myRun,
      loading: _myRunLoading,
      live: _live,
      event: e,
      finishQr: finishQr,
      showQr: showQr,
      abandoned: abandoned,
      runActive: runActive,
      onAbandon: _confirmAbandon,
      onExpand: () => alleyCatToggleExpanded(true),
      onJoin: _handleJoin,
      onFinishQr: _openFinishQr,
      onCheckpointQr: selectedCp == null
          ? null
          : () => _openCheckpointQr(selectedCp.id, selectedCp.name),
    );
  }

  Widget _buildExpandedPanel(AppLocalizations l10n, HakuyColorScheme colors) {
    final checkpoints = _checkpoints;
    final myRun = _myRun;
    final finishQr = _shouldShowFinishQr();
    final runState = _runForThisEvent();

    // [ALLC-QR-DIAG] Fingerprint of what actually drives the card QR overlays.
    // Logged only when it changes, so it is cheap and shows in the console.
    final qrDiag = 'eventQr=$_participantQrEnabled '
        'run=${runState != null} '
        'runQr=${runState?.qrEnabled} '
        'visited=${runState?.visitedIds.length} '
        'arrived=${runState?.arrivedIds.length} '
        'abandoned=${runState?.abandoned} finished=${runState?.finished} '
        'myRun=${myRun?.status}';
    if (qrDiag != _lastQrDiag) {
      _lastQrDiag = qrDiag;
      _log.info('carousel qr diag: $qrDiag');
    }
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
          onTap: () => alleyCatToggleExpanded(false),
          child: Semantics(
            button: true,
            label: l10n.close,
            child: Padding(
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
              onPageChanged: (i) =>
                  alleyCatSelectStation(i, syncCarousel: false),
              itemBuilder: (context, i) {
                final cp = checkpoints[i];
                final arrivalAt = _arrivalTimeOf(cp.id);
                final registerHere = cp.isStart && _canRegisterHere;
                final needsQr =
                    _needsQrCheckIn(cp.id) && _withinRadius(cp);
                final activeQr = registerHere || needsQr;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => alleyCatSelectStation(i),
                  child: _StationCard(
                    checkpoint: cp,
                    letter: eventStationBadge(checkpoints, i),
                    distanceM: _distanceTo(cp),
                    insideRadius: _insideRadius(cp),
                    isVisited: _isVisitedCp(cp.id),
                    needsQr: needsQr,
                    qrRegister: registerHere,
                    qrLocked: _qrLockedFor(cp.id, active: activeQr),
                    arrivalLabel:
                        arrivalAt == null ? null : _arrivalLabel(arrivalAt),
                    stampLabel: _stampLabel(cp, l10n),
                    onQrTap: registerHere
                        ? () => _registerAndCheckIn()
                        : () => _openCheckpointQr(cp.id, cp.name),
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
                loading: _myRunLoading,
                live: _live,
                event: _alleyEvent!,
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

  final _pageController = PageController(viewportFraction: 0.86);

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

  // ── HUD widgets (used by the host map) ──────────────────────────────────────

  // [ALLC-035] Status shown in the control pill (replaces the layers button) in
  // AlleyCat mode: runner's elapsed time / pulsing live dot / finished state.
  Widget alleyCatStatusWidget() {
    final e = _alleyEvent;
    if (e == null) return const SizedBox.shrink();
    return _HeaderStatusChip(event: e, live: _live);
  }

  Widget alleyCatIntegrityBanner() {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final integrity = ref.watch(locationIntegrityProvider);
    if (!AlleyCatIntegrityGate.blocks(integrity)) {
      return const SizedBox.shrink();
    }
    return _IntegrityBlockedBanner(
        colors: colors, l10n: l10n, reasons: integrity.reasons);
  }

  bool get alleyCatStarting => _starting;

  // ── Data for the host ───────────────────────────────────────────────────────

  Future<void> openAlleyCatQrForSelected() async {
    final checkpoints = _checkpoints;
    if (checkpoints.isEmpty) return;
    final cp = checkpoints[_selected.clamp(0, checkpoints.length - 1)];
    await _openCheckpointQr(cp.id, cp.name);
  }
}

// ── Collapsed bottom bar (minimized carousel) ────────────────────────────────

class _EventCollapsedBar extends StatelessWidget {
  final AppLocalizations l10n;
  final HakuyColorScheme colors;
  final int checkpointCount;
  final AlleyCatRun? myRun;
  final bool loading;
  final bool live;
  final AlleyCatEvent event;
  final bool finishQr;
  final bool showQr;
  final bool abandoned;
  final bool runActive;
  final VoidCallback onAbandon;
  final VoidCallback onExpand;
  final Future<void> Function() onJoin;
  final VoidCallback onFinishQr;
  final VoidCallback? onCheckpointQr;

  const _EventCollapsedBar({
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
                label: l10n.alleycatQrCheckIn,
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

class _PrimaryCta extends StatelessWidget {
  final AlleyCatRun? myRun;
  final bool loading;
  final bool live;
  final AlleyCatEvent event;
  final Future<void> Function() onJoin;
  final AppLocalizations l10n;
  final HakuyColorScheme colors;
  final bool compact;
  final bool liveRunActive;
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
    final run = myRun;

    if (loading) return const SizedBox.shrink();

    if (abandoned) {
      return _statusLabel(
          l10n.alleycatAbandoned.toUpperCase(), HakuyColors.error);
    }

    if (liveRunActive || (run != null && run.isActive)) {
      return _textAction(
          l10n.alleycatAbandonButton, HakuyColors.error, onAbandon);
    }

    if (run != null) {
      return _statusLabel(
          l10n.alleycatCompleted.toUpperCase(), colors.accentForeground);
    }

    if (live) {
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
    final twoLine = primary != null && secondary != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
        alignment: Alignment.center,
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

class _StationCard extends StatelessWidget {
  final AlleyCatCheckpoint checkpoint;
  final String letter;
  final double? distanceM;
  final bool insideRadius;
  final bool isVisited;
  final bool needsQr;
  final bool qrRegister;
  final bool qrLocked;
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
    this.qrRegister = false,
    this.qrLocked = false,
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
    // [ALLC-006] The seed may carry a URL from any Supabase host (local, old
    // env, prod). Rewrite the origin to the active backend so the photo loads
    // in this environment instead of silently 404ing.
    final imageUrl = (cp.imageUrl?.isNotEmpty ?? false)
        ? SupabaseConfig.publicImageUrl(cp.imageUrl)
        : null;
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
                    if (imageUrl != null)
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        fadeInDuration: const Duration(milliseconds: 200),
                        placeholder: (_, _) => const SizedBox.shrink(),
                        errorWidget: (_, _, _) => const SizedBox.shrink(),
                      ),
                    if (visited && imageUrl != null)
                      Container(color: muted.withValues(alpha: 0.45)),
                    // [ALLC-QR-002] Locked preview: a slight tint so the photo
                    // never implies the station is open/reachable yet.
                    if (qrLocked && !visited && imageUrl != null)
                      Container(color: Colors.black.withValues(alpha: 0.22)),
                    if (!visited && qrRegister)
                      Center(
                        child: _QrCheckInBadge(
                          colors: colors,
                          label: l10n.alleycatQrRegisterCheckIn,
                          onTap: onQrTap,
                        ),
                      )
                    else if (!visited && needsQr)
                      Center(
                        child: _QrCheckInBadge(
                          colors: colors,
                          label: l10n.alleycatQrCheckIn,
                          onTap: onQrTap,
                        ),
                      )
                    else if (!visited && qrLocked)
                      Center(
                        child: _LockedQrBadge(colors: colors),
                      ),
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
                              if (cp.isStart && cp.isFinish)
                                Text(l10n.alleycatInicioMeta,
                                    style: AppTypography.labelSmall(muted))
                              else if (cp.isStart)
                                Text(l10n.alleycatInicio,
                                    style: AppTypography.labelSmall(muted))
                              else if (cp.isFinish)
                                Text(l10n.alleycatMeta,
                                    style: AppTypography.labelSmall(muted)),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          if (needsQr && !visited)
                            _ArrivalRow(arrivalLabel: arrivalLabel)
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
                    if (cp.isStart || cp.isFinish || letter.isNotEmpty)
                      Text(
                        (cp.isStart || cp.isFinish) ? '⚑' : letter,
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

class _ArrivalRow extends StatelessWidget {
  final String? arrivalLabel;

  const _ArrivalRow({required this.arrivalLabel});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = arrivalLabel == null
        ? l10n.alleycatQrPending
        : l10n.alleycatQrArrivalWithTime(arrivalLabel!);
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

// [ALLC-QR-002] Locked QR preview for a station the rider has not reached yet.
// Mirrors the live check-in badge's footprint but is static (no ticker), muted,
// and non-interactive, with a lock over a faint QR.
class _LockedQrBadge extends StatelessWidget {
  final HakuyColorScheme colors;
  const _LockedQrBadge({required this.colors});

  @override
  Widget build(BuildContext context) {
    final muted = colors.textMuted;
    return IgnorePointer(
      child: Semantics(
        enabled: false,
        label: AppLocalizations.of(context).alleycatQrCheckIn,
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.surface.withValues(alpha: 0.85),
            border: Border.all(color: muted.withValues(alpha: 0.45), width: 2),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.qr_code_2, size: 38, color: muted.withValues(alpha: 0.35)),
              Icon(Icons.lock, size: 26, color: muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _QrCheckInBadge extends StatefulWidget {
  final HakuyColorScheme colors;
  final VoidCallback onTap;
  final String label;
  final bool compact;

  const _QrCheckInBadge({
    required this.colors,
    required this.onTap,
    required this.label,
    this.compact = false,
  });

  @override
  State<_QrCheckInBadge> createState() => _QrCheckInBadgeState();
}

class _QrCheckInBadgeState extends State<_QrCheckInBadge>
    with SingleTickerProviderStateMixin {
  // [ALLC-QR-PULSE] Deliberately gentle (850 ms half-period = 1.7 s cycle).
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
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
    final fill = widget.colors.primary;
    final onFill = alleycatOnColor(fill);
    if (widget.compact) {
      return Semantics(
        button: true,
        label: widget.label,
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
      label: widget.label,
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
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 220),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm, vertical: 2),
                  decoration: BoxDecoration(
                    color: widget.colors.surface.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Text(
                    widget.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTypography.labelMedium(fill)
                        .copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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

// ── Small chrome ─────────────────────────────────────────────────────────────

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

class _HeaderStatusChip extends ConsumerStatefulWidget {
  final AlleyCatEvent event;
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
    Future.microtask(() => ref.read(clockSyncProvider.notifier).syncNow());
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

    final runState = ref.watch(alleycatRunProvider);
    final sameEventRun =
        runState != null && runState.eventId == e.id ? runState : null;
    final myRun =
        ref.watch(alleycatMyRunProvider(e.id)).whenOrNull(data: (r) => r);

    if (!widget.live) {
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
      final clock = ref.watch(clockSyncProvider);
      var elapsed = clock.serverNow().difference(startedUtc);
      if (elapsed.isNegative) elapsed = Duration.zero;
      return _StatusPill(
        label: formatElapsed(elapsed),
        color: colors.accentForeground,
        colors: colors,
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
          style: AppTypography.labelLarge(color).copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }
}
