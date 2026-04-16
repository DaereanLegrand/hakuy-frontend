import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../tracking/models/track_point.dart';

/// Renders the "Tron Trail" — a Thanos pixel-dissolve effect.
///
/// Each track point is drawn as a square pixel whose:
///   • size    → lerps MAX→MIN as it gets further behind the user
///   • opacity → curves from 1.0 → 0.0 (quadratic fade)
///   • jitter  → adds random pixel scatter at the dissolving end
///   • color   → lerps between [trailColorLow] and [trailColorHigh] by intensity
///
/// Pixels near the user are large and vivid; distant ones fragment into dust.
class ThanosaTrailPainter extends CustomPainter {
  final List<TrackPoint> points;
  final LatLng? userPosition;
  final Color trailColorLow;
  final Color trailColorHigh;
  final bool isBeastMode;

  /// Projects a [LatLng] to canvas pixel coordinates.
  final LatLng Function(Offset) pixelToLatLng;
  final Offset Function(LatLng) latLngToPixel;

  ThanosaTrailPainter({
    required this.points,
    required this.userPosition,
    required this.trailColorLow,
    required this.trailColorHigh,
    required this.isBeastMode,
    required this.pixelToLatLng,
    required this.latLngToPixel,
  });

  static final _rng = math.Random();
  static const _distance = Distance();

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty || userPosition == null) return;

    final userPt = userPosition!;

    for (int i = 0; i < points.length; i++) {
      final pt = points[i];
      final ptLatLng = LatLng(pt.latitude, pt.longitude);

      // Tail duration (length) is defined by the speed at that point
      // Slow = short tail (~100m). Fast = long sweeping tail (up to 800m).
      final dynamicBufferMeters = (pt.speedKmh * 15.0).clamp(100.0, 800.0);

      // Distance behind user
      final distBehind = _distance.as(LengthUnit.Meter, ptLatLng, userPt)
          .clamp(0.0, dynamicBufferMeters);

      final ageRatio = distBehind / dynamicBufferMeters; // 0→1
      if (ageRatio >= 1.0) continue; // outside dynamic speed buffer, skip

      // Pixel size: large near user, tiny at tail
      final pixelSize = lerpDouble(
        AppConstants.trailPixelSizeMax,
        AppConstants.trailPixelSizeMin,
        ageRatio,
      )!;

      // Opacity: quadratic curve → fast dropoff at tail
      final opacity = (1.0 - ageRatio * ageRatio).clamp(0.0, 1.0);

      // Color: lerp by intensity
      final trailColor = Color.lerp(trailColorLow, trailColorHigh, pt.intensity)!
          .withValues(alpha: opacity);

      // Jitter: pixels scatter randomly as they dissolve
      final jitterAmount = ageRatio * pixelSize * 2.5;
      final jitter = Offset(
        (_rng.nextDouble() - 0.5) * jitterAmount,
        (_rng.nextDouble() - 0.5) * jitterAmount,
      );

      // Project to canvas
      final canvasOffset = latLngToPixel(ptLatLng) + jitter;

      // Skip if offscreen
      if (canvasOffset.dx < -pixelSize || canvasOffset.dx > size.width + pixelSize ||
          canvasOffset.dy < -pixelSize || canvasOffset.dy > size.height + pixelSize) {
        continue;
      }

      final paint = Paint()
        ..color = trailColor
        ..style = PaintingStyle.fill;

      // Beast mode: add glow effect
      if (isBeastMode) {
        final glowPaint = Paint()
          ..color = trailColor.withValues(alpha: opacity * 0.3)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
        canvas.drawRect(
          Rect.fromCenter(
            center: canvasOffset,
            width: pixelSize * 2.2,
            height: pixelSize * 2.2,
          ),
          glowPaint,
        );
      }

      // Draw the pixel (slightly rounded square for a softer look)
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: canvasOffset,
            width: pixelSize,
            height: pixelSize,
          ),
          Radius.circular(pixelSize * 0.15),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ThanosaTrailPainter oldDelegate) =>
      oldDelegate.points.length != points.length ||
      oldDelegate.userPosition != userPosition ||
      oldDelegate.isBeastMode != isBeastMode;
}
