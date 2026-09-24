import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show Ticker;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_tokens/app_icons.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../widgets/alleycat_celebration.dart';
import 'alleycat_code_providers.dart';
import 'alleycat_qr_code.dart';
import 'widgets/alleycat_qr_view.dart';

final _log = AppLogger('AlleyCatQrSheet');

/// Opens the participant rotating-QR sheet for one (run, checkpoint).
///
/// The [ref] is the caller's widget ref; it is used to invalidate a cached code
/// session so every open re-anchors on the server's current window (the sheet
/// itself owns its own refresh/poll loop once mounted).
///
/// Wired into the map's AlleyCat event mode, which calls this helper from the
/// arrival/QR affordance and again for the finish scan.
Future<void> showAlleyCatQrSheet(
  BuildContext context,
  WidgetRef ref, {
  required String runId,
  required String checkpointId,
  required String checkpointName,
}) {
  ref.invalidate(
    alleycatCheckpointCodeProvider(
      AlleyCatCheckpointKey(runId, checkpointId),
    ),
  );
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black87,
    builder: (_) => AlleyCatQrSheet(
      runId: runId,
      checkpointId: checkpointId,
      checkpointName: checkpointName,
    ),
  );
}

/// Participant-side rotating QR sheet (ported from the reference app's
/// `AttendanceCodeScreen`):
///
/// * **ok** — the 24-hex code derived LOCALLY from the session secret, shown as
///   a theme-aware QR on the sheet surface, framed by the countdown ring.
///   Rotation is anchored to the server's clock via a monotonic frame clock +
///   server phase (see [_applySession]) so device skew or a mid-session NTP
///   correction cannot move the code off the server's lattice.
/// * **notArrived** — "You must arrive first".
/// * **alreadyConfirmed** — terminal check-mark state; pops shortly after.
/// * **eventClosed / qrDisabled** — non-fatal message states.
///
/// While open it polls the code RPC every ~3s AND on app resume so a staff scan
/// flips it to the terminal state live (realtime is optional; polling is the
/// required path).
class AlleyCatQrSheet extends ConsumerStatefulWidget {
  const AlleyCatQrSheet({
    super.key,
    required this.runId,
    required this.checkpointId,
    required this.checkpointName,
  });

  final String runId;
  final String checkpointId;
  final String checkpointName;

  @override
  ConsumerState<AlleyCatQrSheet> createState() => _AlleyCatQrSheetState();
}

class _AlleyCatQrSheetState extends ConsumerState<AlleyCatQrSheet>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  Timer? _pollTimer;

  /// Frame-clock anchored at the last [_applySession]. After the initial
  /// server-anchored phase, all rotation and border timing comes from this —
  /// never from the device wall clock, and deterministic under `tester.pump`.
  late final Ticker _clock;
  final ValueNotifier<Duration> _elapsed = ValueNotifier(Duration.zero);

  /// Server phase into the current window at anchor time
  /// (`serverNowMs - counter * windowMs`), 0..windowMs exclusive.
  int _phaseMs = 0;

  AlleyCatCodeSession? _session;
  String _code = '';
  int _counter = -1;
  bool _advancing = false;
  int _advanceSeq = 0;

  /// Newest counter requested while a derive was in flight.
  int? _pendingCounter;

  /// Terminal (already-confirmed) latch + one-shot pop scheduler.
  bool _terminal = false;
  bool _popScheduled = false;
  Timer? _popTimer;

  AlleyCatCheckpointKey get _key =>
      AlleyCatCheckpointKey(widget.runId, widget.checkpointId);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _clock = createTicker(_onFrame);
    _pollTimer =
        Timer.periodic(const Duration(seconds: 3), (_) => _poll());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _clock.dispose();
    _elapsed.dispose();
    _pollTimer?.cancel();
    _popTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _poll();
    }
  }

  /// Per-frame heartbeat: publish the frame-clock elapsed time (consumed by the
  /// countdown ring) and recompute the counter, swapping the code if it moved.
  /// Recomputing (rather than tracking a boundary) means any late/missed frame
  /// self-corrects instantly.
  void _onFrame(Duration elapsed) {
    if (!mounted) return;
    _elapsed.value = elapsed;
    final session = _session;
    if (session == null) return;
    final counter = _currentCounter(session);
    if (counter != _counter) _advanceTo(counter);
  }

  int _currentCounter(AlleyCatCodeSession session) {
    final windowMs = session.windowSeconds * 1000;
    return session.counter + _phaseElapsedMs ~/ windowMs;
  }

  int get _phaseElapsedMs => _phaseMs + _elapsed.value.inMilliseconds;

  /// Derives the code for [counter] from the session secret and swaps the QR.
  /// A sequence token guards against a stale derive landing after a re-anchor;
  /// a newer counter requested mid-derive is queued, never dropped.
  Future<void> _advanceTo(int counter) async {
    if (_advancing) {
      _pendingCounter = counter;
      return;
    }
    final session = _session;
    if (session == null) return;
    _advancing = true;
    _pendingCounter = null;
    final seq = ++_advanceSeq;
    try {
      var target = counter;
      while (mounted && seq == _advanceSeq) {
        final nextCode = await session.codeFor(target);
        if (!mounted || seq != _advanceSeq) return;
        setState(() {
          _code = nextCode;
          _counter = target;
        });
        final pending = _pendingCounter;
        _pendingCounter = null;
        if (pending == null || pending == target) break;
        target = pending;
      }
    } catch (e, st) {
      _log.error('code derive failed', e, st);
    } finally {
      _advancing = false;
    }
  }

  /// Session change seam: re-anchor whenever the server-issued session moves.
  void _onFetchChange(
    AsyncValue<AlleyCatCodeFetch>? previous,
    AsyncValue<AlleyCatCodeFetch> next,
  ) {
    final fetch = next.value;
    if (fetch == null || !mounted) return;
    if (fetch.status == AlleyCatCodeFetchStatus.alreadyConfirmed) {
      _enterTerminal();
      return;
    }
    final session = fetch.session;
    if (session == null) return;
    if (session.windowEnd == _session?.windowEnd &&
        session.windowSeconds == _session?.windowSeconds &&
        session.serverNowMs == _session?.serverNowMs) {
      return;
    }
    setState(() => _applySession(session, fetch.serverOffsetMs));
  }

  /// Anchors the display on [session]: records the server phase into the window
  /// and restarts the monotonic [Stopwatch] at this instant. [offsetMs] is
  /// carried from the fetch contract; rotation and border use the monotonic
  /// phase, never the device clock. Bumps the sequence so any in-flight derive
  /// from a previous session is discarded.
  void _applySession(AlleyCatCodeSession session, int offsetMs) {
    _session = session;
    _code = session.code;
    _counter = session.counter;
    final windowMs = session.windowSeconds * 1000;
    _phaseMs = session.serverNowMs - session.counter * windowMs;
    _pendingCounter = null;
    // Re-anchor the frame clock so the ring and the rotation share one
    // monotonic zero point (and restart deterministically per session).
    _clock.stop();
    _elapsed.value = Duration.zero;
    _clock.start();
    _advanceSeq++;
  }

  /// Confirmation poll: re-invoke the RPC without tearing the QR down. A
  /// transient failure is swallowed by the notifier (last good state kept).
  Future<void> _poll() async {
    if (!mounted || _terminal) return;
    await ref.read(alleycatCheckpointCodeProvider(_key).notifier).poll();
  }

  void _enterTerminal() {
    if (_terminal) return;
    setState(() => _terminal = true);
    _clock.stop();
    _pollTimer?.cancel();
    if (_popScheduled) return;
    _popScheduled = true;
    // A beat so the check mark is actually seen before the sheet closes.
    _popTimer = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) Navigator.of(context).maybePop();
    });
  }

  void _retry() {
    ref.invalidate(alleycatCheckpointCodeProvider(_key));
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(alleycatCheckpointCodeProvider(_key), _onFetchChange);
    final async = ref.watch(alleycatCheckpointCodeProvider(_key));
    final colors = context.hakuyColors;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.bottomSheet),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _grabber(),
              const SizedBox(height: AppSpacing.lg),
              async.when(
                loading: () => _SheetState(
                  child: SizedBox(
                    height: 260,
                    child: Center(
                      child: CircularProgressIndicator(color: colors.primary),
                    ),
                  ),
                ),
                error: (e, _) => _message(
                  icon: Icons.error_outline,
                  title: e.toAppError().message,
                  action: _retry,
                  isError: true,
                ),
                data: _buildFetch,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFetch(AlleyCatCodeFetch fetch) {
    final l10n = AppLocalizations.of(context);
    switch (fetch.status) {
      case AlleyCatCodeFetchStatus.ok:
        if (_code.isEmpty) {
          _applySession(fetch.session!, fetch.serverOffsetMs);
        }
        return _buildQr();
      case AlleyCatCodeFetchStatus.notArrived:
        return _message(
          icon: Icons.location_searching,
          title: l10n.alleycatQrMustArrive,
          caption: l10n.alleycatQrApproach(widget.checkpointName),
        );
      case AlleyCatCodeFetchStatus.alreadyConfirmed:
        if (!_terminal) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _enterTerminal();
          });
        }
        return _terminalView();
      case AlleyCatCodeFetchStatus.eventClosed:
        return _message(
          icon: Icons.event_busy,
          title: l10n.alleycatScanEventClosed,
          caption: l10n.alleycatQrEventClosedCaption,
        );
      case AlleyCatCodeFetchStatus.qrDisabled:
        return _message(
          icon: Icons.qr_code_2,
          title: l10n.alleycatQrDisabledTitle,
          caption: l10n.alleycatQrDisabledCaption,
        );
      case AlleyCatCodeFetchStatus.finished:
        // [ALLC-FINISH] The rider completed the rally. Celebrate instead of
        // showing "event closed", then close the sheet.
        if (!_terminal) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _enterFinished();
          });
        }
        return _terminalView();
      case AlleyCatCodeFetchStatus.abandoned:
        // [ALLC-QR-004] Abandoned: no code is ever issued. Terminal.
        return _message(
          icon: Icons.block,
          title: l10n.alleycatQrAbandonedTitle,
          caption: l10n.alleycatQrAbandonedCaption,
        );
      case AlleyCatCodeFetchStatus.outsideRadius:
        // [ALLC-QR-004] Location-gated: self-heals on the next poll once the
        // rider is back inside the checkpoint radius.
        return _message(
          icon: Icons.location_searching,
          title: l10n.alleycatQrOutsideRadiusTitle,
          caption: l10n.alleycatQrOutsideRadiusCaption,
        );
      case AlleyCatCodeFetchStatus.accuracyLow:
        return _message(
          icon: Icons.gps_off,
          title: l10n.alleycatQrAccuracyLowTitle,
          caption: l10n.alleycatQrAccuracyLowCaption,
        );
    }
  }

  // [ALLC-FINISH] Finished: stop the code loop, show the confetti celebration,
  // then pop the sheet. The event map takes over once this returns.
  void _enterFinished() {
    if (_terminal) return;
    setState(() => _terminal = true);
    _clock.stop();
    _pollTimer?.cancel();
    unawaited(_celebrateThenClose());
  }

  Future<void> _celebrateThenClose() async {
    await showAlleyCatFinishCelebration(context);
    if (mounted) Navigator.of(context).maybePop();
  }

  Widget _buildQr() {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    final windowSeconds = _session?.windowSeconds ?? 10;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.checkpointName,
          textAlign: TextAlign.center,
          style: AppTypography.headlineMedium(colors.primary),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.alleycatQrShowStaff,
          textAlign: TextAlign.center,
          style: AppTypography.bodySmall(colors.textMuted),
        ),
        const SizedBox(height: AppSpacing.lg),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: AlleyCatCountdownQr(
            code: _code,
            phaseMs: _phaseMs,
            windowSeconds: windowSeconds,
            elapsed: _elapsed,
            semanticsLabel: '${widget.checkpointName}. '
                '${l10n.alleycatQrShowStaff}',
          ),
        ),
      ],
    );
  }

  Widget _terminalView() {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    return _SheetState(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle,
            size: AppIconSizes.xxl,
            color: colors.success,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.alleycatCheckInConfirmed,
            textAlign: TextAlign.center,
            style: AppTypography.headlineMedium(colors.primary),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            widget.checkpointName,
            textAlign: TextAlign.center,
            style: AppTypography.bodySmall(colors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _message({
    required IconData icon,
    required String title,
    String? caption,
    VoidCallback? action,
    bool isError = false,
  }) {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    // The sheet follows the ambient theme, so the message chrome uses the
    // theme's primary for neutral states and the theme's error for failures.
    final iconColor = isError ? colors.error : colors.primary;
    return _SheetState(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppIconSizes.xl, color: iconColor),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.headlineMedium(iconColor),
          ),
          if (caption != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              caption,
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(colors.textMuted),
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: AppSpacing.lg),
            OutlinedButton(
              onPressed: action,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                side: BorderSide(color: colors.border),
              ),
              child: Text(l10n.retry),
            ),
          ],
        ],
      ),
    );
  }

  Widget _grabber() {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: context.hakuyColors.textMuted,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}

/// Constrains non-QR sheet states to a comfortable reading width.
class _SheetState extends StatelessWidget {
  const _SheetState({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: child,
      ),
    );
  }
}
