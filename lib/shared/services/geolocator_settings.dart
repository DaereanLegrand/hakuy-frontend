import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

// [LIVE-002] Shared geolocator settings builder.
//
// On Android we force the LocationManager implementation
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
LocationSettings mapLocationSettings({
  required LocationAccuracy accuracy,
  int distanceFilter = 0,
  Duration? interval,
  Duration? timeLimit,
}) {
  if (defaultTargetPlatform == TargetPlatform.android) {
    return AndroidSettings(
      accuracy: accuracy,
      distanceFilter: distanceFilter,
      intervalDuration: interval,
      timeLimit: timeLimit,
      forceLocationManager: true,
    );
  }
  return LocationSettings(
    accuracy: accuracy,
    distanceFilter: distanceFilter,
    timeLimit: timeLimit,
  );
}
