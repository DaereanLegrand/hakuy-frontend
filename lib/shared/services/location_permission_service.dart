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

  // [S-CQ-012] Pure decision helper: whether the background upgrade should be
  // requested once. The tracking caller (MapScreen._handleStartTracking) gates
  // on foreground permission first, so this never re-requests foreground.
  // On Android 11+ the OS never grants ACCESS_BACKGROUND_LOCATION via the
  // runtime dialog, so a single request can only yield whileInUse; the caller
  // then redirects to Settings. deniedForever and prior prompts short-circuit.
  static bool shouldRequestBackground(
    LocationPermission current,
    bool alreadyPrompted,
  ) {
    if (current == LocationPermission.always) return false;
    if (current == LocationPermission.deniedForever) return false;
    if (alreadyPrompted) return false;
    return true;
  }

  static Future<bool> ensureBackgroundPermission() async {
    try {
      final perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.always) return true;

      final prompted = await wasBackgroundPrompted;
      if (!shouldRequestBackground(perm, prompted)) return false;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_bgPromptedKey, true);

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
