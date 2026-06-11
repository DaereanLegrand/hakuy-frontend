import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracelet/tracelet.dart' as tl;

import '../../core/constants/shared_prefs_keys.dart';

abstract final class LocationPermissionService {
  static const _fgPromptedKey = SharedPrefsKeys.locationFgPrompted;
  static const _bgPromptedKey = SharedPrefsKeys.locationBgPrompted;

  static Future<bool> get hasPermission async {
    final status = await tl.Tracelet.getLocationAuthorization();
    return status == tl.AuthorizationStatus.whenInUse ||
        status == tl.AuthorizationStatus.always;
  }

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
      final status = await tl.Tracelet.requestLocationAuthorization();
      if (status == tl.AuthorizationStatus.whenInUse ||
          status == tl.AuthorizationStatus.always) {
        return true;
      }
      final prefs = await SharedPreferences.getInstance();
      final prompted = prefs.getBool(_fgPromptedKey) ?? false;
      if (prompted) return false;
      await prefs.setBool(_fgPromptedKey, true);
      final retry = await tl.Tracelet.requestLocationAuthorization();
      return retry == tl.AuthorizationStatus.whenInUse ||
          retry == tl.AuthorizationStatus.always;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> ensureBackgroundPermission() async {
    try {
      final status = await tl.Tracelet.requestLocationAuthorization();
      if (status == tl.AuthorizationStatus.always) return true;
      final prefs = await SharedPreferences.getInstance();
      final prompted = prefs.getBool(_bgPromptedKey) ?? false;
      if (prompted) return false;
      await prefs.setBool(_bgPromptedKey, true);
      final retry = await tl.Tracelet.requestLocationAuthorization();
      return retry == tl.AuthorizationStatus.always;
    } catch (_) {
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
