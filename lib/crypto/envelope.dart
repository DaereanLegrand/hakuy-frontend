import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'codec.dart';
import 'constants.dart';
import 'e2ee_primitives.dart';

/// Encrypts a route's canonical coordinate list with a 32-byte [contentKey].
///
/// The stored blob is `nonce(12) ‖ AES-256-GCM(ciphertext ‖ tag)`; the AAD is
/// the fixed domain string plus the ride id, so a ciphertext cannot be moved to
/// a different content row.
///
/// Canonical plaintext: a compact JSON array of `[lat, lng]` pairs. Using JSON
/// (not a WKT string) keeps the client parse independent of PostGIS on the
/// decrypt path.
Future<Uint8List> encryptRoute({
  required Uint8List contentKey,
  required String contentId,
  required List<List<double>> coordinates,
}) async {
  final nonce = await _randomNonce();
  final key = await hkdfSha256(
    ikm: contentKey,
    info: utf8Bytes(e2eeContentKeyInfo),
    length: e2eeAeadKeyLength,
  );
  final plaintext = utf8Bytes(jsonEncode(coordinates));
  final aad = _aad(e2eeAadRouteDomain, contentId);
  final ciphertext = await aesGcmEncrypt(
    key: key,
    nonce: nonce,
    plaintext: plaintext,
    aad: aad,
  );
  return encodeNoncePrefixed(nonce, ciphertext);
}

/// Inverse of [encryptRoute]. Returns null on any authentication failure.
Future<List<List<double>>?> decryptRoute({
  required Uint8List contentKey,
  required String contentId,
  required Uint8List blob,
}) async {
  final key = await hkdfSha256(
    ikm: contentKey,
    info: utf8Bytes(e2eeContentKeyInfo),
    length: e2eeAeadKeyLength,
  );
  final split = decodeNoncePrefixed(blob, nonceLength: e2eeAeadNonceLength);
  if (split == null) return null;
  final aad = _aad(e2eeAadRouteDomain, contentId);
  final plaintext = await aesGcmDecrypt(
    key: key,
    nonce: split.nonce,
    ciphertext: split.ciphertext,
    aad: aad,
  );
  if (plaintext == null) return null;
  return _parseCoordinates(plaintext);
}

/// Encrypts a single trail point `[lat, lng]` (optional altitude) with a
/// 32-byte [contentKey]. Same blob shape as [encryptRoute]; AAD binds the point's
/// parent content id.
Future<Uint8List> encryptPoint({
  required Uint8List contentKey,
  required String contentId,
  required List<double> point,
}) async {
  final nonce = await _randomNonce();
  final key = await hkdfSha256(
    ikm: contentKey,
    info: utf8Bytes(e2eeContentKeyInfo),
    length: e2eeAeadKeyLength,
  );
  final plaintext = utf8Bytes(jsonEncode(point));
  final aad = _aad(e2eeAadPointDomain, contentId);
  final ciphertext = await aesGcmEncrypt(
    key: key,
    nonce: nonce,
    plaintext: plaintext,
    aad: aad,
  );
  return encodeNoncePrefixed(nonce, ciphertext);
}

/// Inverse of [encryptPoint]. Returns null on any authentication failure.
Future<List<double>?> decryptPoint({
  required Uint8List contentKey,
  required String contentId,
  required Uint8List blob,
}) async {
  final key = await hkdfSha256(
    ikm: contentKey,
    info: utf8Bytes(e2eeContentKeyInfo),
    length: e2eeAeadKeyLength,
  );
  final split = decodeNoncePrefixed(blob, nonceLength: e2eeAeadNonceLength);
  if (split == null) return null;
  final aad = _aad(e2eeAadPointDomain, contentId);
  final plaintext = await aesGcmDecrypt(
    key: key,
    nonce: split.nonce,
    ciphertext: split.ciphertext,
    aad: aad,
  );
  if (plaintext == null) return null;
  final decoded = jsonDecode(utf8.decode(plaintext));
  if (decoded is! List) return null;
  return decoded.map((e) => (e as num).toDouble()).toList();
}

Uint8List _aad(String domain, String contentId) =>
    utf8Bytes('$domain:$contentId');

List<List<double>>? _parseCoordinates(Uint8List plaintext) {
  try {
    final decoded = jsonDecode(utf8.decode(plaintext));
    if (decoded is! List) return null;
    return decoded
        .map((row) => (row as List).map((v) => (v as num).toDouble()).toList())
        .toList();
  } on FormatException {
    return null;
  }
}

final _rand = Random.secure();

Future<Uint8List> _randomNonce() async {
  final out = Uint8List(e2eeAeadNonceLength);
  for (var i = 0; i < out.length; i++) {
    out[i] = _rand.nextInt(256);
  }
  return out;
}
