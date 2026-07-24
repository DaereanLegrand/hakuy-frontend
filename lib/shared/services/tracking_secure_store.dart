import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/constants/shared_prefs_keys.dart';

abstract class SecureStorage {
  Future<String?> read({required String key});
  Future<void> write({required String key, required String value});
  Future<void> delete({required String key});
}

class InMemorySecureStorage implements SecureStorage {
  final _data = <String, String>{};

  @override
  Future<String?> read({required String key}) async => _data[key];

  @override
  Future<void> write({required String key, required String value}) async {
    _data[key] = value;
  }

  @override
  Future<void> delete({required String key}) async {
    _data.remove(key);
  }
}

final class TrackingSecureStore {
  TrackingSecureStore._();
  static SecureStorage _storage = _FlutterSecureStorageAdapter();

  static void setStorage(SecureStorage storage) {
    _storage = storage;
  }

  static Future<void> markInProgress() => _storage.write(
    key: SharedPrefsKeys.trackingInProgress, value: 'true',
  );

  static Future<void> clearInProgress() => _storage.delete(
    key: SharedPrefsKeys.trackingInProgress,
  );

  static Future<bool> hasInProgress() async {
    final val = await _storage.read(key: SharedPrefsKeys.trackingInProgress);
    return val == 'true';
  }

  static Future<void> markPaused() => _storage.write(
    key: SharedPrefsKeys.trackingWasPaused, value: 'true',
  );

  static Future<void> markResumed() => _storage.write(
    key: SharedPrefsKeys.trackingWasPaused, value: 'false',
  );

  static Future<bool> wasPaused() async {
    final val = await _storage.read(key: SharedPrefsKeys.trackingWasPaused);
    return val == 'true';
  }

  static Future<void> saveStartedAt(String iso) => _storage.write(
    key: SharedPrefsKeys.trackingStartedAt, value: iso,
  );

  static Future<void> clearAll() async {
    await _storage.delete(key: SharedPrefsKeys.trackingInProgress);
    await _storage.delete(key: SharedPrefsKeys.trackingWasPaused);
    await _storage.delete(key: SharedPrefsKeys.trackingStartedAt);
  }
}

class _FlutterSecureStorageAdapter implements SecureStorage {
  final _plugin = const FlutterSecureStorage();

  @override
  Future<String?> read({required String key}) => _plugin.read(key: key);

  @override
  Future<void> write({required String key, required String value}) =>
      _plugin.write(key: key, value: value);

  @override
  Future<void> delete({required String key}) => _plugin.delete(key: key);
}
