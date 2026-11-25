import 'dart:math';
import 'dart:typed_data';


import 'codec.dart';
import 'constants.dart';
import 'e2ee_primitives.dart';

/// A device's long-term identity: one X25519 DH keypair + one Ed25519 signing
/// keypair. The public halves are published to `e2ee_identity_keys`; the
/// private halves never leave the device.
class E2eeIdentityKeys {
  const E2eeIdentityKeys({
    required this.ikDhPrivate,
    required this.ikDhPublic,
    required this.ikSigPrivate,
    required this.ikSigPublic,
  });

  final Uint8List ikDhPrivate;
  final Uint8List ikDhPublic;
  final Uint8List ikSigPrivate;
  final Uint8List ikSigPublic;
}

/// Sealed content-key envelope as stored in `e2ee_wrapped_keys`:
/// `ephemeral_public(32) ‖ nonce(12) ‖ AES-GCM(wrapped_key, key=HKDF(dh))`.
class WrappedContentKey {
  const WrappedContentKey({
    required this.wrappedKey,
    required this.nonce,
    required this.ephemeralPublic,
  });

  /// base64url AES-GCM ciphertext‖tag.
  final String wrappedKey;

  /// base64url 12-byte GCM nonce.
  final String nonce;

  /// base64url 32-byte X25519 ephemeral public key.
  final String ephemeralPublic;
}

/// Seals a 32-byte [contentKey] to [recipientX25519Public] using an ephemeral
/// X25519 keypair (ECIES / sealed-box):
///
///   eph = X25519 keypair
///   shared = DH(eph_priv, recipient_pub)
///   wrapKey = HKDF-SHA256(shared, info = e2eeWrapInfo, 32)
///   nonce = random 12 bytes
///   wrapped = AES-256-GCM(contentKey, wrapKey, nonce, aad = recipient_pub ‖ eph_pub)
///
/// The recipient reproduces `shared` from their identity private key and the
/// public ephemeral key, so no sender identity is needed to unwrap.
Future<WrappedContentKey> sealContentKey({
  required Uint8List contentKey,
  required Uint8List recipientX25519Public,
}) async {
  final eph = await E2eeKeyPair.generate(type: E2eeKeyType.x25519);
  final shared = await dh(eph, recipientX25519Public);
  final wrapKey = await hkdfSha256(
    ikm: shared,
    info: utf8Bytes(e2eeWrapInfo),
    length: e2eeAeadKeyLength,
  );
  final nonce = await _randomBytes(e2eeAeadNonceLength);
  final aad = _wrapAad(recipientX25519Public, eph.publicKey);
  final ciphertext = await aesGcmEncrypt(
    key: wrapKey,
    nonce: nonce,
    plaintext: contentKey,
    aad: aad,
  );
  return WrappedContentKey(
    wrappedKey: base64UrlNoPadEncode(ciphertext),
    nonce: base64UrlNoPadEncode(nonce),
    ephemeralPublic: base64UrlNoPadEncode(eph.publicKey),
  );
}

/// Inverse of [sealContentKey]. Returns the 32-byte content key, or null on any
/// authentication failure (wrong identity, tampering, malformed input).
Future<Uint8List?> openContentKey({
  required WrappedContentKey wrapped,
  required E2eeIdentityKeys identity,
}) async {
  final ephemeralPub = base64UrlNoPadDecode(wrapped.ephemeralPublic);
  final nonce = base64UrlNoPadDecode(wrapped.nonce);
  final ciphertext = base64UrlNoPadDecode(wrapped.wrappedKey);
  if (ephemeralPub == null || nonce == null || ciphertext == null) return null;

  final shared = await dh(
    E2eeKeyPair(
      privateKey: identity.ikDhPrivate,
      publicKey: identity.ikDhPublic,
      type: E2eeKeyType.x25519,
    ),
    ephemeralPub,
  );
  final wrapKey = await hkdfSha256(
    ikm: shared,
    info: utf8Bytes(e2eeWrapInfo),
    length: e2eeAeadKeyLength,
  );
  final aad = _wrapAad(identity.ikDhPublic, ephemeralPub);
  return aesGcmDecrypt(
    key: wrapKey,
    nonce: nonce,
    ciphertext: ciphertext,
    aad: aad,
  );
}

/// Generates a fresh 256-bit (32-byte) content key from the platform CSPRNG.
Future<Uint8List> generateContentKey() => _randomBytes(e2eeAeadKeyLength);

Uint8List _wrapAad(Uint8List recipientPub, Uint8List ephemeralPub) {
  final out = Uint8List(recipientPub.length + ephemeralPub.length);
  out.setRange(0, recipientPub.length, recipientPub);
  out.setRange(recipientPub.length, out.length, ephemeralPub);
  return out;
}

final _rand = Random.secure();

Future<Uint8List> _randomBytes(int n) async {
  final out = Uint8List(n);
  for (var i = 0; i < n; i++) {
    out[i] = _rand.nextInt(256);
  }
  return out;
}
