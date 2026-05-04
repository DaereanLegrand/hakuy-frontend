import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../shared/services/supabase_config.dart';
import '../../social/providers/social_feed_provider.dart';
import '../models/track_point.dart';

// ── Helper: speed entry with timestamp ──────────────────────────────────────────
class _SpeedEntry {
  final DateTime t;
  final double s;
  _SpeedEntry(this.t, this.s);
}

// ── Ride Summary Model ─────────────────────────────────────────────────────────
// [TRACK-000] Data class holding a completed ride's stats for the post-ride UI.
class RideSummary {
  final String rideId;
  final double distanceMeters;
  final int durationSeconds;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final double elevationGainM;
  final bool beastModeTriggered;
  final DateTime startedAt;
  final DateTime endedAt;

  const RideSummary({
    required this.rideId,
    required this.distanceMeters,
    required this.durationSeconds,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.elevationGainM,
    required this.beastModeTriggered,
    required this.startedAt,
    required this.endedAt,
  });
}

// ── Tracking State ────────────────────────────────────────────────────────────
// [TRACK-001]
enum TrackingStatus { idle, active, paused }

// [TRACK-002]
class TrackingState {
  final TrackingStatus status;
  final List<TrackPoint> points;
  final double currentSpeedKmh;
  final double currentSlopePct;
  final double currentIntensity;
  final double distanceMeters;
  final Duration elapsed;
  final bool beastModeActive;
  final String? error;
  final bool saving;
  final RideSummary? lastRide;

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
    this.lastRide,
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
    RideSummary? lastRide,
    bool clearLastRide = false,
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
        lastRide:         clearLastRide ? null : (lastRide ?? this.lastRide),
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
  bool _kalmanSeeded = false;
  final double _kalmanQ = 3;
  final double _kalmanR = 10;
  double _kalmanP = 1;
  double _kalmanK = 0;

  // Time-windowed speed (last 5 seconds)
  final List<_SpeedEntry> _speedTimeWindow = [];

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

    final user = SupabaseConfig.currentUser;
    if (user == null) return;

    _startedAt = DateTime.now();
    _maxSpeedKmh = 0;
    _elevationGainM = 0;
    _lastElevationForGain = 0;
    _pendingSegments.clear();
    _kalmanSeeded = false;
    _speedTimeWindow.clear();
    _lat = 0; _lng = 0;

    // Create ride row immediately for crash recovery
    try {
      final res = await SupabaseConfig.client
          .from('rides')
          .insert({
            'user_id': user.id,
            'started_at': _startedAt!.toIso8601String(),
            'is_public': false,
            'status': 'casual',
          })
          .select('id')
          .single();
      _currentRideId = res['id'] as String;
      if (kDebugMode) print('[Tracking] Ride created early: $_currentRideId');
    } catch (e) {
      if (kDebugMode) print('[Tracking] Failed to create ride early: $e');
      _currentRideId = null;
    }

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
        distanceFilter: 5,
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

    if (kDebugMode) print('[Tracking] GPS stream started');
  }

  // ── Position Handler ──────────────────────────────────────
  // [TRACK-006]
  void _onPosition(Position pos) {
    if (kDebugMode) {
      print('[Tracking] Raw GPS: lat=${pos.latitude.toStringAsFixed(6)} lng=${pos.longitude.toStringAsFixed(6)} '
          'speed=${(pos.speed * 3.6).toStringAsFixed(1)}km/h accuracy=${pos.accuracy}m');
    }

    // ── Kalman Filter ──────────────────────────────────────
    if (!_kalmanSeeded) {
      _lat = pos.latitude;
      _lng = pos.longitude;
      _kalmanSeeded = true;
      _kalmanP = 1;
      if (kDebugMode) print('[Tracking] Kalman seeded: lat=$_lat lng=$_lng');
    } else {
      _kalmanP += _kalmanQ;
      _kalmanK  = _kalmanP / (_kalmanP + _kalmanR);
      _lat      = _lat + _kalmanK * (pos.latitude  - _lat);
      _lng      = _lng + _kalmanK * (pos.longitude - _lng);
      _kalmanP  = (1 - _kalmanK) * _kalmanP;
    }

    if (kDebugMode) {
      print('[Tracking] Kalman filtered: lat=${_lat.toStringAsFixed(6)} lng=${_lng.toStringAsFixed(6)}');
    }

    // ── Speed: 5-second rolling average ────────────────────
    final now = DateTime.now();
    final rawSpeed = pos.speed * 3.6; // m/s -> km/h
    _speedTimeWindow.add(_SpeedEntry(now, rawSpeed));
    _speedTimeWindow.removeWhere((e) => now.difference(e.t).inSeconds > 5);
    final smoothSpeed = _speedTimeWindow.isEmpty
        ? rawSpeed
        : _speedTimeWindow.map((e) => e.s).reduce((a, b) => a + b) / _speedTimeWindow.length;

    if (kDebugMode) {
      print('[Tracking] Speed window: ${_speedTimeWindow.length} entries, smooth=$smoothSpeed');
    }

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
        slope = (dh / dx) * 100;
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
      final delta = Geolocator.distanceBetween(
        last.latitude, last.longitude, _lat, _lng,
      );
      newDist += delta;
      if (kDebugMode) {
        print('[Tracking] Distance delta=${delta.toStringAsFixed(1)}m total=${newDist.toStringAsFixed(1)}m');
      }
    }

    final point = TrackPoint(
      latitude:  _lat,
      longitude: _lng,
      altitude:  _currentAltitude,
      speedKmh:  smoothSpeed,
      slopePct:  slope,
      intensity: intensity,
      timestamp: now,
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
  void _triggerBeastFeedback() async {}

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
      if (kDebugMode) print('[Tracking] Flushed ${rows.length} segments for ride $rideId');
    } catch (e) {
      if (kDebugMode) print('[Tracking] Batch insert error: $e');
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
    if (kDebugMode) print('[Tracking] Stopping, points count=${state.points.length}');

    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();

    if (state.points.isNotEmpty) {
      state = state.copyWith(saving: true);
      await _persistRide();
    }

    _speedTimeWindow.clear();
    _pendingSegments.clear();
    _ref.read(themeProvider.notifier).setBeastMode(false);
    state = state.copyWith(
      status: TrackingStatus.idle,
      saving: false,
      lastRide: state.lastRide,
    );

    if (kDebugMode) print('[Tracking] Stopped, lastRide=${state.lastRide != null ? "present" : "null"}');
  }

  // ── Persist ride to Supabase ─────────────────────────────
  // [TRACK-012]
  Future<void> _persistRide() async {
    final user = SupabaseConfig.currentUser;
    if (user == null || _startedAt == null) {
      if (kDebugMode) print('[Tracking] _persistRide aborted: user=$user startedAt=$_startedAt');
      return;
    }

    final endedAt = DateTime.now();
    final duration = endedAt.difference(_startedAt!);
    final expiresAt = endedAt.add(Duration(days: AppConstants.trailExpiryDays));
    final avgSpeed = state.points.isEmpty
        ? 0.0
        : state.points.map((p) => p.speedKmh).reduce((a, b) => a + b) / state.points.length;
    final coordinates = state.points.map((p) => [p.longitude, p.latitude]).toList();

    if (kDebugMode) {
      print('[Tracking] _persistRide: dist=${state.distanceMeters}m dur=${duration.inSeconds}s '
          'avgSpeed=$avgSpeed maxSpeed=$_maxSpeedKmh elevation=$_elevationGainM '
          'points=${state.points.length} currentRideId=$_currentRideId');
    }

    final rideData = {
      'route': { 'type': 'LineString', 'coordinates': coordinates },
      'ended_at': endedAt.toIso8601String(),
      'distance_m': state.distanceMeters,
      'duration_s': duration.inSeconds,
      'avg_speed_kmh': avgSpeed,
      'max_speed_kmh': _maxSpeedKmh,
      'elevation_gain_m': _elevationGainM,
      'beast_mode_triggered': state.beastModeActive || state.points.any((p) => p.intensity >= 1.0),
      'expires_at': expiresAt.toIso8601String(),
    };

    try {
      if (_currentRideId != null) {
        await SupabaseConfig.client
            .from('rides')
            .update(rideData)
            .eq('id', _currentRideId!);
        if (kDebugMode) print('[Tracking] Ride updated: $_currentRideId');
      } else {
        final res = await SupabaseConfig.client
            .from('rides')
            .insert({
              ...rideData,
              'user_id': user.id,
              'started_at': _startedAt!.toIso8601String(),
              'is_public': false,
              'status': 'casual',
            })
            .select('id')
            .single();
        _currentRideId = res['id'] as String;
        if (kDebugMode) print('[Tracking] Ride inserted (fallback): $_currentRideId');
      }

      // Flush remaining segments
      await _flushSegmentBatch(_currentRideId!);
      final remaining = List<TrackPoint>.from(state.points);
      _pendingSegments.addAll(remaining);
      await _flushSegmentBatch(_currentRideId!);

      // Populate lastRide
      state = state.copyWith(lastRide: RideSummary(
        rideId: _currentRideId!,
        distanceMeters: state.distanceMeters,
        durationSeconds: duration.inSeconds,
        avgSpeedKmh: avgSpeed,
        maxSpeedKmh: _maxSpeedKmh,
        elevationGainM: _elevationGainM,
        beastModeTriggered: state.beastModeActive,
        startedAt: _startedAt!,
        endedAt: endedAt,
      ));

      if (kDebugMode) print('[Tracking] lastRide set: rideId=$_currentRideId');
    } catch (e) {
      if (kDebugMode) print('[Tracking] Ride save error: $e');
      state = state.copyWith(error: 'No se pudo guardar la ruta: $e');
    }
  }

  // ── Post-Ride Actions ─────────────────────────────────────
  // [TRACK-013] Publishes the ride: marks is_public=true, inserts feed, updates metadata.
  Future<void> makeRidePublic({String name = '', String description = ''}) async {
    final ride = state.lastRide;
    if (ride == null) return;

    if (kDebugMode) print('[Tracking] makeRidePublic: ${ride.rideId} name="$name" desc="$description"');

    state = state.copyWith(saving: true);
    try {
      await SupabaseConfig.client
          .from('rides')
          .update({'is_public': true, 'name': name, 'description': description})
          .eq('id', ride.rideId);

      await _ref.read(socialFeedProvider.notifier).insertRideFeedEvent(
        rideId: ride.rideId,
        distanceM: ride.distanceMeters,
        durationS: ride.durationSeconds,
        isPublic: true,
      );

      state = state.copyWith(saving: false, clearLastRide: true);
      if (kDebugMode) print('[Tracking] Ride published successfully');
    } catch (e) {
      if (kDebugMode) print('[Tracking] makeRidePublic error: $e');
      state = state.copyWith(saving: false, error: 'No se pudo publicar la ruta: $e');
    }
  }

  // [TRACK-014] Keeps the ride private, updates metadata.
  Future<void> saveRidePrivate({String name = '', String description = ''}) async {
    final ride = state.lastRide;
    if (ride == null) {
      state = state.copyWith(clearLastRide: true);
      return;
    }

    if (kDebugMode) print('[Tracking] saveRidePrivate: ${ride.rideId} name="$name" desc="$description"');

    state = state.copyWith(saving: true);
    try {
      await SupabaseConfig.client
          .from('rides')
          .update({'name': name, 'description': description})
          .eq('id', ride.rideId);

      state = state.copyWith(saving: false, clearLastRide: true);
      if (kDebugMode) print('[Tracking] Ride saved privately');
    } catch (e) {
      if (kDebugMode) print('[Tracking] saveRidePrivate error: $e');
      state = state.copyWith(saving: false, error: 'No se pudo guardar la ruta: $e');
    }
  }

  // [TRACK-015] Discards the ride: deletes from DB (cascades trail_segments).
  Future<void> discardRide() async {
    final ride = state.lastRide;
    if (ride == null) return;

    if (kDebugMode) print('[Tracking] discardRide: ${ride.rideId}');

    state = state.copyWith(saving: true);
    try {
      await SupabaseConfig.client
          .from('rides')
          .delete()
          .eq('id', ride.rideId);

      state = state.copyWith(saving: false, clearLastRide: true);
      if (kDebugMode) print('[Tracking] Ride discarded');
    } catch (e) {
      if (kDebugMode) print('[Tracking] discardRide error: $e');
      state = state.copyWith(saving: false, error: 'No se pudo descartar la ruta: $e');
    }
  }

  // ── Crash Recovery ────────────────────────────────────────
  // [TRACK-016] Resumes a ride that was in progress (app crashed / was killed).
  Future<bool> resumeRide(String rideId) async {
    if (!await _checkPermissions()) return false;

    if (kDebugMode) print('[Tracking] Resuming ride: $rideId');

    try {
      // Get ride info
      final rideRes = await SupabaseConfig.client
          .from('rides')
          .select('started_at, max_speed_kmh, elevation_gain_m')
          .eq('id', rideId)
          .single();

      _startedAt = DateTime.parse(rideRes['started_at'] as String);
      _maxSpeedKmh = (rideRes['max_speed_kmh'] as num?)?.toDouble() ?? 0;
      _elevationGainM = (rideRes['elevation_gain_m'] as num?)?.toDouble() ?? 0;
      _currentRideId = rideId;
      _pendingSegments.clear();
      _kalmanSeeded = false;
      _speedTimeWindow.clear();

      // Load segments to compute distance and get last position
      final segments = await SupabaseConfig.client
          .from('trail_segments')
          .select('point, speed_kmh')
          .eq('ride_id', rideId)
          .order('segment_index');

      double totalDist = 0;
      List<double>? prevCoords;
      double maxSpeed = _maxSpeedKmh;

      for (final seg in (segments as List<dynamic>? ?? [])) {
        final pointJson = (seg as Map<String, dynamic>)['point'] as Map<String, dynamic>?;
        final coords = (pointJson?['coordinates'] as List<dynamic>?)?.cast<num>();
        if (coords == null || coords.length < 2) continue;

        final lat = coords[1].toDouble();
        final lng = coords[0].toDouble();
        final speed = (seg['speed_kmh'] as num?)?.toDouble() ?? 0;

        if (prevCoords != null) {
          totalDist += Geolocator.distanceBetween(
            prevCoords[1].toDouble(), prevCoords[0].toDouble(),
            lat, lng,
          );
        }
        prevCoords = [lng, lat];
        if (speed > maxSpeed) maxSpeed = speed;

        // Seed Kalman with last position
        _lat = lat;
        _lng = lng;
      }

      _kalmanSeeded = segments.isNotEmpty;
      _maxSpeedKmh = maxSpeed;

      state = state.copyWith(
        status: TrackingStatus.active,
        points: [],
        distanceMeters: totalDist,
        elapsed: DateTime.now().difference(_startedAt!),
        error: null,
        saving: false,
      );

      // Start GPS stream
      _positionSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
          distanceFilter: 5,
        ),
      ).listen(_onPosition);

      _barometerSub = barometerEventStream(samplingPeriod: SensorInterval.normalInterval)
          .listen((e) => _currentAltitude = e.pressure);

      final startTime = DateTime.now();
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (state.status == TrackingStatus.active) {
          state = state.copyWith(elapsed: DateTime.now().difference(startTime));
        }
      });

      if (kDebugMode) print('[Tracking] Ride resumed: dist=$totalDist elapsed=${state.elapsed}');
      return true;
    } catch (e) {
      if (kDebugMode) print('[Tracking] Resume ride error: $e');
      return false;
    }
  }

  // [TRACK-017] Checks for an active (in-progress) ride for the current user.
  static Future<String?> checkForActiveRide() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return null;

    try {
      final res = await SupabaseConfig.client
          .from('rides')
          .select('id')
          .eq('user_id', user.id)
          .filter('ended_at', 'is', null)
          .order('started_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (res != null) {
        final id = res['id'] as String?;
        if (kDebugMode) print('[Tracking] Found active ride: $id');
        return id;
      }
      return null;
    } catch (e) {
      if (kDebugMode) print('[Tracking] checkForActiveRide error: $e');
      return null;
    }
  }

  // ── Beast Mode Thresholds ─────────────────────────────────
  // [TRACK-018]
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
// [TRACK-019]
final trackingProvider =
    StateNotifierProvider<TrackingNotifier, TrackingState>(
  (ref) => TrackingNotifier(ref),
);

// [TRACK-020] Holds a pending recovery ride ID between splash and map screens.
final pendingRecoveryRideIdProvider = StateProvider<String?>((ref) => null);
