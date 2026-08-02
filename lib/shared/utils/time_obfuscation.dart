import 'dart:math' as math;

import 'fnv1a.dart';

/// [PRIV-010] Time obfuscation for privacy.
///
/// Applies obfuscation at **display time** (not storage time) so that:
///   1. The user's own data retains exact timestamps for analytics/export.
///   2. Duration calculations in the DB remain accurate.
///   3. Leaderboard aggregations (distance, speed, elevation) are unaffected.
///   4. External viewers see a randomized offset, seeded per-ride for consistency.
///
/// This prevents third parties from identifying the exact time a user
/// departed/arrived at a location, while preserving data integrity for
/// the user and for competition rankings.
class TimeObfuscation {
  TimeObfuscation._();

  /// Applies a random offset of ±[obfuscationMinutes] to [original].
  ///
  /// The offset is deterministically derived from [stabilitySeed] (e.g. ride_id)
  /// so every viewer sees the same obfuscated time for the same ride, ensuring
  /// consistency across requests and users. [S-CQ-013] The seed is hashed with
  /// the shared [fnv1a32] (FNV-1a 32-bit) — stable across Dart SDK versions
  /// and platforms, unlike [String.hashCode].
  static DateTime obfuscate({
    required DateTime original,
    required int obfuscationMinutes,
    required String stabilitySeed,
  }) {
    if (obfuscationMinutes <= 0) return original;

    final seed = fnv1a32(stabilitySeed);
    final random = math.Random(seed);

    final offsetMinutes = random.nextInt(obfuscationMinutes * 2) - obfuscationMinutes;

    return original.add(Duration(minutes: offsetMinutes));
  }
}
