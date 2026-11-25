import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../core/constants/supabase_schema.dart';
import '../core/utils/app_logger.dart';
import '../shared/services/supabase_config.dart';
import 'codec.dart';
import 'constants.dart';
import 'content_key.dart';
import 'e2ee_key_store.dart';
import 'e2ee_primitives.dart';
import 'envelope.dart';

/// Orchestrates the E2EE lifecycle on the client:
///   - publishes this device's public identity keys (C3),
///   - seals a per-item content key to the owner and to each friend (C4/C6),
///   - encrypts/decrypts route + point payloads (C7).
///
/// The server only ever sees public identity keys, opaque wrapped keys and
/// ciphertext. Private keys stay in [SecureE2eeKeyStore] (Keychain/Keystore).
class E2eeService {
  E2eeService({required E2eeKeyStore keyStore, String? deviceId})
    : _keyStore = keyStore,
      _deviceId = deviceId ?? _stableDeviceId;

  final E2eeKeyStore _keyStore;
  final String _deviceId;
  final _log = AppLogger('E2eeService');

  static const _uuid = Uuid();
  // A per-install device id; regenerating means a new key publication, which is
  // harmless (the server keeps the latest row per (user, device)).
  static final String _stableDeviceId = _uuid.v4();

  /// Best-effort bootstrap: publishes identity keys for the current user and
  /// swallows/logs failures so it can never block app start or an auth event.
  /// Returns true when keys are published.
  Future<bool> ensureIdentityPublishedQuietly() async {
    try {
      await ensureIdentityPublished();
      return true;
    } catch (e, st) {
      _log.warn('ensureIdentityPublished failed (non-fatal): $e', st);
      return false;
    }
  }

  /// Loads (creating on first use) this device's identity and publishes the
  /// PUBLIC halves to `e2ee_identity_keys`. Idempotent.
  Future<E2eeIdentityKeys> ensureIdentityPublished() async {
    final identity = await _keyStore.loadOrCreateIdentity();
    final uid = SupabaseConfig.currentUser?.id;
    if (uid == null) {
      throw const E2eeCryptoException('no authenticated user');
    }

    // Owner guard: material from a different account must never be reused.
    final owner = await _keyStore.ownerUid();
    if (owner != null && owner != uid) {
      await _keyStore.wipeAll();
      await _keyStore.setOwnerUid(uid);
      return ensureIdentityPublished();
    }
    if (owner == null) await _keyStore.setOwnerUid(uid);

    await SupabaseConfig.client.from(SupabaseSchema.e2eeIdentityKeys).upsert({
      SupabaseSchema.colUserId: uid,
      SupabaseSchema.colDeviceId: _deviceId,
      SupabaseSchema.colIkDhPublic: base64UrlNoPadEncode(identity.ikDhPublic),
      SupabaseSchema.colIkSigPublic: base64UrlNoPadEncode(identity.ikSigPublic),
    }, onConflict: '${SupabaseSchema.colUserId},${SupabaseSchema.colDeviceId}');
    return identity;
  }

  /// Encrypts a ride route and returns `(route_ct, contentKey)`.
  ///
  /// The caller persists `route_ct` on the ride and then calls
  /// [wrapContentKey] to share [contentKey] with the owner and each intended
  /// friend.
  Future<({Uint8List ciphertext, Uint8List contentKey})> encryptRide({
    required String rideId,
    required List<List<double>> coordinates,
  }) async {
    final contentKey = await generateContentKey();
    final ciphertext = await encryptRoute(
      contentKey: contentKey,
      contentId: rideId,
      coordinates: coordinates,
    );
    return (ciphertext: ciphertext, contentKey: contentKey);
  }

  /// Encrypts a single trail point for a non-public ride.
  Future<Uint8List> encryptTrailPoint({
    required String contentId,
    required Uint8List contentKey,
    required List<double> point,
  }) =>
      encryptPoint(contentKey: contentKey, contentId: contentId, point: point);

  /// Decrypts a ride's `route_ct` using the caller's wrapped key (C4).
  Future<List<List<double>>?> decryptRide({
    required String rideId,
    required Uint8List routeCt,
  }) async {
    final contentKey = await _unwrapForSelf(
      contentType: SupabaseSchema.contentTypeRide,
      contentId: rideId,
    );
    if (contentKey == null) return null;
    return decryptRoute(
      contentKey: contentKey,
      contentId: rideId,
      blob: routeCt,
    );
  }

  /// [WS3] Encrypts the caller's profile display name for a non-public profile.
  /// Returns `(blob, contentKey)`; the caller persists `display_name_ct` and
  /// wraps the key to self + friends via [wrapContentKey] with
  /// `contentType='profile'`.
  Future<({Uint8List blob, Uint8List contentKey})> encryptProfileName({
    required String userId,
    required String displayName,
  }) async {
    final contentKey = await generateContentKey();
    final key = await hkdfSha256(
      ikm: contentKey,
      info: utf8Bytes(e2eeContentKeyInfo),
      length: e2eeAeadKeyLength,
    );
    final nonce = await _randomNonce();
    final ct = await aesGcmEncrypt(
      key: key,
      nonce: nonce,
      plaintext: utf8Bytes(displayName),
      aad: utf8Bytes('$e2eeAadProfileDomain:$userId'),
    );
    return (blob: encodeNoncePrefixed(nonce, ct), contentKey: contentKey);
  }

  /// [WS3] Decrypts `display_name_ct` using the caller's wrapped profile key.
  Future<String?> decryptProfileName({
    required String userId,
    required Uint8List blob,
  }) async {
    final contentKey = await _unwrapForSelf(
      contentType: SupabaseSchema.contentTypeProfile,
      contentId: userId,
    );
    if (contentKey == null) return null;
    final key = await hkdfSha256(
      ikm: contentKey,
      info: utf8Bytes(e2eeContentKeyInfo),
      length: e2eeAeadKeyLength,
    );
    final split = decodeNoncePrefixed(blob, nonceLength: e2eeAeadNonceLength);
    if (split == null) return null;
    final clear = await aesGcmDecrypt(
      key: key,
      nonce: split.nonce,
      ciphertext: split.ciphertext,
      aad: utf8Bytes('$e2eeAadProfileDomain:$userId'),
    );
    if (clear == null) return null;
    return utf8.decode(clear);
  }


  /// Reads the caller's own wrapped key for [contentId] and unseals it.
  Future<Uint8List?> _unwrapForSelf({
    required String contentType,
    required String contentId,
  }) async {
    final uid = SupabaseConfig.currentUser?.id;
    if (uid == null) return null;

    final row = await SupabaseConfig.client
        .from(SupabaseSchema.e2eeWrappedKeys)
        .select(
          '${SupabaseSchema.colWrappedKey},'
          '${SupabaseSchema.colNonce},'
          '${SupabaseSchema.colEphemeralPublic}',
        )
        .eq(SupabaseSchema.colContentType, contentType)
        .eq(SupabaseSchema.colContentId, contentId)
        .eq(SupabaseSchema.colRecipientUserId, uid)
        .maybeSingle();
    if (row == null) return null;

    final identity = await _keyStore.loadOrCreateIdentity();
    return openContentKey(
      wrapped: WrappedContentKey(
        wrappedKey: row[SupabaseSchema.colWrappedKey] as String,
        nonce: row[SupabaseSchema.colNonce] as String,
        ephemeralPublic: row[SupabaseSchema.colEphemeralPublic] as String,
      ),
      identity: identity,
    );
  }

  /// Seals [contentKey] to the current user (always) and to each of
  /// [friendIds] (only accepted friends are accepted by the server; a rejected
  /// friend is logged and skipped, not fatal to the rest of the batch).
  ///
  /// Returns the users the key was actually wrapped for.
  Future<List<String>> wrapContentKey({
    required String contentType,
    required String contentId,
    required Uint8List contentKey,
    List<String> friendIds = const [],
  }) async {
    final uid = SupabaseConfig.currentUser?.id;
    if (uid == null) throw const E2eeCryptoException('no authenticated user');

    final wrapped = <String>{uid, ...friendIds};
    final written = <String>[];
    for (final recipient in wrapped) {
      final recipientPub = await _recipientDhPublic(recipient);
      if (recipientPub == null) {
        _log.warn('wrapContentKey: no identity key for $recipient (skipped)');
        continue;
      }
      final sealed = await sealContentKey(
        contentKey: contentKey,
        recipientX25519Public: recipientPub,
      );
      try {
        await SupabaseConfig.client.rpc(
          SupabaseSchema.wrapContentKey,
          params: {
            'p_content_type': contentType,
            'p_content_id': contentId,
            'p_recipient_user_id': recipient,
            'p_wrapped_key': sealed.wrappedKey,
            'p_nonce': sealed.nonce,
            'p_ephemeral_public': sealed.ephemeralPublic,
          },
        );
        written.add(recipient);
      } catch (e) {
        // A non-friend recipient is rejected server-side; never abort the batch.
        _log.warn('wrapContentKey: server rejected wrap for $recipient: $e');
      }
    }
    return written;
  }

  Future<Uint8List> _randomNonce() async {
    final out = Uint8List(e2eeAeadNonceLength);
    for (var i = 0; i < out.length; i++) {
      out[i] = Random.secure().nextInt(256);
    }
    return out;
  }

  /// Fetches a recipient's X25519 public identity key (latest published device).
  Future<Uint8List?> _recipientDhPublic(String userId) async {
    final rows = await SupabaseConfig.client
        .from(SupabaseSchema.e2eeIdentityKeys)
        .select(SupabaseSchema.colIkDhPublic)
        .eq(SupabaseSchema.colUserId, userId)
        .order(SupabaseSchema.colCreatedAt, ascending: false)
        .limit(1);
    if (rows.isEmpty) return null;
    return base64UrlNoPadDecode(
      rows.first[SupabaseSchema.colIkDhPublic] as String,
    );
  }
}

/// Riverpod provider — the service is stateless apart from the key store.
final e2eeServiceProvider = Provider<E2eeService>(
  (ref) => E2eeService(keyStore: SecureE2eeKeyStore()),
);
