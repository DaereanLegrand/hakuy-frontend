import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'constants.dart';

/// Pure cryptographic layer over `package:cryptography`.
///
/// All operations are asynchronous, take and return raw `Uint8List` bytes, and
/// never leak opaque key objects. [aesGcmDecrypt] fails *cleanly* (returns null
/// on authentication failure) so callers decide how to surface a corrupt or
/// foreign envelope — no raw package exceptions escape.

/// Key algorithm discriminator for [E2eeKeyPair].
enum E2eeKeyType { x25519, ed25519 }

/// A 32-byte private / 32-byte public keypair in memory.
class E2eeKeyPair {
  const E2eeKeyPair({
    required this.privateKey,
    required this.publicKey,
    required this.type,
  });

  final Uint8List privateKey;
  final Uint8List publicKey;
  final E2eeKeyType type;

  static Future<E2eeKeyPair> generate({required E2eeKeyType type}) async {
    final keyPair = switch (type) {
      E2eeKeyType.x25519 => await X25519().newKeyPair(),
      E2eeKeyType.ed25519 => await Ed25519().newKeyPair(),
    };
    final data = await keyPair.extract();
    return E2eeKeyPair(
      privateKey: Uint8List.fromList(data.bytes),
      publicKey: Uint8List.fromList(data.publicKey.bytes),
      type: type,
    );
  }

  static Future<E2eeKeyPair> fromSeed(
    Uint8List seed, {
    required E2eeKeyType type,
  }) async {
    final keyPair = switch (type) {
      E2eeKeyType.x25519 => await X25519().newKeyPairFromSeed(seed),
      E2eeKeyType.ed25519 => await Ed25519().newKeyPairFromSeed(seed),
    };
    final data = await keyPair.extract();
    return E2eeKeyPair(
      privateKey: Uint8List.fromList(data.bytes),
      publicKey: Uint8List.fromList(data.publicKey.bytes),
      type: type,
    );
  }
}

/// Root exception of the E2EE stack — protocol-level failures (bad signatures,
/// missing keys, invalid state). AEAD authentication failures return null from
/// [aesGcmDecrypt] instead.
class E2eeCryptoException implements Exception {
  const E2eeCryptoException(this.message);
  final String message;

  @override
  String toString() => 'E2eeCryptoException: $message';
}

/// X25519 Diffie-Hellman between [ourKeyPair] (X25519) and [theirPublicKey]
/// (32 bytes). Returns the 32-byte shared secret. `DH(a,B) == DH(b,A)`.
Future<Uint8List> dh(E2eeKeyPair ourKeyPair, Uint8List theirPublicKey) async {
  final algorithm = X25519();
  final keyPair = await algorithm.newKeyPairFromSeed(ourKeyPair.privateKey);
  final shared = await algorithm.sharedSecretKey(
    keyPair: keyPair,
    remotePublicKey: SimplePublicKey(theirPublicKey, type: KeyPairType.x25519),
  );
  return Uint8List.fromList(await shared.extractBytes());
}

/// RFC 5869 HKDF-SHA256. A null [salt] means `0x00 × 32` (HKDF default).
Future<Uint8List> hkdfSha256({
  required Uint8List ikm,
  Uint8List? salt,
  required Uint8List info,
  required int length,
}) async {
  final derived = await Hkdf(hmac: Hmac.sha256(), outputLength: length)
      .deriveKey(
        secretKey: SecretKey(ikm),
        nonce: salt ?? List<int>.filled(32, 0),
        info: info,
      );
  return Uint8List.fromList(await derived.extractBytes());
}

Uint8List utf8Bytes(String value) => Uint8List.fromList(utf8.encode(value));

/// HMAC-SHA256 of [data] keyed by [key].
Future<Uint8List> hmacSha256(Uint8List key, Uint8List data) async {
  final mac = await Hmac.sha256().calculateMac(data, secretKey: SecretKey(key));
  return Uint8List.fromList(mac.bytes);
}

/// AES-256-GCM encryption. [key] is 32 bytes, [nonce] 12 bytes. Returns
/// `ciphertext ‖ tag`.
Future<Uint8List> aesGcmEncrypt({
  required Uint8List key,
  required Uint8List nonce,
  required Uint8List plaintext,
  required Uint8List aad,
}) async {
  final cipher = AesGcm.with256bits();
  final box = await cipher.encrypt(
    plaintext,
    secretKey: SecretKey(key),
    nonce: nonce,
    aad: aad,
  );
  return concatWithTag(box);
}

/// AES-256-GCM decryption of `ciphertext ‖ tag`. Returns null on ANY
/// authentication failure — never throws raw package exceptions.
Future<Uint8List?> aesGcmDecrypt({
  required Uint8List key,
  required Uint8List nonce,
  required Uint8List ciphertext,
  required Uint8List aad,
}) async {
  if (ciphertext.length < e2eeTagLength) return null;
  final cipher = AesGcm.with256bits();
  final box = SecretBox(
    Uint8List.sublistView(ciphertext, 0, ciphertext.length - e2eeTagLength),
    nonce: nonce,
    mac: Mac(
      Uint8List.sublistView(ciphertext, ciphertext.length - e2eeTagLength),
    ),
  );
  try {
    final clear = await cipher.decrypt(
      box,
      secretKey: SecretKey(key),
      aad: aad,
    );
    return Uint8List.fromList(clear);
  } on SecretBoxAuthenticationError {
    return null;
  } catch (_) {
    return null;
  }
}

/// Constant-time byte comparison.
bool constantTimeEquals(Uint8List a, Uint8List b) {
  final len = a.length < b.length ? a.length : b.length;
  var diff = a.length ^ b.length;
  for (var i = 0; i < len; i++) {
    diff |= a[i] ^ b[i];
  }
  return diff == 0;
}

/// Ed25519 signature over [message] with the 32-byte [privateKey] seed.
Future<Uint8List> ed25519Sign(Uint8List privateKey, Uint8List message) async {
  final algorithm = Ed25519();
  final keyPair = await algorithm.newKeyPairFromSeed(privateKey);
  final signature = await algorithm.sign(message, keyPair: keyPair);
  return Uint8List.fromList(signature.bytes);
}

/// Verifies a 64-byte Ed25519 [signature]. Returns false on any mismatch.
Future<bool> ed25519Verify(
  Uint8List publicKey,
  Uint8List message,
  Uint8List signature,
) async {
  if (signature.length != 64) return false;
  try {
    return await Ed25519().verify(
      message,
      signature: Signature(
        signature,
        publicKey: SimplePublicKey(publicKey, type: KeyPairType.ed25519),
      ),
    );
  } on ArgumentError {
    return false;
  }
}

Uint8List concatWithTag(SecretBox box) {
  final out = Uint8List(box.cipherText.length + box.mac.bytes.length);
  out.setRange(0, box.cipherText.length, box.cipherText);
  out.setRange(box.cipherText.length, out.length, box.mac.bytes);
  return out;
}
