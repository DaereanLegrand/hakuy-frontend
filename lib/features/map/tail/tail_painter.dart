import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../../../shared/models/track_point.dart';
import 'trail_style.dart';

/// Renders the rider's cosmetic tail in one of the three [TrailStyle]s.
///
/// The geometry lives in [TailMath] (pure, unit-tested); this class only turns
/// particles into pixels. It replaces the retired Thanos pixel-dissolve painter
/// — the old look read as random noise rather than a tail.
class TailPainter extends CustomPainter {
  TailPainter({
    required this.points,
    required this.userPosition,
    required this.style,
    required this.timeSeconds,
    required this.pixelToLatLng,
    required this.latLngToPixel,
    this.seed = 0,
  });

  final List<TrackPoint> points;
  final LatLng? userPosition;
  final TrailStyle style;

  /// Animation clock in seconds (only [TrailStyle.pulse] reads it).
  final double timeSeconds;

  /// Projects a canvas offset back to [LatLng] (kept for parity with the map
  /// layer; the painter currently works source→pixel only).
  final LatLng Function(Offset) pixelToLatLng;
  final Offset Function(LatLng) latLngToPixel;

  /// Stable seed so the fire style's ember scatter is deterministic per frame.
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty || userPosition == null) return;
    final rider = userPosition!;
    // One RNG per paint pass, seeded from `seed` so embers do not shimmer
    // differently on unrelated rebuilds while still scattering spatially.
    final rng = math.Random(seed);

    for (final pt in points) {
      final ptLatLng = LatLng(pt.latitude, pt.longitude);
      final behind = TailMath.distanceBehind(ptLatLng, rider);
      if (behind >= TailMath.bufferMeters(pt.speedKmh)) continue;

      final age = TailMath.ageRatio(
        distanceBehindMeters: behind,
        speedKmh: pt.speedKmh,
      );
      if (age >= 1.0) continue;

      final particle = TailMath.sample(
        style: style,
        ageRatio: age,
        intensity: pt.intensity,
        timeSeconds: timeSeconds,
      );

      final jitter = particle.jitter == 0
          ? Offset.zero
          : Offset(
              (rng.nextDouble() - 0.5) * particle.jitter,
              (rng.nextDouble() - 0.5) * particle.jitter,
            );
      final center = latLngToPixel(ptLatLng) + jitter;
      if (center.dx < -particle.size * particle.glowScale ||
          center.dx > size.width + particle.size * particle.glowScale ||
          center.dy < -particle.size * particle.glowScale ||
          center.dy > size.height + particle.size * particle.glowScale) {
        continue;
      }

      final color = particle.color.withValues(alpha: particle.opacity);

      // Glow pass (the styles define their own scale; 1.0 = none).
      if (particle.glowScale > 1.0) {
        final glow = Paint()
          ..color = color.withValues(alpha: (particle.opacity * 0.35).clamp(0.0, 1.0))
          ..style = PaintingStyle.fill
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, particle.size * 0.6);
        canvas.drawCircle(
          center,
          particle.size * particle.glowScale * 0.5,
          glow,
        );
      }

      // Core. Fire and pulse are soft discs; saber is a crisp capsule so it
      // reads as a blade rather than a dotted line.
      final core = Paint()
        ..color = color
        ..style = PaintingStyle.fill;
      if (style == TrailStyle.saber) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: center,
              width: particle.size,
              height: particle.size,
            ),
            Radius.circular(particle.size * 0.5),
          ),
          core,
        );
      } else {
        canvas.drawCircle(center, particle.size * 0.5, core);
      }
    }
  }

  @override
  bool shouldRepaint(TailPainter oldDelegate) {
    if (oldDelegate.style != style ||
        oldDelegate.points.length != points.length ||
        oldDelegate.userPosition != userPosition ||
        oldDelegate.seed != seed) {
      return true;
    }
    // Only the animated style needs a repaint per clock tick.
    return TailMath.isAnimated(style) &&
        oldDelegate.timeSeconds != timeSeconds;
  }
}
