/// Hakuy E2EE protocol constants and domain-separation strings.
///
/// The primitives are shared with the company's reference E2EE stack; the
/// domain strings are deliberately re-namespaced to `hakuy.` so a key derived
/// in one product can never be valid in the other.
library;

/// AES-256 key length.
const int e2eeAeadKeyLength = 32;

/// GCM nonce length.
const int e2eeAeadNonceLength = 12;

/// AES-GCM authentication tag length (full 128-bit tag).
const int e2eeTagLength = 16;

/// HKDF `info` string for expanding a content key into (key‖nonce).
const String e2eeContentKeyInfo = 'hakuy.e2ee.content.v1';

/// HKDF `info` string for the per-recipient key-wrap.
const String e2eeWrapInfo = 'hakuy.e2ee.wrap.v1';

/// HKDF `info` string for the AAD-binding of the route/point envelope.
const String e2eeAadInfo = 'hakuy.e2ee.aad.v1';

/// AES expansion output: 32-byte key ‖ 12-byte nonce.
const int e2eeExpandedLength = e2eeAeadKeyLength + e2eeAeadNonceLength; // 44

/// Root element delimiter used in the canonical route serialization bound as
/// AAD. Not a secret; only keeps the two domains from colliding.
const String e2eeAadRouteDomain = 'hakuy.route.v1';
const String e2eeAadPointDomain = 'hakuy.point.v1';
const String e2eeAadProfileDomain = 'hakuy.profile.v1';

/// iOS/Android secure-storage key namespace for E2EE material. `wipeAll()` in
/// the key store deletes every key with this prefix.
const String e2eeStoragePrefix = 'hakuy.e2ee.';
