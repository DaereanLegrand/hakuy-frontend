import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../shared/services/supabase_config.dart';
import '../models/track_point.dart';

// ── Tracking State ────────────────────────────────────────────────────────────
// [TRACK-001]
enum TrackingStatus { idle, active, paused }

// [TRACK-002]
class TrackingState {
  final TrackingStatus status;
  final List<TrackPoint> points;
  final double currentSpeedKmh;
  final double currentSlopePct;
  final double currentIntensity;   // 0.0 → 1.0
  final double distanceMeters;
  final Duration elapsed;
  final bool beastModeActive;
  final String? error;
  final bool saving;               // true while persisting ride

  const TrackingState({
    this.status         = TrackingStatus.idle,
    this.points         = const [],
    this.currentSpeedKmh = 0,
    this.currentSlopePct = 0,
    this.currentIntensity = 0,
    this.distanceMeters  = 0,
    this.elapsed         = Duration.zero,
    this.beastModeActive = false,
    this.error,
    this.saving = false,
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
    String? error,
    bool? saving,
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
        error:            error,
        saving:           saving           ?? this.saving,
      );
}

// ── Tracking Engine ───────────────────────────────────────────────────────────
// [TRACK-003]
class TrackingNotifier extends StateNotifier<TrackingState> {
  TrackingNotifier(this._ref) : super(const TrackingState());

  final Ref _ref;

  StreamSubscription<Position>? _positionSub;
  StreamSubscription<BarometerEvent>? _barometerSub;
  Timer? _timer;

  // Kalman filter state
  double _lat = 0, _lng = 0;
  final double _kalmanQ = 3;          // process noise
  final double _kalmanR = 10;         // measurement noise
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

  // Ride metadata
  DateTime? _startedAt;
  double _maxSpeedKmh = 0;
  double _elevationGainM = 0;
  double _lastElevationForGain = 0;

  // Batch buffer for trail_segments
  final List<TrackPoint> _pendingSegments = [];
  static const int _batchSize = 20;
  String? _currentRideId;

  // ── Permissions ───────────────────────────────────────────
  // [TRACK-004]
  Future<bool> _checkPermissions() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }

  // ── Start ─────────────────────────────────────────────────
  // [TRACK-005]
  Future<void> startTracking() async {
    if (!await _checkPermissions()) return;

    _startedAt = DateTime.now();
    _maxSpeedKmh = 0;
    _elevationGainM = 0;
    _lastElevationForGain = 0;
    _pendingSegments.clear();
    _currentRideId = null;

    state = state.copyWith(
      status: TrackingStatus.active,
      points: [],
      distanceMeters: 0,
      elapsed: Duration.zero,
      error: null,
      saving: false,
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
  // [TRACK-006]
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

    if (smoothSpeed > _maxSpeedKmh) _maxSpeedKmh = smoothSpeed;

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

    // Elevation gain (only positive changes)
    if (_currentAltitude > _lastElevationForGain) {
      _elevationGainM += _currentAltitude - _lastElevationForGain;
    }
    _lastElevationForGain = _currentAltitude;

    // ── Intensity score ────────────────────────────────────
    final speedNorm = (smoothSpeed / _beastSpeedThreshold).clamp(0.0, 1.0);
    final slopeNorm = (slope.abs() / _beastSlopeThreshold).clamp(0.0, 1.0);
    final intensity = (speedNorm * 0.6 + slopeNorm * 0.4).clamp(0.0, 1.0);

    // ── Beast Mode detection ───────────────────────────────
    final isBeast = smoothSpeed >= _beastSpeedThreshold ||
        slope.abs() >= _beastSlopeThreshold;
    if (isBeast != state.beastModeActive) {
      _ref.read(themeProvider.notifier).setBeastMode(isBeast);
      if (isBeast) _triggerBeastFeedback();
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

    // ── Batch trail_segments ───────────────────────────────
    _pendingSegments.add(point);
    if (_pendingSegments.length >= _batchSize && _currentRideId != null) {
      _flushSegmentBatch(_currentRideId!);
    }
  }

  // ── Beast Feedback ────────────────────────────────────────
  // [TRACK-007]
  void _triggerBeastFeedback() async {
    // NOTE: Haptics removed — can distract rider at high speed.
    // Re-enable here if a subtler feedback is designed later.
    //
    // TODO: Add audio asset (e.g. assets/audio/beast_mode.mp3)
    // final player = AudioPlayer();
    // await player.play(AssetSource('audio/beast_mode.mp3'));
  }

  // ── Flush segment batch to Supabase ─────────────────────
  // [TRACK-008]
  Future<void> _flushSegmentBatch(String rideId) async {
    if (_pendingSegments.isEmpty) return;
    final batch = List<TrackPoint>.from(_pendingSegments);
    _pendingSegments.clear();

    final expiresAt = DateTime.now().add(Duration(days: AppConstants.trailExpiryDays));
    final rows = batch.asMap().entries.map((e) {
      final i = e.key;
      final p = e.value;
      return {
        'ride_id': rideId,
        'segment_index': state.points.length - batch.length + i,
        'point': {
          'type': 'Point',
          'coordinates': [p.longitude, p.latitude],
        },
        'speed_kmh': p.speedKmh,
        'slope_pct': p.slopePct,
        'intensity': p.intensity,
        'recorded_at': p.timestamp.toIso8601String(),
        'expires_at': expiresAt.toIso8601String(),
      };
    }).toList();

    try {
      await SupabaseConfig.client.from('trail_segments').insert(rows);
    } catch (e) {
      if (kDebugMode) print('[Tracking] Batch insert error: $e');
      // Re-queue failed segments so they can be retried
      _pendingSegments.insertAll(0, batch);
    }
  }

  // ── Stop / Pause ──────────────────────────────────────────
  // [TRACK-009]
  void pauseTracking() =>
      state = state.copyWith(status: TrackingStatus.paused);

  // [TRACK-010]
  void resumeTracking() =>
      state = state.copyWith(status: TrackingStatus.active);

  // [TRACK-011]
  Future<void> stopTracking() async {
    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();

    // Save ride if we have points
    if (state.points.isNotEmpty) {
      state = state.copyWith(saving: true);
      await _persistRide();
    }

    _speedWindow.clear();
    _pendingSegments.clear();
    _ref.read(themeProvider.notifier).setBeastMode(false);
    state = state.copyWith(status: TrackingStatus.idle, saving: false);
  }

  // ── Persist ride to Supabase ─────────────────────────────
  // [TRACK-012]
  Future<void> _persistRide() async {
    final user = SupabaseConfig.currentUser;
    if (user == null || _startedAt == null) return;

    final endedAt = DateTime.now();
    final duration = endedAt.difference(_startedAt!);
    final expiresAt = endedAt.add(Duration(days: AppConstants.trailExpiryDays));

    // Build LineString GeoJSON for route
    final coordinates = state.points.map((p) => [p.longitude, p.latitude]).toList();

    final ridePayload = {
      'user_id': user.id,
      'route': {
        'type': 'LineString',
        'coordinates': coordinates,
      },
      'started_at': _startedAt!.toIso8601String(),
      'ended_at': endedAt.toIso8601String(),
      'distance_m': state.distanceMeters,
      'duration_s': duration.inSeconds,
      'is_public': false, // TODO: read from user profile preference
      'avg_speed_kmh': state.points.isEmpty
          ? 0
          : state.points.map((p) => p.speedKmh).reduce((a, b) => a + b) / state.points.length,
      'max_speed_kmh': _maxSpeedKmh,
      'elevation_gain_m': _elevationGainM,
      'status': 'casual',
      'beast_mode_triggered': state.beastModeActive || state.points.any((p) => p.intensity >= 1.0),
      'expires_at': expiresAt.toIso8601String(),
    };

    try {
      final res = await SupabaseConfig.client
          .from('rides')
          .insert(ridePayload)
          .select('id')
          .single();

      final rideId = res['id'] as String;
      _currentRideId = rideId;

      // Flush any remaining segments
      await _flushSegmentBatch(rideId);

      // Flush all remaining points as final batch
      final remaining = List<TrackPoint>.from(state.points);
      _pendingSegments.addAll(remaining);
      await _flushSegmentBatch(rideId);

      // Insert social feed event
      await _insertRideCompleteFeedEvent(rideId, state.distanceMeters);

      if (kDebugMode) print('[Tracking] Ride saved: $rideId');
    } catch (e) {
      if (kDebugMode) print('[Tracking] Ride save error: $e');
      state = state.copyWith(error: 'No se pudo guardar la ruta: $e');
    }
  }

  // ── Social Feed Event ────────────────────────────────────
  // [TRACK-013]
  Future<void> _insertRideCompleteFeedEvent(String rideId, double distanceM) async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return;

    try {
      await SupabaseConfig.client.from('social_feed').insert({
        'user_id': user.id,
        'type': 'ride_complete',
        'payload': {
          'ride_id': rideId,
          'distance_m': distanceM,
          'duration_s': state.elapsed.inSeconds,
        },
        'is_public': false, // TODO: respect user privacy setting
      });
    } catch (e) {
      if (kDebugMode) print('[Tracking] Feed insert error: $e');
    }
  }

  // ── Beast Mode Thresholds ─────────────────────────────────
  // [TRACK-014]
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
// [TRACK-015]
final trackingProvider =
    StateNotifierProvider<TrackingNotifier, TrackingState>(
  (ref) => TrackingNotifier(ref),
);
