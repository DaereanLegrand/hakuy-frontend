import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/shared_prefs_keys.dart';
import '../../core/utils/app_logger.dart';

abstract final class LocationPermissionService {
  static final _log = AppLogger('LocationPerms');
  static const _fgPromptedKey = SharedPrefsKeys.locationFgPrompted;
  static const _bgPromptedKey = SharedPrefsKeys.locationBgPrompted;

  static Future<LocationPermission> get currentPermission =>
      Geolocator.checkPermission();

  static Future<bool> get wasForegroundPrompted async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_fgPromptedKey) ?? false;
  }

  static Future<bool> get wasBackgroundPrompted async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_bgPromptedKey) ?? false;
  }

  static Future<bool> ensureForegroundPermission() async {
    try {
      final perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.whileInUse ||
          perm == LocationPermission.always) {
        return true;
      }
      if (perm == LocationPermission.deniedForever) {
        return false;
      }
      final prefs = await SharedPreferences.getInstance();
      final prompted = prefs.getBool(_fgPromptedKey) ?? false;
      if (prompted) return false;
      await prefs.setBool(_fgPromptedKey, true);
      final result = await Geolocator.requestPermission();
      return result == LocationPermission.whileInUse ||
          result == LocationPermission.always;
    } catch (e, st) {
      _log.error('ensureForegroundPermission failed', e, st);
      return false;
    }
  }

  static Future<bool> ensureBackgroundPermission() async {
    try {
      final perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.always) return true;
      if (perm == LocationPermission.deniedForever) return false;

      final prefs = await SharedPreferences.getInstance();
      final prompted = prefs.getBool(_bgPromptedKey) ?? false;
      if (prompted) return false;
      await prefs.setBool(_bgPromptedKey, true);

      if (perm == LocationPermission.denied) {
        final fg = await Geolocator.requestPermission();
        if (fg == LocationPermission.denied ||
            fg == LocationPermission.deniedForever) {
          return false;
        }
      }

      final result = await Geolocator.requestPermission();
      return result == LocationPermission.always;
    } catch (e, st) {
      _log.error('ensureBackgroundPermission failed', e, st);
      return false;
    }
  }

  static Future<void> resetForegroundPrompted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_fgPromptedKey, false);
  }

  static Future<void> resetBackgroundPrompted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_bgPromptedKey, false);
  }
}
