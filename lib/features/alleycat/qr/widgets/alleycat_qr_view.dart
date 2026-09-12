import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/app_colors.dart';

/// QR geometry (px): the symbol is a plain, sharp square framed by a thin ring
/// of exactly [kAlleyCatQrRingWidth]. The single source of truth for the
/// participant QR square — the live rotating code and the countdown ring both
/// render through [AlleyCatQrView], so they can never drift. Ported from the
/// reference app's `kAttendanceQrSide`/`kAttendanceQrRingWidth`.
const double kAlleyCatQrSide = 290;
const double kAlleyCatQrRingWidth = 3;

/// The QR symbol is ALWAYS dark-on-light: near-black modules and eyes
/// ([HakuyColors.lightPrimary]) on an explicit near-white background
/// ([HakuyColors.lightSurface]), independent of the ambient theme. The
/// background is a SHARP square with NO padding and NO rounding (reference-app
/// parity): the modules run flush to the framing ring, and the ring — not a
/// tile — is the only chrome. In dark theme the theme's `primary` token is pure
/// white; a theme-aware module color would paint white modules on the dark
/// sheet (inverted, unscannable), so the symbol keeps the fixed dark-on-light
/// pair.
class AlleyCatQrView extends StatelessWidget {
  const AlleyCatQrView({super.key, required this.code, this.semanticsLabel});

  /// The 24-hex rotating code rendered as the QR payload.
  final String code;

  /// Screen-reader description; defaults to a neutral label.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: kAlleyCatQrSide - 2 * kAlleyCatQrRingWidth,
      child: ColoredBox(
        color: HakuyColors.lightSurface,
        child: QrImageView(
          data: code,
          version: QrVersions.auto,
          padding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          semanticsLabel: semanticsLabel ?? 'QR',
          eyeStyle: const QrEyeStyle(
            eyeShape: QrEyeShape.square,
            color: HakuyColors.lightPrimary,
          ),
          dataModuleStyle: const QrDataModuleStyle(
            dataModuleShape: QrDataModuleShape.square,
            color: HakuyColors.lightPrimary,
          ),
        ),
      ),
    );
  }
}

/// The QR code plus its framing ring. The ring derives its fill from the
/// shared frame clock [elapsed] plus the anchored [phaseMs], so it is SILKY
/// (not one 1-s jump per second), eases in-and-out (slow right after a new code
/// appears and as the fill completes, fastest mid-window) and — unlike a
/// wall-clock `Stopwatch` — is a pure function of frame time, deterministic
/// under `tester.pump`. The sheet drives [elapsed] from the SAME ticker that
/// rotates the code, so the border and the QR can never disagree.
///
/// Ported from the reference app's `_CountdownQr`: the ring consumes the track
/// over the window exactly as the reference app's does.
class AlleyCatCountdownQr extends StatelessWidget {
  const AlleyCatCountdownQr({
    super.key,
    required this.code,
    required this.phaseMs,
    required this.windowSeconds,
    required this.elapsed,
    this.semanticsLabel,
  });

  final String code;

  /// Server phase into the window at anchor time (0..windowMs exclusive).
  final int phaseMs;
  final int windowSeconds;

  /// Frame-clock elapsed since the session was anchored; updated once per
  /// frame by the owning sheet and shared with the rotation.
  final ValueListenable<Duration> elapsed;

  /// Screen-reader description forwarded to the QR.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: kAlleyCatQrSide,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: AlleyCatQrView(
              code: code,
              semanticsLabel: semanticsLabel,
            ),
          ),
          CustomPaint(
            painter: _AlleyCatBorderProgressPainter(
              elapsed: elapsed,
              phaseMs: phaseMs,
              windowSeconds: windowSeconds,
              // Reference-app parity: the track is the module color (a crisp
              // frame at a fresh code) and the fill is the background color, so
              // the frame is fully erased into the background by rotation.
              trackColor: HakuyColors.lightPrimary,
              fillColor: HakuyColors.lightSurface,
            ),
          ),
        ],
      ),
    );
  }
}

/// Frames the QR with a ring of exactly [kAlleyCatQrRingWidth]: a track in the
/// module color drawn along the full path with a background-colored countdown
/// fill on top — all track at a fresh code → all fill (erased into the
/// background) when it rotates. The fill sweeps COUNTER-clockwise from the
/// top-left corner: left edge → bottom edge → right edge → top edge. [elapsed]
/// drives the repaint so only this canvas redraws every frame. Sharp corners,
/// no tile.
///
/// Ported from the reference app's `_BorderProgressPainter`: track = module
/// color, fill = background color (reference-app parity).
class _AlleyCatBorderProgressPainter extends CustomPainter {
  _AlleyCatBorderProgressPainter({
    required this.elapsed,
    required this.phaseMs,
    required this.windowSeconds,
    required this.trackColor,
    required this.fillColor,
  }) : super(repaint: elapsed);

  /// Shared frame clock, anchored when the session was applied.
  final ValueListenable<Duration> elapsed;
  final int phaseMs;
  final int windowSeconds;

  /// Ring colors: the module-colored full-window track and the background-
  /// colored fill that consumes it.
  final Color trackColor;
  final Color fillColor;

  /// Live fill fraction (0 = all track, 1 = about to rotate), a pure function
  /// of the frame clock so it stays in lockstep with the code rotation.
  double get progress {
    final windowMs = windowSeconds * 1000;
    if (windowMs <= 0) return 0;
    final elapsedInWindow = phaseMs + elapsed.value.inMilliseconds;
    final fraction = (elapsedInWindow % windowMs) / windowMs;
    // Eased fill (easeInOut on the elapsed fraction): the border starts empty
    // at a fresh code and slows near both the start and the completion.
    return Curves.easeInOutCubic.transform(fraction.clamp(0.0, 1.0));
  }

  /// The ring's perimeter, traced from the TOP-LEFT corner down the left edge,
  /// across the bottom, up the right edge and back along the top (CCW).
  Path _ringPath(Rect rect) {
    return Path()
      ..moveTo(rect.left, rect.top)
      ..lineTo(rect.left, rect.bottom)
      ..lineTo(rect.right, rect.bottom)
      ..lineTo(rect.right, rect.top)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final p = progress;
    final path = _ringPath(_ringRect(size));
    final metric = path.computeMetrics().first;

    // Module-colored track under the whole ring.
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = kAlleyCatQrRingWidth
      ..strokeCap = StrokeCap.butt
      ..color = trackColor;
    canvas.drawPath(path, track);

    if (p <= 0) return;
    // Background-colored countdown fill consuming (erasing) the track.
    final fill = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = kAlleyCatQrRingWidth
      ..strokeCap = StrokeCap.butt
      ..color = fillColor;
    final drawn = metric.extractPath(0, metric.length * p);
    canvas.drawPath(drawn, fill);
  }

  /// The ring hugs the QR square: its stroke covers the outer
  /// [kAlleyCatQrRingWidth] band, sitting flush against the module square
  /// (no gap, no tile).
  Rect _ringRect(Size size) {
    final inset = kAlleyCatQrRingWidth / 2;
    return Rect.fromLTRB(
      inset,
      inset,
      size.width - inset,
      size.height - inset,
    );
  }

  @override
  bool shouldRepaint(_AlleyCatBorderProgressPainter oldDelegate) =>
      oldDelegate.elapsed != elapsed ||
      oldDelegate.phaseMs != phaseMs ||
      oldDelegate.windowSeconds != windowSeconds ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.fillColor != fillColor;
}
