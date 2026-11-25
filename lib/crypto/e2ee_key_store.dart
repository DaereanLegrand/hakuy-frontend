
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'codec.dart';
import 'constants.dart';
import 'content_key.dart';
import 'e2ee_primitives.dart';

/// Device-local identity key storage (flutter_secure_storage: iOS Keychain /
/// Android EncryptedSharedPreferences).
///
/// Only the long-term identity keypairs live here. Content keys are ephemeral
/// (per item) and are wrapped server-side in `e2ee_wrapped_keys`, so this store
/// never holds a growing plaintext key registry.
///
/// Namespaces (all prefixed [e2eeStoragePrefix] so [wipeAll] can delete them):
///   hakuy.e2ee.identity.dh.priv / .pub
///   hakuy.e2ee.identity.sig.priv / .pub
///   hakuy.e2ee.owner_uid
abstract class E2eeKeyStore {
  Future<E2eeIdentityKeys> loadOrCreateIdentity();
  Future<String?> ownerUid();
  Future<void> setOwnerUid(String uid);
  Future<void> wipeAll();
}

/// [_ResilientSecureStorage] serializes writes and retries the iOS duplicate-item
/// race (`-25299`): the plugin's `write()` is delete-then-set, and parallel
/// write+read to the same key can leave a stale item.
class _ResilientSecureStorage {
  _ResilientSecureStorage(FlutterSecureStorage storage) : _storage = storage;

  final FlutterSecureStorage _storage;
  Future<void> _writeTail = Future.value();

  Future<String?> read({required String key}) => _storage.read(key: key);
  Future<void> delete({required String key}) => _storage.delete(key: key);
  Future<Map<String, String>> readAll() => _storage.readAll();

  Future<void> write({required String key, required String? value}) {
    final op = _writeTail.then((_) async {
      try {
        await _storage.write(key: key, value: value);
      } on PlatformException catch (e) {
        if (e.code == '-25299' || e.code == 'errSecDuplicateItem') {
          await _storage.delete(key: key);
          await _storage.write(key: key, value: value);
        } else {
          rethrow;
        }
      }
    });
    _writeTail = op.catchError((Object _) {});
    return op;
  }
}

/// flutter_secure_storage-backed identity store.
class SecureE2eeKeyStore implements E2eeKeyStore {
  SecureE2eeKeyStore({FlutterSecureStorage? secureStorage})
    : _storage = _ResilientSecureStorage(
        secureStorage ?? const FlutterSecureStorage(),
      );

  static const identityDhPrivKey = '${e2eeStoragePrefix}identity.dh.priv';
  static const identityDhPubKey = '${e2eeStoragePrefix}identity.dh.pub';
  static const identitySigPrivKey = '${e2eeStoragePrefix}identity.sig.priv';
  static const identitySigPubKey = '${e2eeStoragePrefix}identity.sig.pub';
  static const ownerUidKey = '${e2eeStoragePrefix}owner_uid';

  final _ResilientSecureStorage _storage;

  @override
  Future<E2eeIdentityKeys> loadOrCreateIdentity() async {
    final existing = await _readIdentity();
    if (existing != null) return existing;

    final dh = await E2eeKeyPair.generate(type: E2eeKeyType.x25519);
    final sig = await E2eeKeyPair.generate(type: E2eeKeyType.ed25519);
    await _storage.write(
      key: identityDhPrivKey,
      value: base64UrlNoPadEncode(dh.privateKey),
    );
    await _storage.write(
      key: identityDhPubKey,
      value: base64UrlNoPadEncode(dh.publicKey),
    );
    await _storage.write(
      key: identitySigPrivKey,
      value: base64UrlNoPadEncode(sig.privateKey),
    );
    await _storage.write(
      key: identitySigPubKey,
      value: base64UrlNoPadEncode(sig.publicKey),
    );
    return E2eeIdentityKeys(
      ikDhPrivate: Uint8List.fromList(dh.privateKey),
      ikDhPublic: Uint8List.fromList(dh.publicKey),
      ikSigPrivate: Uint8List.fromList(sig.privateKey),
      ikSigPublic: Uint8List.fromList(sig.publicKey),
    );
  }

  Future<E2eeIdentityKeys?> _readIdentity() async {
    final dhPriv = await _storage.read(key: identityDhPrivKey);
    final dhPub = await _storage.read(key: identityDhPubKey);
    final sigPriv = await _storage.read(key: identitySigPrivKey);
    final sigPub = await _storage.read(key: identitySigPubKey);
    if (dhPriv == null || dhPub == null || sigPriv == null || sigPub == null) {
      return null;
    }
    final dhPrivB = base64UrlNoPadDecode(dhPriv);
    final dhPubB = base64UrlNoPadDecode(dhPub);
    final sigPrivB = base64UrlNoPadDecode(sigPriv);
    final sigPubB = base64UrlNoPadDecode(sigPub);
    if (dhPrivB == null ||
        dhPubB == null ||
        sigPrivB == null ||
        sigPubB == null) {
      return null;
    }
    return E2eeIdentityKeys(
      ikDhPrivate: dhPrivB,
      ikDhPublic: dhPubB,
      ikSigPrivate: sigPrivB,
      ikSigPublic: sigPubB,
    );
  }

  @override
  Future<String?> ownerUid() => _storage.read(key: ownerUidKey);

  @override
  Future<void> setOwnerUid(String uid) =>
      _storage.write(key: ownerUidKey, value: uid);

  @override
  Future<void> wipeAll() async {
    final all = await _storage.readAll();
    for (final key in all.keys) {
      if (key.startsWith(e2eeStoragePrefix)) {
        await _storage.delete(key: key);
      }
    }
  }
}
