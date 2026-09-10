import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/shared_prefs_keys.dart';
import '../../core/utils/app_logger.dart';
import 'geolocator_settings.dart';
import 'location_permission_service.dart';

final _log = AppLogger('LivePosition');

// [LIVE-001] Single app-wide live GPS source. Every map screen (home map,
// AlleyCat event map) consumes this provider instead of opening its own
// geolocator stream — one subscription for the whole app. Mock/emulator
// location providers (Waydroid) can starve extra concurrent streams, which is
// why a single shared stream guarantees every map gets the same fixes.
//
// Boot order: cached position (instant placeholder) → one-shot seed fix →
// continuous geolocator stream. On Android the stream uses the forced
// LocationManager path with an explicit 1 s interval ([LIVE-002]) — that keeps
// updates at Google-Maps cadence without ever popping the "Location Accuracy"
// system dialog.
class LivePositionNotifier extends Notifier<Position?> {
  StreamSubscription<Position>? _sub;
  bool _started = false;

  @override
  Position? build() {
    ref.onDispose(() {
      _sub?.cancel();
      _started = false;
    });
    _bootstrap();
    return null;
  }

  Future<void> _bootstrap() async {
    if (_started) return;
    _started = true;
    try {
      final granted =
          await LocationPermissionService.ensureForegroundPermission();
      if (!granted) return;
      await _restoreCached();
      final seed = await _oneShotFix();
      if (seed != null) _publish(seed);
      _sub = resilientPositionStream(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: AppConstants.livePositionDistanceFilterMeters,
        interval: const Duration(seconds: 1),
      ).listen(
        (pos) => _publish(pos),
        onError: (Object e, [StackTrace? st]) {
          _log.warn('live position stream error', e, st);
        },
      );
    } catch (e) {
      _log.warn('live position init failed', e);
    }
  }

  void _publish(Position pos) {
    state = pos;
    _log.debug('live position fix acc=${pos.accuracy}m '
        '${pos.latitude.toStringAsFixed(6)},'
        '${pos.longitude.toStringAsFixed(6)}');
    unawaited(_persist(pos));
  }

  Future<Position?> _oneShotFix() async {
    // Prefer the forced LocationManager path (no accuracy dialog); fall back to
    // the Fused path when it yields nothing (mock/emulator ROMs).
    for (final force in const [true, false]) {
      try {
        return await Geolocator.getCurrentPosition(
          locationSettings: mapLocationSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            timeLimit: Duration(
                seconds: AppConstants.livePositionFixTimeoutSeconds),
            forceLocationManager: force,
          ),
        );
      } catch (e) {
        _log.debug('live position one-shot fix failed '
            '(forceLocationManager=$force): $e');
      }
    }
    return null;
  }

  Future<void> _restoreCached() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(SharedPrefsKeys.cachedLat);
      final lng = prefs.getDouble(SharedPrefsKeys.cachedLng);
      if (lat != null && lng != null && state == null) {
        state = Position(
          latitude: lat,
          longitude: lng,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 0,
          speedAccuracy: 0,
        );
      }
    } catch (_) {}
  }

  Future<void> _persist(Position pos) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(SharedPrefsKeys.cachedLat, pos.latitude);
      await prefs.setDouble(SharedPrefsKeys.cachedLng, pos.longitude);
    } catch (_) {}
  }
}

/// App-wide live position (null until a permission fix or cache is available).
final livePositionProvider = NotifierProvider<LivePositionNotifier, Position?>(
  LivePositionNotifier.new,
);
