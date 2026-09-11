import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/design_tokens/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';

/// QR geometry on the black sheet (px): the code sits directly on the page and
/// is framed by a thin ring of exactly [kAlleyCatQrRingWidth]. The single
/// source of truth for the participant QR square — the live rotating code and
/// the countdown ring both render through [AlleyCatQrView], so they can never
/// drift. Ported from Vive's `kAttendanceQrSide`/`kAttendanceQrRingWidth`.
const double kAlleyCatQrSide = 250;
const double kAlleyCatQrRingWidth = 3;

/// Black gap between the modules and the framing ring, so the symbol is not
/// flush against the ring (QR quiet-zone requirement).
const double kAlleyCatQrQuietZone = AppSpacing.xl;

/// The plain white-module QR on the black page: transparent background, sharp
/// square modules, no tile, with a black quiet zone inside the framing ring.
/// Sized to [kAlleyCatQrSide] minus the ring band.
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
      child: QrImageView(
        data: code,
        version: QrVersions.auto,
        // Stronger error correction than the L default for glare/jitter.
        errorCorrectionLevel: QrErrorCorrectLevel.M,
        padding: const EdgeInsets.all(kAlleyCatQrQuietZone),
        backgroundColor: Colors.transparent,
        semanticsLabel: semanticsLabel ?? 'QR',
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: HakuyColors.darkPrimary,
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: HakuyColors.darkPrimary,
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
/// Ported from Vive's `_CountdownQr`.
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
            ),
          ),
        ],
      ),
    );
  }
}

/// Frames the QR with a ring of exactly [kAlleyCatQrRingWidth]: a grey track
/// drawn along the full path with the white countdown fill on top — empty
/// (all track) at a fresh code → full (all fill) when it rotates. The fill
/// sweeps COUNTER-clockwise from the top-left corner: left edge → bottom edge →
/// right edge → top edge. [elapsed] drives the repaint so only this canvas
/// redraws every frame. Sharp corners, no tile.
///
/// Ported from Vive's `_BorderProgressPainter`.
class _AlleyCatBorderProgressPainter extends CustomPainter {
  _AlleyCatBorderProgressPainter({
    required this.elapsed,
    required this.phaseMs,
    required this.windowSeconds,
  }) : super(repaint: elapsed);

  /// Shared frame clock, anchored when the session was applied.
  final ValueListenable<Duration> elapsed;
  final int phaseMs;
  final int windowSeconds;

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

    // Grey track under the whole ring — always visible on the black page.
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = kAlleyCatQrRingWidth
      ..strokeCap = StrokeCap.butt
      ..color = HakuyColors.darkSecondary;
    canvas.drawPath(path, track);

    if (p <= 0) return;
    // White countdown fill over the track.
    final fill = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = kAlleyCatQrRingWidth
      ..strokeCap = StrokeCap.butt
      ..color = HakuyColors.darkPrimary;
    final drawn = metric.extractPath(0, metric.length * p);
    canvas.drawPath(drawn, fill);
  }

  /// The ring hugs the outer edge of the [kAlleyCatQrSide] stage: its stroke
  /// covers the outer [kAlleyCatQrRingWidth] band, outside the QR's black quiet
  /// zone ([kAlleyCatQrQuietZone]).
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
      oldDelegate.windowSeconds != windowSeconds;
}
