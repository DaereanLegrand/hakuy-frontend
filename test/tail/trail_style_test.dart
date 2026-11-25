import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

import 'package:hakuy/features/map/tail/trail_style.dart';

/// Pure-geometry tests for the three cosmetic tail styles. No widgets, no
/// Canvas: [TailMath] is a function library, so every assertion is deterministic
/// and runs in the fast (non-integration) test tier.
void main() {
  group('TailStyle storage keys', () {
    test('every style has a stable, non-empty key', () {
      for (final s in TrailStyle.values) {
        expect(s.storageKey, isNotEmpty);
      }
    });

    test('storage keys are unique', () {
      final keys = TrailStyle.values.map((s) => s.storageKey).toSet();
      expect(keys.length, TrailStyle.values.length);
    });

    test('round-trips through fromStorageKey', () {
      for (final s in TrailStyle.values) {
        expect(TrailStyle.fromStorageKey(s.storageKey), s);
      }
    });

    test('unknown / null keys fall back to fire', () {
      expect(TrailStyle.fromStorageKey('nope'), TrailStyle.fire);
      expect(TrailStyle.fromStorageKey(null), TrailStyle.fire);
      expect(TrailStyle.fromStorageKey(''), TrailStyle.fire);
    });

    test('only pulse animates', () {
      expect(TailMath.isAnimated(TrailStyle.pulse), isTrue);
      expect(TailMath.isAnimated(TrailStyle.fire), isFalse);
      expect(TailMath.isAnimated(TrailStyle.saber), isFalse);
    });
  });

  group('speed-driven tail length', () {
    test('clamps to the floor for a slow/stationary rider', () {
      expect(TailMath.bufferMeters(0), TailMath.minBufferMeters);
      expect(TailMath.bufferMeters(1), TailMath.minBufferMeters);
    });

    test('clamps to the ceiling at high speed', () {
      expect(TailMath.bufferMeters(100), TailMath.maxBufferMeters);
      expect(TailMath.bufferMeters(1000), TailMath.maxBufferMeters);
    });

    test('is monotonically non-decreasing with speed', () {
      var prev = 0.0;
      for (var v = 0.0; v <= 60; v += 2) {
        final b = TailMath.bufferMeters(v);
        expect(b, greaterThanOrEqualTo(prev));
        prev = b;
      }
    });

    test('ageRatio is 0 at the rider and 1 at/after the buffer', () {
      expect(TailMath.ageRatio(distanceBehindMeters: 0, speedKmh: 20), 0);
      expect(TailMath.ageRatio(distanceBehindMeters: 10_000, speedKmh: 20), 1);
    });

    test('ageRatio is 0.5 at half the buffer', () {
      final buffer = TailMath.bufferMeters(20);
      expect(
        TailMath.ageRatio(distanceBehindMeters: buffer / 2, speedKmh: 20),
        closeTo(0.5, 1e-9),
      );
    });

    test('ageRatio never returns NaN for degenerate input', () {
      expect(TailMath.ageRatio(distanceBehindMeters: 0, speedKmh: 0).isNaN, isFalse);
    });

    test('distanceBehind measures between two points', () {
      const rider = LatLng(0, 0);
      const ahead = LatLng(0, 0.001); // ~111 m at the equator
      expect(TailMath.distanceBehind(ahead, rider), greaterThan(100));
    });
  });

  group('fire style', () {
    test('shrinks from head to tip', () {
      final head = TailMath.fire(ageRatio: 0, intensity: 1);
      final tip = TailMath.fire(ageRatio: 1, intensity: 1);
      expect(head.size, greaterThan(tip.size));
    });

    test('fades from opaque to transparent', () {
      final head = TailMath.fire(ageRatio: 0, intensity: 1);
      final tip = TailMath.fire(ageRatio: 1, intensity: 1);
      expect(head.opacity, greaterThan(tip.opacity));
      expect(tip.opacity, greaterThanOrEqualTo(0));
      expect(head.opacity, lessThanOrEqualTo(1));
    });

    test('head is crisp (no jitter) and the cooling tail scatters', () {
      expect(TailMath.fire(ageRatio: 0.1, intensity: 1).jitter, 0);
      expect(TailMath.fire(ageRatio: 0.9, intensity: 1).jitter, greaterThan(0));
    });

    test('hotter intensity burns toward the head colour at the same age', () {
      final cool = TailMath.fireColor(heat: 0, age: 0.2);
      final hot = TailMath.fireColor(heat: 1, age: 0.2);
      expect(cool, isNot(equals(hot)));
    });

    test('colour runs yellow → red → ember along the tail', () {
      final near = TailMath.fireColor(heat: 1, age: 0.05);
      final mid = TailMath.fireColor(heat: 1, age: 0.5);
      final far = TailMath.fireColor(heat: 1, age: 0.95);
      // Head is the brightest (highest green channel of the warm ramp).
      expect(near.g, greaterThan(mid.g));
      expect(mid.g, greaterThan(far.g));
    });

    test('always returns a glow larger than the particle', () {
      expect(TailMath.fire(ageRatio: 0.5, intensity: 1).glowScale, greaterThan(1));
    });
  });

  group('saber style', () {
    test('keeps near-constant width for most of the tail', () {
      final a = TailMath.saber(ageRatio: 0.1, intensity: 1);
      final b = TailMath.saber(ageRatio: 0.5, intensity: 1);
      expect(a.size, b.size);
    });

    test('tapers only in the final 15%', () {
      final body = TailMath.saber(ageRatio: 0.8, intensity: 1);
      final tip = TailMath.saber(ageRatio: 1, intensity: 1);
      expect(tip.size, lessThan(body.size));
    });

    test('stays fully opaque until the cut, then falls off', () {
      expect(TailMath.saber(ageRatio: 0.5, intensity: 1).opacity, 1);
      expect(TailMath.saber(ageRatio: 1, intensity: 1).opacity, lessThan(1));
    });

    test('never jitters — it is a clean line', () {
      for (final age in [0.0, 0.5, 0.9, 1.0]) {
        expect(TailMath.saber(ageRatio: age, intensity: 1).jitter, 0);
      }
    });

    test('colour brightens toward white at high intensity', () {
      final low = TailMath.saberColor(heat: 0);
      final high = TailMath.saberColor(heat: 1);
      expect(low, isNot(equals(high)));
      // White core has all channels high.
      expect(high.r, greaterThan(low.r));
      expect(high.g, greaterThan(low.g));
    });
  });

  group('pulse style', () {
    test('size is bounded and never zero', () {
      final p = TailMath.pulse(ageRatio: 0.3, intensity: 1, timeSeconds: 0);
      expect(p.size, greaterThan(0));
      expect(p.size, lessThanOrEqualTo(8.0));
    });

    test('opacity breathes over time at a fixed position', () {
      const a = 0.3;
      final t0 = TailMath.pulse(ageRatio: a, intensity: 1, timeSeconds: 0);
      // A quarter of the 0.6 Hz cycle later the breath is at a different phase.
      final t1 = TailMath.pulse(ageRatio: a, intensity: 1, timeSeconds: 0.42);
      expect(t0.opacity, isNot(closeTo(t1.opacity, 1e-6)));
    });

    test('opacity stays within [0, 1] across a full cycle', () {
      for (var t = 0.0; t <= 2.0; t += 0.1) {
        final p = TailMath.pulse(ageRatio: 0.2, intensity: 0.8, timeSeconds: t);
        expect(p.opacity, inInclusiveRange(0.0, 1.0));
      }
    });

    test('envelope fades toward the tip', () {
      final near = TailMath.pulse(ageRatio: 0.1, intensity: 1, timeSeconds: 0);
      final far = TailMath.pulse(ageRatio: 0.95, intensity: 1, timeSeconds: 0);
      expect(near.opacity, greaterThan(far.opacity));
    });

    test('hue is a single colour that only brightens with intensity', () {
      final dim = TailMath.pulseColor(heat: 0);
      final bright = TailMath.pulseColor(heat: 1);
      expect(dim, isNot(equals(bright)));
      expect(bright.r, greaterThan(dim.r));
    });

    test('no jitter — a solid blade', () {
      expect(
        TailMath.pulse(ageRatio: 0.5, intensity: 1, timeSeconds: 1).jitter,
        0,
      );
    });
  });

  group('sample() dispatch', () {
    test('routes each style to its own function', () {
      expect(
        TailMath.sample(style: TrailStyle.fire, ageRatio: 0.4, intensity: 0.7),
        TailMath.fire(ageRatio: 0.4, intensity: 0.7),
      );
      expect(
        TailMath.sample(style: TrailStyle.saber, ageRatio: 0.4, intensity: 0.7),
        TailMath.saber(ageRatio: 0.4, intensity: 0.7),
      );
      expect(
        TailMath.sample(
          style: TrailStyle.pulse,
          ageRatio: 0.4,
          intensity: 0.7,
          timeSeconds: 1.25,
        ),
        TailMath.pulse(
          ageRatio: 0.4,
          intensity: 0.7,
          timeSeconds: 1.25,
        ),
      );
    });

    test('is deterministic for identical inputs', () {
      for (final s in TrailStyle.values) {
        expect(
          TailMath.sample(style: s, ageRatio: 0.33, intensity: 0.66),
          TailMath.sample(style: s, ageRatio: 0.33, intensity: 0.66),
        );
      }
    });
  });
}
