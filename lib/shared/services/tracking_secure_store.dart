import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/constants/shared_prefs_keys.dart';
import '../../core/utils/app_logger.dart';
import '../models/track_point.dart';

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

  static Future<String?> readStartedAt() => _storage.read(
    key: SharedPrefsKeys.trackingStartedAt,
  );

  // [TRACK-031] Owner id — identifies which account owns the in-progress ride
  // so recovery can be offered only to the same account after a sign-out.
  static Future<void> saveOwnerId(String id) => _storage.write(
    key: SharedPrefsKeys.trackingOwnerId, value: id,
  );

  static Future<String?> readOwnerId() => _storage.read(
    key: SharedPrefsKeys.trackingOwnerId,
  );

  static Future<void> clearAll() async {
    await _storage.delete(key: SharedPrefsKeys.trackingInProgress);
    await _storage.delete(key: SharedPrefsKeys.trackingWasPaused);
    await _storage.delete(key: SharedPrefsKeys.trackingStartedAt);
    await _storage.delete(key: SharedPrefsKeys.trackingOwnerId);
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

// [TRACK-030] TrackingPointStore — persists _pointBuffer to disk so GPS data
// survives app kill. Used on EVERY _emitState() and periodically on GPS ticks.
// On recovery (crash restart), loaded points are rehydrated into the engine
// before the native location service starts.
final class TrackingPointStore {
  TrackingPointStore._();
  static final _log = AppLogger('TrackingPointStore');
  static const _fileName = 'tracking_points.json';

  static Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  static Future<void> savePoints(List<TrackPoint> points) async {
    if (points.isEmpty) return;
    try {
      final data = points.map((p) => p.toJson()).toList();
      final json = jsonEncode(data);
      final file = await _getFile();
      await file.writeAsString(json, flush: true);
      _log.debug('Saved ${points.length} tracking points to file');
    } catch (e, st) {
      _log.error('Failed to save tracking points', e, st);
    }
  }

  static Future<List<TrackPoint>> loadPoints() async {
    try {
      final file = await _getFile();
      if (!await file.exists()) return [];
      final json = await file.readAsString();
      if (json.isEmpty) return [];
      final data = jsonDecode(json) as List<dynamic>;
      return data
          .map((e) => TrackPoint.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e, st) {
      _log.error('Failed to load tracking points', e, st);
      return [];
    }
  }

  static Future<void> clearPoints() async {
    try {
      final file = await _getFile();
      if (await file.exists()) {
        await file.delete();
        _log.debug('Cleared tracking points file');
      }
    } catch (e, st) {
      _log.error('Failed to clear tracking points', e, st);
    }
  }

  static Future<bool> hasPoints() async {
    try {
      final file = await _getFile();
      return await file.exists();
    } catch (_) {
      return false;
    }
  }
}
