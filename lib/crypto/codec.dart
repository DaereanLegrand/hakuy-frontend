import 'dart:convert';
import 'dart:typed_data';

/// Binary/base64 helpers shared by the envelope and key store. All integers
/// are big-endian (network byte order).

/// Encodes [value] as four big-endian bytes (u32).
Uint8List u32be(int value) => Uint8List.fromList([
  (value >> 24) & 0xFF,
  (value >> 16) & 0xFF,
  (value >> 8) & 0xFF,
  value & 0xFF,
]);

/// Encoding of a route/point envelope as stored server-side:
/// `nonce(12) ‖ AES-256-GCM(ciphertext ‖ tag)`.
Uint8List encodeNoncePrefixed(Uint8List nonce, Uint8List ciphertext) {
  final out = Uint8List(nonce.length + ciphertext.length);
  out.setRange(0, nonce.length, nonce);
  out.setRange(nonce.length, out.length, ciphertext);
  return out;
}

/// Inverse of [encodeNoncePrefixed]. Returns null when the blob is too short to
/// contain a nonce and a tag (a clean malformed-envelope failure).
({Uint8List nonce, Uint8List ciphertext})? decodeNoncePrefixed(
  Uint8List blob, {
  int nonceLength = 12,
  int tagLength = 16,
}) {
  if (blob.length < nonceLength + tagLength) return null;
  return (
    nonce: Uint8List.sublistView(blob, 0, nonceLength),
    ciphertext: Uint8List.sublistView(blob, nonceLength),
  );
}

/// Base64url (RFC 4648 §5, no padding) — the wire encoding for key material
/// and wrapped keys.
String base64UrlNoPadEncode(Uint8List bytes) =>
    base64Url.encode(bytes).replaceAll('=', '');

/// Decodes base64url text (padding tolerated). Returns null on invalid input.
Uint8List? base64UrlNoPadDecode(String text) {
  try {
    final normalized = base64Url.normalize(text);
    return Uint8List.fromList(base64Url.decode(normalized));
  } on FormatException {
    return null;
  }
}
