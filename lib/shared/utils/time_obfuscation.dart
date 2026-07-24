import 'dart:math' as math;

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

  /// FNV-1a 32-bit hash — stable across Dart SDK versions and platforms.
  /// Unlike [String.hashCode], this is deterministic regardless of
  /// platform bitness (32-bit vs 64-bit) or Dart SDK version.
  static int _fnv1a32(String s) {
    int h = 0x811C9DC5;
    for (int i = 0; i < s.length; i++) {
      h = ((h ^ (s.codeUnitAt(i) & 0xFF)) * 0x01000193) & 0xFFFFFFFF;
    }
    return h & 0x7FFFFFFF;
  }

  /// Applies a random offset of ±[obfuscationMinutes] to [original].
  ///
  /// The offset is deterministically derived from [stabilitySeed] (e.g. ride_id)
  /// so every viewer sees the same obfuscated time for the same ride, ensuring
  /// consistency across requests and users.
  static DateTime obfuscate({
    required DateTime original,
    required int obfuscationMinutes,
    required String stabilitySeed,
  }) {
    if (obfuscationMinutes <= 0) return original;

    final seed = _fnv1a32(stabilitySeed);
    final random = math.Random(seed);

    final offsetMinutes = random.nextInt(obfuscationMinutes * 2) - obfuscationMinutes;

    return original.add(Duration(minutes: offsetMinutes));
  }
}
