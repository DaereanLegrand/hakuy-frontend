import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/theme_provider.dart';
import '../models/track_point.dart';

// ── Tracking State ────────────────────────────────────────────────────────────
enum TrackingStatus { idle, active, paused }

class TrackingState {
  final TrackingStatus status;
  final List<TrackPoint> points;
  final double currentSpeedKmh;
  final double currentSlopePct;
  final double currentIntensity;   // 0.0 → 1.0
  final double distanceMeters;
  final Duration elapsed;
  final bool beastModeActive;

  const TrackingState({
    this.status         = TrackingStatus.idle,
    this.points         = const [],
    this.currentSpeedKmh = 0,
    this.currentSlopePct = 0,
    this.currentIntensity = 0,
    this.distanceMeters  = 0,
    this.elapsed         = Duration.zero,
    this.beastModeActive = false,
  });

  bool get isMoving => currentSpeedKmh >= AppConstants.minMovingSpeedKmh;

  TrackingState copyWith({
    TrackingStatus? status,
    List<TrackPoint>? points,
    double? currentSpeedKmh,
    double? currentSlopePct,
    double? currentIntensity,
    double? distanceMeters,
    Duration? elapsed,
    bool? beastModeActive,
  }) =>
      TrackingState(
        status:           status           ?? this.status,
        points:           points           ?? this.points,
        currentSpeedKmh:  currentSpeedKmh  ?? this.currentSpeedKmh,
        currentSlopePct:  currentSlopePct  ?? this.currentSlopePct,
        currentIntensity: currentIntensity ?? this.currentIntensity,
        distanceMeters:   distanceMeters   ?? this.distanceMeters,
        elapsed:          elapsed          ?? this.elapsed,
        beastModeActive:  beastModeActive  ?? this.beastModeActive,
      );
}

// ── Tracking Engine ───────────────────────────────────────────────────────────
class TrackingNotifier extends StateNotifier<TrackingState> {
  TrackingNotifier(this._ref) : super(const TrackingState());

  final Ref _ref;

  StreamSubscription<Position>? _positionSub;
  StreamSubscription<BarometerEvent>? _barometerSub;
  Timer? _timer;

  // Kalman filter state
  double _lat = 0, _lng = 0;
  double _kalmanQ = 3;          // process noise
  double _kalmanR = 10;         // measurement noise
  double _kalmanP = 1;
  double _kalmanK = 0;

  // Sliding window for speed smoothing (last 3 speeds)
  final List<double> _speedWindow = [];

  // Barometer
  double _lastAltitude = 0;
  double _currentAltitude = 0;

  // Beast mode thresholds (loaded from leaderboard, fallback to constants)
  double _beastSpeedThreshold = AppConstants.defaultBeastModeSpeedKmh;
  double _beastSlopeThreshold = AppConstants.defaultBeastModeSlopePct;

  // ── Permissions ───────────────────────────────────────────
  Future<bool> _checkPermissions() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }

  // ── Start ─────────────────────────────────────────────────
  Future<void> startTracking() async {
    if (!await _checkPermissions()) return;

    state = state.copyWith(
      status: TrackingStatus.active,
      points: [],
      distanceMeters: 0,
      elapsed: Duration.zero,
    );

    // GPS stream
    _positionSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,                    // min 5m between points
      ),
    ).listen(_onPosition);

    // Barometer stream for slope
    _barometerSub = barometerEventStream(samplingPeriod: SensorInterval.normalInterval)
        .listen((e) => _currentAltitude = e.pressure);

    // Elapsed timer
    final startTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.status == TrackingStatus.active) {
        state = state.copyWith(elapsed: DateTime.now().difference(startTime));
      }
    });
  }

  // ── Position Handler ──────────────────────────────────────
  void _onPosition(Position pos) {
    // ── Kalman Filter ──────────────────────────────────────
    _kalmanP += _kalmanQ;
    _kalmanK  = _kalmanP / (_kalmanP + _kalmanR);
    _lat      = _lat + _kalmanK * (pos.latitude  - _lat);
    _lng      = _lng + _kalmanK * (pos.longitude - _lng);
    _kalmanP  = (1 - _kalmanK) * _kalmanP;

    // ── Speed smoothing ────────────────────────────────────
    final rawSpeed = pos.speed * 3.6; // m/s → km/h
    _speedWindow.add(rawSpeed);
    if (_speedWindow.length > 3) _speedWindow.removeAt(0);
    final smoothSpeed = _speedWindow.reduce((a, b) => a + b) / _speedWindow.length;

    // ── Slope from barometer ───────────────────────────────
    double slope = 0;
    if (state.points.isNotEmpty && _lastAltitude != 0) {
      final lastPt = state.points.last;
      final dx = Geolocator.distanceBetween(
        lastPt.latitude, lastPt.longitude, _lat, _lng,
      );
      if (dx > 1) {
        final dh = _currentAltitude - _lastAltitude;
        slope = (dh / dx) * 100; // percentage
      }
    }
    _lastAltitude = _currentAltitude;

    // ── Intensity score ────────────────────────────────────
    final speedNorm = (smoothSpeed / _beastSpeedThreshold).clamp(0.0, 1.0);
    final slopeNorm = (slope.abs() / _beastSlopeThreshold).clamp(0.0, 1.0);
    final intensity = (speedNorm * 0.6 + slopeNorm * 0.4).clamp(0.0, 1.0);

    // ── Beast Mode detection ───────────────────────────────
    final isBeast = smoothSpeed >= _beastSpeedThreshold ||
        slope.abs() >= _beastSlopeThreshold;
    if (isBeast != state.beastModeActive) {
      _ref.read(themeProvider.notifier).setBeastMode(isBeast);
    }

    // ── Distance ───────────────────────────────────────────
    double newDist = state.distanceMeters;
    if (state.points.isNotEmpty) {
      final last = state.points.last;
      newDist += Geolocator.distanceBetween(
        last.latitude, last.longitude, _lat, _lng,
      );
    }

    final point = TrackPoint(
      latitude:  _lat,
      longitude: _lng,
      altitude:  _currentAltitude,
      speedKmh:  smoothSpeed,
      slopePct:  slope,
      intensity: intensity,
      timestamp: DateTime.now(),
    );

    final updated = [...state.points, point];
    state = state.copyWith(
      points:           updated,
      currentSpeedKmh:  smoothSpeed,
      currentSlopePct:  slope,
      currentIntensity: intensity,
      distanceMeters:   newDist,
      beastModeActive:  isBeast,
    );
  }

  // ── Stop / Pause ──────────────────────────────────────────
  void pauseTracking() =>
      state = state.copyWith(status: TrackingStatus.paused);

  void resumeTracking() =>
      state = state.copyWith(status: TrackingStatus.active);

  Future<void> stopTracking() async {
    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();
    _speedWindow.clear();
    _ref.read(themeProvider.notifier).setBeastMode(false);
    state = state.copyWith(status: TrackingStatus.idle);
  }

  // ── Beast Mode Thresholds ─────────────────────────────────
  void updateBeastThresholds(double speedKmh, double slopePct) {
    _beastSpeedThreshold = speedKmh;
    _beastSlopeThreshold = slopePct;
  }

  // ── Distance formatter ────────────────────────────────────
  static String formatDistance(double meters) {
    if (meters >= 1000) return '${(meters / 1000).toStringAsFixed(2)} km';
    return '${meters.toStringAsFixed(0)} m';
  }

  // ── Duration formatter ────────────────────────────────────
  static String formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  @override
  void dispose() {
    _positionSub?.cancel();
    _barometerSub?.cancel();
    _timer?.cancel();
    super.dispose();
  }
}

// ── Provider ──────────────────────────────────────────────────────────────────
final trackingProvider =
    StateNotifierProvider<TrackingNotifier, TrackingState>(
  (ref) => TrackingNotifier(ref),
);
