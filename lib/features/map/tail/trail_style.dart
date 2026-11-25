import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

/// The cosmetic trail ("tail") styles a rider can wear behind the live position.
///
/// The previous Thanos pixel-dissolve renderer is retired: it read as scattered
/// noise rather than a tail. Three deliberate styles replace it, each a pure
/// geometry function so it is unit-testable without a Canvas:
///
///   * [fire]  — an ember comet: a hot head that cools from white-yellow
///               through orange to red and dissolves into rising embers.
///   * [saber] — a Tron/light-saber line: constant-width, hard-edged, static
///               glow that fades only at the very tip.
///   * [pulse] — a solid blade of one colour whose brightness breathes
///               sinusoidally (static hue, pulsating intensity).
///
/// All three share the same speed-driven tail length so switching style never
/// changes how much of the track is drawn.
enum TrailStyle {
  fire('fire'),
  saber('saber'),
  pulse('pulse');

  const TrailStyle(this.storageKey);

  /// Stable identifier for persistence; never derive from [name].
  final String storageKey;

  static TrailStyle fromStorageKey(String? raw) {
    for (final s in TrailStyle.values) {
      if (s.storageKey == raw) return s;
    }
    return TrailStyle.fire;
  }
}

/// One rendered tail sample: everything a painter needs for a single point.
@immutable
class TailParticle {
  const TailParticle({
    required this.size,
    required this.opacity,
    required this.jitter,
    required this.glowScale,
    required this.color,
  });

  /// Square/disc diameter in logical pixels.
  final double size;

  /// Final alpha multiplier, already clamped to [0, 1].
  final double opacity;

  /// Maximum random offset in logical pixels (0 = perfectly smooth).
  final double jitter;

  /// Glow disc radius relative to [size] (1 = no separate glow).
  final double glowScale;

  /// Resolved colour (alpha not yet applied; multiply by [opacity]).
  final Color color;

  @override
  bool operator ==(Object other) =>
      other is TailParticle &&
      other.size == size &&
      other.opacity == opacity &&
      other.jitter == jitter &&
      other.glowScale == glowScale &&
      other.color == color;

  @override
  int get hashCode => Object.hash(size, opacity, jitter, glowScale, color);

  @override
  String toString() =>
      'TailParticle(size: $size, opacity: $opacity, jitter: $jitter, '
      'glowScale: $glowScale, color: $color)';
}

/// Pure geometry for every tail style. No Canvas, no time source, no globals —
/// the same inputs always produce the same [TailParticle], which is what the
/// unit tests assert.
abstract final class TailMath {
  /// Slowest tail length (meters) — matches the old dissolve buffer floor.
  static const double minBufferMeters = 100.0;

  /// Fastest tail length (meters) — a full comet at speed.
  static const double maxBufferMeters = 800.0;

  /// How aggressively the tail grows with speed (m per km/h).
  static const double metersPerKmh = 15.0;

  /// Tail length in meters for a given instant speed.
  static double bufferMeters(double speedKmh) =>
      (speedKmh * metersPerKmh).clamp(minBufferMeters, maxBufferMeters);

  /// Position along the tail: 0 at the rider, 1 at the dissolving tip.
  /// Clamped so a slow/stationary rider never yields NaN or negatives.
  static double ageRatio({
    required double distanceBehindMeters,
    required double speedKmh,
  }) {
    final buffer = bufferMeters(speedKmh);
    if (buffer <= 0) return 1;
    return (distanceBehindMeters / buffer).clamp(0.0, 1.0);
  }

  // ── fire ───────────────────────────────────────────────────────────────────
  static const double _fireHeadSize = 16.0;
  static const double _fireTipSize = 1.5;

  /// Ember comet: large near the rider, shrinking to a spark, with jitter that
  /// only appears in the cooling half so the head stays crisp.
  static TailParticle fire({
    required double ageRatio,
    required double intensity,
  }) {
    final age = ageRatio.clamp(0.0, 1.0);
    final heat = intensity.clamp(0.0, 1.0);
    final size = _lerp(_fireHeadSize, _fireTipSize, math.pow(age, 0.6).toDouble());
    final opacity = math.pow(1.0 - age, 0.7).toDouble();
    final jitter = age < 0.5 ? 0.0 : (age - 0.5) * 2 * size * 1.8;
    return TailParticle(
      size: size,
      opacity: opacity,
      jitter: jitter,
      glowScale: 2.6,
      color: fireColor(heat: heat, age: age),
    );
  }

  /// White-yellow head → orange → deep red → dark ember, scaled by [heat]
  /// (track intensity) so a hard effort burns hotter.
  static Color fireColor({required double heat, required double age}) {
    const head = Color(0xFFFFF3B0);
    const mid = Color(0xFFFF8A00);
    const hot = Color(0xFFFF2A00);
    const ember = Color(0xFF5A0A00);
    final a = age.clamp(0.0, 1.0);
    final h = heat.clamp(0.0, 1.0);
    if (a < 0.25) {
      return Color.lerp(head, mid, a / 0.25 * (0.4 + 0.6 * h))!;
    }
    if (a < 0.7) {
      return Color.lerp(mid, hot, (a - 0.25) / 0.45)!;
    }
    return Color.lerp(hot, ember, (a - 0.7) / 0.3)!;
  }

  // ── saber ──────────────────────────────────────────────────────────────────
  static const double _saberWidth = 6.0;
  static const double _saberTipWidth = 2.0;

  /// Tron line: near-constant width, full brightness almost to the tip, then a
  /// short cut. No jitter, no shrink — the glow does the work.
  static TailParticle saber({
    required double ageRatio,
    required double intensity,
  }) {
    final age = ageRatio.clamp(0.0, 1.0);
    final heat = intensity.clamp(0.0, 1.0);
    // Width only tapers in the last 15% so the line reads as a blade. `t` is
    // clamped: float error can make (1.0-0.85)/0.15 slightly > 1, and a negative
    // base to `pow` would yield NaN.
    final t = age < 0.85 ? 0.0 : ((age - 0.85) / 0.15).clamp(0.0, 1.0);
    final width = age < 0.85 ? _saberWidth : _lerp(_saberWidth, _saberTipWidth, t);
    // Flat until the cut, then a fast falloff.
    final opacity = age < 0.85 ? 1.0 : math.pow(1.0 - t, 0.5).toDouble();
    return TailParticle(
      size: width,
      opacity: opacity,
      jitter: 0,
      glowScale: 3.2,
      color: saberColor(heat: heat),
    );
  }

  /// Cyan→electric blue by default, shifting toward white at high intensity.
  static Color saberColor({required double heat}) {
    const core = Color(0xFF19E6FF);
    const edge = Color(0xFF0088FF);
    const white = Color(0xFFE8FFFF);
    final h = heat.clamp(0.0, 1.0);
    final base = Color.lerp(edge, core, h)!;
    return h > 0.75 ? Color.lerp(base, white, (h - 0.75) / 0.25 * 0.5)! : base;
  }

  // ── pulse ──────────────────────────────────────────────────────────────────
  static const double _pulseSize = 8.0;

  /// Solid blade of one colour whose brightness breathes. [timeSeconds] is the
  /// animation clock; the pulse phase is per-sample ([phaseOffset]) so the wave
  /// travels down the tail instead of blinking the whole line at once.
  static TailParticle pulse({
    required double ageRatio,
    required double intensity,
    required double timeSeconds,
    double phaseOffset = 0.0,
  }) {
    final age = ageRatio.clamp(0.0, 1.0);
    final heat = intensity.clamp(0.0, 1.0);
    // Envelope: solid for most of the tail, gone at the tip.
    final envelope = math.pow(1.0 - age, 1.4).toDouble();
    // Breathing: 0.55..1.0, never fully dark so the line stays readable.
    final breath = 0.55 + 0.45 * _unitSin(timeSeconds * 2 * math.pi * 0.6 + age * 2 * math.pi - phaseOffset);
    return TailParticle(
      size: _pulseSize * (0.7 + 0.3 * envelope),
      opacity: (envelope * breath).clamp(0.0, 1.0),
      jitter: 0,
      glowScale: 2.2,
      color: pulseColor(heat: heat),
    );
  }

  /// A single static hue (violet/magenta) that only brightens with intensity.
  static Color pulseColor({required double heat}) {
    const dim = Color(0xFF7A1FFF);
    const bright = Color(0xFFE56BFF);
    return Color.lerp(dim, bright, heat.clamp(0.0, 1.0))!;
  }

  // ── helpers ────────────────────────────────────────────────────────────────
  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  /// sin mapped to [0, 1] so callers never juggle negatives.
  static double _unitSin(double radians) =>
      (math.sin(radians) + 1.0) / 2.0;

  /// Resolves the style's particle for one sample, dispatching to the pure
  /// per-style function. Kept here (not in the painters) so tests cover the
  /// exact call the map makes.
  static TailParticle sample({
    required TrailStyle style,
    required double ageRatio,
    required double intensity,
    double timeSeconds = 0.0,
  }) {
    switch (style) {
      case TrailStyle.fire:
        return fire(ageRatio: ageRatio, intensity: intensity);
      case TrailStyle.saber:
        return saber(ageRatio: ageRatio, intensity: intensity);
      case TrailStyle.pulse:
        return pulse(
          ageRatio: ageRatio,
          intensity: intensity,
          timeSeconds: timeSeconds,
        );
    }
  }

  /// True when the style animates on its own (needs a repaint ticker).
  static bool isAnimated(TrailStyle style) => style == TrailStyle.pulse;

  static const Distance _distance = Distance();

  /// Distance in meters between a track point and the rider.
  static double distanceBehind(LatLng point, LatLng rider) =>
      _distance.as(LengthUnit.Meter, point, rider);
}
