import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'package:hakuy/core/constants/app_constants.dart';
import 'package:hakuy/core/utils/app_logger.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/shared/models/alleycat_checkpoint.dart';
import 'package:hakuy/shared/models/alleycat_event.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/tracking/engine/tracking_engine.dart';
import '../../../features/tracking/screens/ride_summary_screen.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';

// [ALLC-021] AlleyCatRunScreen — live run. GPS stamping is driven server-side;
// this screen re-scans the (engine-provided) position against checkpoint radii
// and calls the authoritative RPCs. The route is captured by TrackingNotifier
// and saved with the user's chosen privacy after finishing.
//
// [ALLC-026] Once registered a player can ONLY leave by finishing the rally
// (server-verified) or when the event window closes — there is no abandon.
// System back / close while the event is live is blocked with an explanation;
// when the event ends the ride is saved normally and the run is over.
class AlleyCatRunScreen extends ConsumerStatefulWidget {
  final AlleyCatEvent event;
  const AlleyCatRunScreen({super.key, required this.event});

  @override
  ConsumerState<AlleyCatRunScreen> createState() => _AlleyCatRunScreenState();
}

class _AlleyCatRunScreenState extends ConsumerState<AlleyCatRunScreen> {
  final _log = AppLogger('AlleyCatRunScreen');
  Timer? _ticker;
  Timer? _scanTimer;
  LatLng? _pos;
  bool _finishing = false;
  bool _finishHandled = false;
  bool _gettingFix = false;
  String? _message;

  // [ALLC-026] Set when the event window closes while the run is active.
  bool _eventOver = false;
  bool _exitHandled = false;

  @override
  void initState() {
    super.initState();
    _startRide();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
      _checkEventEnded();
    });
    _scanTimer = Timer.periodic(
      Duration(seconds: AppConstants.alleycatScanIntervalSeconds),
      (_) => _scan(),
    );
    // First scan shortly after the ride starts producing points.
    Future.delayed(const Duration(seconds: 3), _scan);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _scanTimer?.cancel();
    super.dispose();
  }

  Future<void> _startRide() async {
    final tracking = ref.read(trackingProvider).asData?.value;
    if (tracking == null || tracking.status == TrackingStatus.idle) {
      await ref.read(trackingProvider.notifier).startTracking();
    }
  }

  // [ALLC-022] Current position: prefer the last engine point (cheap), fall
  // back to a one-shot GPS fix when the user is stationary.
  Future<LatLng?> _currentPosition() async {
    final points = ref.read(trackingProvider).asData?.value.points ?? const [];
    if (points.isNotEmpty) {
      final last = points.last;
      _pos = LatLng(last.latitude, last.longitude);
      return _pos;
    }
    if (_gettingFix) return _pos;
    _gettingFix = true;
    try {
      final p = await Geolocator.getCurrentPosition(
        locationSettings: mapLocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
          timeLimit: const Duration(seconds: 10),
        ),
      );
      _pos = LatLng(p.latitude, p.longitude);
    } catch (e) {
      _log.warn('currentPosition one-shot failed', e);
    } finally {
      _gettingFix = false;
    }
    return _pos;
  }

  Future<void> _scan() async {
    if (!mounted) return;
    final run = ref.read(alleycatRunProvider);
    if (run == null || run.finished || run.abandoned || _finishing) return;

    // [ALLC-026] Once the event window is closed there is nothing left to
    // stamp — stop scanning; the exit path is shown instead.
    if (!widget.event.isLive) {
      _checkEventEnded();
      return;
    }

    final pos = await _currentPosition();
    if (pos == null) return;

    final notifier = ref.read(alleycatRunProvider.notifier);
    final target = nearestTarget(run, pos.latitude, pos.longitude);
    if (target != null) {
      final outcome =
          await notifier.checkIn(target.id, pos.latitude, pos.longitude);
      if (!mounted) return;
      _applyStampMessage(outcome, target);
      // A stamp may complete the set — attempt the finish if back at start.
      final updated = ref.read(alleycatRunProvider);
      if (updated != null &&
          updated.allVisited &&
          isAtStart(updated, pos.latitude, pos.longitude)) {
        await _attemptFinish(pos);
      }
      return;
    }

    final current = ref.read(alleycatRunProvider);
    if (current != null &&
        current.allVisited &&
        isAtStart(current, pos.latitude, pos.longitude)) {
      await _attemptFinish(pos);
    }
  }

  void _applyStampMessage(AlleyCatStampOutcome outcome, AlleyCatCheckpoint cp) {
    final l10n = AppLocalizations.of(context);
    switch (outcome) {
      case AlleyCatStampOutcome.verified:
        setState(() => _message = l10n.alleycatStampDone(cp.name));
      case AlleyCatStampOutcome.tooSoon:
        setState(() => _message = l10n.alleycatStampTooSoon);
      case AlleyCatStampOutcome.tooFast:
        setState(() => _message = l10n.alleycatStampTooFast);
      case AlleyCatStampOutcome.outsideRadius:
        setState(() => _message = l10n.alleycatStampOutside);
      case AlleyCatStampOutcome.accuracyLow:
        setState(() => _message = l10n.alleycatStampAccuracy);
      case AlleyCatStampOutcome.alreadyVisited:
        setState(() => _message = l10n.alleycatStampOutside);
      default:
        setState(() => _message = l10n.alleycatStampError);
    }
  }

  Future<void> _attemptFinish(LatLng pos) async {
    if (_finishing) return;
    _finishing = true;
    setState(() {});
    final ok = await ref
        .read(alleycatRunProvider.notifier)
        .finish(pos.latitude, pos.longitude);
    if (!mounted) return;
    if (ok) {
      _scanTimer?.cancel();
      final l10n = AppLocalizations.of(context);
      setState(() => _message = l10n.alleycatResultTitle);
      await _completeRide();
    } else {
      setState(() => _finishing = false);
      final current = ref.read(alleycatRunProvider);
      final reason = current?.statusText;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _message = reason == 'not_at_start'
            ? l10n.alleycatBackToStart
            : l10n.alleycatRemainingStations;
      });
    }
  }

  // [ALLC-023] Stop the device ride, then hand off to the privacy/publish
  // summary. After it closes, pop back to the event screen.
  Future<void> _completeRide() async {
    if (_finishHandled) return;
    _finishHandled = true;

    final l10n = AppLocalizations.of(context);
    final run = ref.read(alleycatRunProvider);
    if (run == null) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    final runId = run.runId;

    await ref.read(trackingProvider.notifier).stopTracking();
    if (!mounted) return;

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
    ref.invalidate(alleycatEventsProvider);
    Navigator.of(context).pop();
  }

  // [ALLC-026] Fired by system back / the close button. An active run can only
  // be left by finishing; if the event window has already closed we route to
  // the save-and-exit flow instead.
  Future<void> _requestExit() async {
    final run = ref.read(alleycatRunProvider);
    if (run == null) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    if (run.finished || run.abandoned) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    if (!widget.event.isLive) {
      await _exitAfterEventEnd();
      return;
    }
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.alleycatCannotLeave)),
    );
  }

  // [ALLC-026] The event window closed mid-run. There is no finish to stamp
  // (the server rejects check-ins on a closed event), so stop the device ride
  // and hand it to the normal save/publish summary — no ranking, no linking.
  Future<void> _exitAfterEventEnd() async {
    if (_exitHandled) return;
    _exitHandled = true;
    _scanTimer?.cancel();
    _ticker?.cancel();
    if (!_eventOver && mounted) setState(() => _eventOver = true);

    await ref.read(trackingProvider.notifier).stopTracking();
    if (!mounted) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const RideSummaryScreen(),
      ),
    );
    ref.invalidate(alleycatEventsProvider);
    if (mounted) Navigator.of(context).pop();
  }

  void _checkEventEnded() {
    final run = ref.read(alleycatRunProvider);
    if (run == null || _eventOver || _finishHandled) return;
    if (run.finished || run.abandoned) return;
    if (!widget.event.isLive) {
      _scanTimer?.cancel();
      if (mounted) setState(() => _eventOver = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final run = ref.watch(alleycatRunProvider);

    // Keep _pos fresh from the engine (drives distances + inside-radius rows).
    final points = ref.watch(trackingProvider).asData?.value.points ?? const [];
    if (points.isNotEmpty) {
      _pos = LatLng(points.last.latitude, points.last.longitude);
    }

    if (run == null) {
      return Scaffold(
        backgroundColor: colors.background,
        body: Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.goBack),
          ),
        ),
      );
    }

    // Server-anchored elapsed time. Client/device clocks can be slightly ahead
    // of the server (emulators are notorious for this), so never show a
    // negative countdown right after starting — clamp to zero.
    var elapsed = DateTime.now().toUtc().difference(run.startedAtUtc);
    if (elapsed.isNegative) elapsed = Duration.zero;
    final visited = run.visitedIds;

    final canLeave = run.finished || run.abandoned;

    return PopScope(
      canPop: canLeave,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _requestExit();
      },
      child: Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.close, color: colors.textMuted),
                      onPressed: () => _requestExit(),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(run.eventName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.labelMedium(colors.primary)),
                          Text(
                              '${l10n.alleycatStationsShort} ${run.visitedCount}/${run.totalCount}',
                              style: AppTypography.bodySmall(colors.textMuted)),
                        ],
                      ),
                    ),
                    Text(
                      formatElapsed(elapsed),
                      style: AppTypography.headlineLarge(colors.accent),
                    ),
                  ],
                ),
              ),
              if (_message != null)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Text(_message!,
                      style: AppTypography.labelSmall(colors.accent)),
                ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.sm),
                  itemCount: run.checkpoints.length,
                  itemBuilder: (context, i) {
                    final cp = run.checkpoints[i];
                    final isVisited = visited.contains(cp.id);
                    final isStart = cp.isStart;
                    return _CheckpointRow(
                      checkpoint: cp,
                      index: i,
                      isVisited: isVisited,
                      isStart: isStart,
                      distanceM: _distanceTo(cp),
                      insideRadius: _insideRadius(cp),
                    );
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
                  child: _eventOver
                      ? _EventOverCard(
                          onSaveAndExit: _finishing ? null : _exitAfterEventEnd,
                          colors: colors,
                        )
                      : (!run.finished && !run.abandoned)
                          ? Text(l10n.alleycatBackToStartHint,
                              textAlign: TextAlign.center,
                              style: AppTypography.bodySmall(colors.textMuted))
                          : const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double? _distanceTo(AlleyCatCheckpoint cp) {
    final pos = _pos;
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

// [ALLC-026] Shown when the event window closes mid-run: the run can't be
// stamped as finished, so the rider keeps the recorded route via the normal
// save/publish flow.
class _EventOverCard extends StatelessWidget {
  final VoidCallback? onSaveAndExit;
  final HakuyColorScheme colors;

  const _EventOverCard({required this.onSaveAndExit, required this.colors});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.alleycatEventEnded,
            textAlign: TextAlign.center,
            style: AppTypography.bodySmall(colors.textMuted)),
        const SizedBox(height: AppSpacing.sm),
        GestureDetector(
          onTap: onSaveAndExit,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: colors.accent,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Center(
              child: Text(l10n.alleycatSaveAndExit,
                  style: AppTypography.labelMedium(HakuyColors.darkPrimary)),
            ),
          ),
        ),
      ],
    );
  }
}

class _CheckpointRow extends StatelessWidget {
  final AlleyCatCheckpoint checkpoint;
  final int index;
  final bool isVisited;
  final bool isStart;
  final double? distanceM;
  final bool insideRadius;

  const _CheckpointRow({
    required this.checkpoint,
    required this.index,
    required this.isVisited,
    required this.isStart,
    required this.distanceM,
    required this.insideRadius,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final visitedColor = colors.accent;
    final muted = colors.textMuted;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: PremiumCard(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        borderRadius: AppRadius.lg,
        opacity: 0.06,
        child: Row(
          children: [
            Icon(
              isVisited
                  ? Icons.check_circle
                  : isStart
                      ? Icons.flag_circle_outlined
                      : Icons.radio_button_unchecked,
              color: isVisited ? visitedColor : muted,
              size: 22,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(checkpoint.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyMedium(colors.primary)),
                  if (isStart)
                    Text(l10n.alleycatInicioMeta,
                        style: AppTypography.labelSmall(muted)),
                ],
              ),
            ),
            if (isVisited)
              Text('✓', style: AppTypography.labelMedium(visitedColor))
            else if (distanceM != null)
              Text(
                _fmtDistance(distanceM!),
                style: AppTypography.labelSmall(
                    insideRadius ? visitedColor : muted),
              ),
          ],
        ),
      ),
    );
  }
}

String _fmtDistance(double meters) {
  if (meters < 1000) return '${meters.round()} m';
  return '${(meters / 1000).toStringAsFixed(2)} km';
}
