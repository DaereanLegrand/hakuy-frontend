import 'dart:io' show Platform;
import 'package:flutter/services.dart';

final class IosLocationService {
  static const _channel = MethodChannel('com.qallariy.juega/location');

  static bool get isSupported => Platform.isIOS;

  static Future<void> start() async {
    await _channel.invokeMethod('start');
  }

  static Future<void> stop() async {
    await _channel.invokeMethod('stop');
  }

  // [S-TRK-004] MethodChannel has no built-in timeout — if the native side
  // hangs (deadlock, crash in callback queue), the Future never completes.
  // Adding a 5-second timeout ensures the guard flag resets on failure.
  static Future<List<IosLocationPoint>> getPositions() async {
    final result = await _channel
        .invokeMethod('getPositions')
        .timeout(const Duration(seconds: 5));
    if (result == null) return [];
    final list = result as List<dynamic>;
    return list
        .map((e) => IosLocationPoint.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  // [TRACK-030] Returns positions from the persisted file WITHOUT clearing
  // the in-memory buffer. Called before start() during crash recovery.
  static Future<List<IosLocationPoint>> getRecoveryPositions() async {
    final result = await _channel.invokeMethod('getRecoveryPositions');
    if (result == null) return [];
    final list = result as List<dynamic>;
    return list
        .map((e) => IosLocationPoint.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  // [TRACK-030] Single atomic stop + drain + clear — replaces separate
  // stop() + getPositions() calls to eliminate the data-loss window.
  static Future<List<IosLocationPoint>> stopAndGetPositions() async {
    final result = await _channel.invokeMethod('stopAndGetPositions');
    if (result == null) return [];
    final list = result as List<dynamic>;
    return list
        .map((e) => IosLocationPoint.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> clear() async {
    await _channel.invokeMethod('clear');
  }
}

final class IosLocationPoint {
  final double lat;
  final double lng;
  final double speed;
  final double accuracy;
  final double altitude;
  final int timestampMs;

  IosLocationPoint({
    required this.lat,
    required this.lng,
    required this.speed,
    required this.accuracy,
    required this.altitude,
    required this.timestampMs,
  });

  factory IosLocationPoint.fromMap(Map<String, dynamic> map) {
    return IosLocationPoint(
      lat: (map['lat'] as num).toDouble(),
      lng: (map['lng'] as num).toDouble(),
      speed: (map['speed'] as num).toDouble(),
      accuracy: (map['accuracy'] as num).toDouble(),
      altitude: (map['altitude'] as num).toDouble(),
      timestampMs: (map['timestamp'] as num).toInt(),
    );
  }
}
