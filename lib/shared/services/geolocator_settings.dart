import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/utils/app_logger.dart';

final _log = AppLogger('GeoStream');

// [LIVE-002] Shared geolocator settings builder.
//
// On Android the default is to force the LocationManager implementation
// (`AndroidSettings.forceLocationManager`) instead of the Fused
// LocationProvider. Reasons:
//  * Fused runs a resolvable `checkLocationSettings` before EVERY request; when
//    "Google Location Accuracy" is off this pops the OS "turn on Location
//    Accuracy" dialog on each call (see Baseflow/flutter-geolocator#1210).
//    LocationManager requests providers directly and never shows that dialog —
//    location accuracy stays the user's own Settings choice, we just stop
//    nagging them.
//  * Passing an explicit `intervalDuration` also removes the plugin's silent
//    5-second minimum (`LocationOptions` defaults `timeInterval` to 5000),
//    giving Google-Maps-like update cadence.
//
// NOTE: LocationManager picks the platform `fused` provider on Android 12+
// whenever it is present, and on some mock/emulator ROMs (Waydroid) that
// provider is fed only through GMS and never delivers to LocationManager — the
// stream stays silent. [resilientPositionStream] handles that by falling back
// to the Fused path when the forced path produces no fix.
LocationSettings mapLocationSettings({
  required LocationAccuracy accuracy,
  int distanceFilter = 0,
  Duration? interval,
  Duration? timeLimit,
  bool forceLocationManager = true,
}) {
  if (defaultTargetPlatform == TargetPlatform.android) {
    return AndroidSettings(
      accuracy: accuracy,
      distanceFilter: distanceFilter,
      intervalDuration: interval,
      timeLimit: timeLimit,
      forceLocationManager: forceLocationManager,
    );
  }
  return LocationSettings(
    accuracy: accuracy,
    distanceFilter: distanceFilter,
    timeLimit: timeLimit,
  );
}

// [LIVE-003] Resilient position stream shared by the app-wide live position and
// the recording engine.
//
// On Android it first tries the forced LocationManager path (no accuracy
// dialog). If that path produces no fix within [fallbackAfter] — or errors —
// it silently switches to the Fused path (what Google Maps uses) and keeps
// retrying, so a mock/emulator ROM whose platform `fused` provider is dead to
// LocationManager still gets positions. On every other platform it is a plain
// `Geolocator.getPositionStream`.
//
// Emits a single merged stream; cancelling the returned subscription tears
// down whichever underlying subscription is active.
Stream<Position> resilientPositionStream({
  required LocationAccuracy accuracy,
  int distanceFilter = 0,
  Duration? interval,
  Duration? timeLimit,
  Duration fallbackAfter = const Duration(seconds: 8),
}) {
  if (defaultTargetPlatform != TargetPlatform.android) {
    return Geolocator.getPositionStream(
      locationSettings: mapLocationSettings(
        accuracy: accuracy,
        distanceFilter: distanceFilter,
        interval: interval,
        timeLimit: timeLimit,
      ),
    );
  }

  final controller = StreamController<Position>();
  StreamSubscription<Position>? sub;
  Timer? watchdog;
  var forceLocationManager = true;
  var closed = false;

  void stop() {
    sub?.cancel();
    sub = null;
    watchdog?.cancel();
    watchdog = null;
  }

  void subscribe() {
    if (closed || sub != null) return;
    _log.debug('positionStream: subscribing '
        'forceLocationManager=$forceLocationManager');
    try {
      sub = Geolocator.getPositionStream(
        locationSettings: mapLocationSettings(
          accuracy: accuracy,
          distanceFilter: distanceFilter,
          interval: interval,
          timeLimit: timeLimit,
          forceLocationManager: forceLocationManager,
        ),
      ).listen(
        (pos) {
          // A real fix arrived — this path is healthy; drop the watchdog.
          watchdog?.cancel();
          watchdog = null;
          if (!controller.isClosed) controller.add(pos);
        },
        onError: (Object e, [StackTrace? st]) {
          if (closed) return;
          _log.warn(
              'positionStream error '
              '(forceLocationManager=$forceLocationManager)',
              e,
              st);
          stop();
          if (forceLocationManager) {
            // LocationManager is misbehaving — switch to the Fused path.
            forceLocationManager = false;
            subscribe();
          } else {
            // Transient service error — retry the same path shortly.
            watchdog = Timer(const Duration(seconds: 2), subscribe);
          }
        },
      );
    } catch (e, st) {
      _log.warn(
          'positionStream subscribe failed '
          '(forceLocationManager=$forceLocationManager)',
          e,
          st);
      stop();
      forceLocationManager = !forceLocationManager;
      watchdog = Timer(const Duration(seconds: 2), subscribe);
      return;
    }
    // If this attempt is silent (no fix, no error), flip implementation.
    watchdog = Timer(fallbackAfter, () {
      if (closed) return;
      _log.info('positionStream: no fix after ${fallbackAfter.inSeconds}s — '
          'switching implementation '
          '(forceLocationManager=$forceLocationManager → '
          '${!forceLocationManager})');
      stop();
      forceLocationManager = !forceLocationManager;
      subscribe();
    });
  }

  controller.onListen = subscribe;
  controller.onCancel = () async {
    closed = true;
    stop();
  };
  return controller.stream;
}
