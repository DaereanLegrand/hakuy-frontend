/// [S-CQ-013] Canonical FNV-1a 32-bit hash — stable across Dart SDK versions
/// and platforms.
///
/// Replaces [String.hashCode], which per the Dart `Object.hashCode` contract
/// "need not be consistent between executions of the same program" and is not
/// guaranteed to be stable across Dart SDK versions, platforms, or bitness
/// (32-bit vs 64-bit). Any value derived from it (e.g. prisma positions,
/// obfuscated timestamps) would silently shift between builds.
///
/// FNV-1a (Fowler–Noll–Vo, variant 1a) is a public-domain non-cryptographic
/// hash: for each byte, `hash ^= byte; hash *= prime` (XOR before multiply),
/// with the 32-bit offset basis `0x811C9DC5` and prime `0x01000193`.
/// The multiply is reduced back to 32 bits with `& 0xFFFFFFFF`, and the
/// result is masked to 31 bits (`& 0x7FFFFFFF`) so it is always a
/// non-negative `int` (matches [math.Random]'s seed expectations).
///
/// Reference: <https://en.wikipedia.org/wiki/Fowler%E2%80%93Noll%E2%80%93Vo_hash_function>
///
/// NOTE: hashes UTF-16 code units (codeUnitAt & 0xFF), matching the
/// long-standing private implementation in `time_obfuscation.dart`.
int fnv1a32(String s) {
  int h = 0x811C9DC5;
  for (int i = 0; i < s.length; i++) {
    h = ((h ^ (s.codeUnitAt(i) & 0xFF)) * 0x01000193) & 0xFFFFFFFF;
  }
  return h & 0x7FFFFFFF;
}
