import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image/image.dart' as img;
import 'package:sensors_plus/sensors_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tracelet/tracelet.dart' as tl;
import 'package:uuid/uuid.dart';

import 'package:juega/core/constants/supabase_schema.dart';
import 'package:juega/core/constants/shared_prefs_keys.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/ride_summary.dart';
import '../../../shared/models/speed_entry.dart';
import '../../../shared/models/track_point.dart';
import '../../../shared/services/supabase_config.dart';
import '../../social/providers/social_feed_provider.dart';

final _log = AppLogger('Tracking');

// [TRACK-004] TrackingStatus — idle | active | paused lifecycle states.
enum TrackingStatus { idle, active, paused }

// [TRACK-005] TrackingState — immutable state model holding all tracking runtime data: points, speed, slope, intensity, distance, altitude, elapsed, beast mode, lastRide.
class TrackingState {
  final TrackingStatus status;
  final List<TrackPoint> points;
  final double currentSpeedKmh;
  final double currentSlopePct;
  final double currentIntensity;
  final double distanceMeters;
  final double currentAltitude;
  final Duration elapsed;
  final bool beastModeActive;
  final RideSummary? lastRide;

  const TrackingState({
    this.status         = TrackingStatus.idle,
    this.points         = const [],
    this.currentSpeedKmh = 0,
    this.currentSlopePct = 0,
    this.currentIntensity = 0,
    this.distanceMeters  = 0,
    this.currentAltitude = 0,
    this.elapsed         = Duration.zero,
    this.beastModeActive = false,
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
    double? currentAltitude,
    Duration? elapsed,
    bool? beastModeActive,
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
        currentAltitude:  currentAltitude  ?? this.currentAltitude,
        elapsed:          elapsed          ?? this.elapsed,
        beastModeActive:  beastModeActive  ?? this.beastModeActive,
        lastRide:         clearLastRide ? null : (lastRide ?? this.lastRide),
      );
}

// [TRACK-006] TrackingNotifier — AsyncNotifier managing GPS+barometer streams, Kalman filtering, speed smoothing, beast mode detection, ride persistence (save/publish/discard), and photo upload.
// [TRACK-007] — removed (retired, do not reuse)
class TrackingNotifier extends AsyncNotifier<TrackingState> {
  @override
  Future<TrackingState> build() async {
    // One-time Tracelet initialization (only first call configures native SDK)
    await tl.Tracelet.ready(tl.Config.highAccuracy().copyWith(
      geo: tl.GeoConfig(
        desiredAccuracy: tl.DesiredAccuracy.high,
        distanceFilter: AppConstants.minDistanceFilterMeters.toDouble(),
        filter: const tl.LocationFilter(useKalmanFilter: true),
      ),
      ios: tl.IosConfig(
        activityType: tl.LocationActivityType.fitness,
        showsBackgroundLocationIndicator: true,
        pausesLocationUpdatesAutomatically: false,
        locationAuthorizationRequest: tl.LocationAuthorizationRequest.always,
        preventSuspend: true,
      ),
      motion: const tl.MotionConfig(
        disableMotionActivityUpdates: true,
      ),
      app: tl.AppConfig(
        stopOnTerminate: false,
        startOnBoot: false,
      ),
      persistence: tl.PersistenceConfig(
        maxDaysToPersist: 7,
        maxRecordsToPersist: 5000,
      ),
      logger: tl.LoggerConfig(
        debug: true,
        logLevel: tl.LogLevel.verbose,
      ),
    ));
    _log.info('build() — Tracelet ready');

    // Subscribe once and keep alive across ride start/stop cycles
    _traceletSub = tl.Tracelet.onLocation((tl.Location loc) {
      final current = state.valueOrNull;
      if (current == null || current.status != TrackingStatus.active) {
        _log.info('onLocation skipped — status not active');
        return;
      }
      _log.info('onLocation: lat=${loc.coords.latitude.toStringAsFixed(6)} '
          'lng=${loc.coords.longitude.toStringAsFixed(6)} '
          'speed=${(loc.coords.speed * 3.6).toStringAsFixed(1)}km/h '
          'accuracy=${loc.coords.accuracy}m isMoving=${loc.isMoving}');
      _processRawPosition(
        loc.coords.latitude,
        loc.coords.longitude,
        loc.coords.speed,
        loc.coords.accuracy,
        DateTime.tryParse(loc.timestamp) ?? DateTime.now(),
      );
    });

    ref.onDispose(() {
      _log.info('build() — dispose');
      _traceletSub?.cancel();
      _barometerSub?.cancel();
      _timer?.cancel();
      _emitTimer?.cancel();
    });
    return const TrackingState();
  }

  StreamSubscription<BarometerEvent>? _barometerSub;
  StreamSubscription<tl.Location>? _traceletSub;
  Timer? _timer;

  // Time-windowed speed (last 5 seconds)
  final List<SpeedEntry> _speedTimeWindow = [];

  // Barometer
  double _lastAltitude = 0;
  double _currentAltitude = 0;

  // Beast mode thresholds
  double _beastSpeedThreshold = AppConstants.defaultBeastModeSpeedKmh;
  double _beastSlopeThreshold = AppConstants.defaultBeastModeSlopePct;

  // Ride metadata (in-memory only until save)
  DateTime? _startedAt;
  DateTime? _lastResumeTime;
  Duration _accumulatedElapsed = Duration.zero;
  double _maxSpeedKmh = 0;
  double _elevationGainM = 0;
  double _lastElevationForGain = 0;
  bool _elevationSeeded = false;
  bool _beastModeEverTriggered = false;

  // [OPT-012] Mutable point buffer — O(1) append per GPS tick, periodic snapshot to state
  final List<TrackPoint> _pointBuffer = [];
  Timer? _emitTimer;
  static const Duration _emitInterval = Duration(seconds: 5);
  static const int _emitThreshold = 50;

  // [TRACK-008] startTracking — escalates location permission to .always (required for iOS background GPS), resets ride state, starts Tracelet GPS, barometer, elapsed timer.
  Future<void> startTracking() async {
    _log.sync('startTracking() entry');

    // Require .always permission for iOS background location
    var perm = await tl.Tracelet.getLocationAuthorization();
    _log.info('startTracking() — current authorization: $perm');
    if (perm == tl.AuthorizationStatus.notDetermined ||
        perm == tl.AuthorizationStatus.denied) {
      _log.sync('startTracking() — requesting location authorization');
      perm = await tl.Tracelet.requestLocationAuthorization();
      _log.info('startTracking() — after request: $perm');
    }
    if (perm == tl.AuthorizationStatus.whenInUse) {
      _log.sync('startTracking() — escalating from whenInUse to always');
      perm = await tl.Tracelet.requestLocationAuthorization();
      _log.info('startTracking() — after escalation: $perm');
    }
    if (perm != tl.AuthorizationStatus.always) {
      _log.sync('startTracking() blocked — no .always permission, got $perm');
      return;
    }
    _log.sync('startTracking() — .always granted OK');

    // Guard against duplicate calls
    await _barometerSub?.cancel();
    _timer?.cancel();

    _startedAt = DateTime.now();
    _lastResumeTime = DateTime.now();
    _accumulatedElapsed = Duration.zero;
    _maxSpeedKmh = 0;
    _elevationGainM = 0;
    _lastElevationForGain = 0;
    _elevationSeeded = false;
    _beastModeEverTriggered = false;
    _speedTimeWindow.clear();
    _pointBuffer.clear();

    // Mark in-progress locally
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SharedPrefsKeys.trackingInProgress, true);
    await prefs.setString(SharedPrefsKeys.trackingStartedAt, _startedAt!.toIso8601String());
    _log.sync('startTracking() — prefs written, about to update state');

    state = AsyncData(const TrackingState(
      status: TrackingStatus.active,
    ));

    try {
      _log.sync('startTracking() — starting Tracelet');
      await tl.Tracelet.start();
      _log.sync('startTracking() — Tracelet started');

      // Barometer — wrapped defensively; non-fatal if it fails
      try {
        _barometerSub = barometerEventStream(samplingPeriod: SensorInterval.normalInterval)
            .listen(
              (e) {
                _currentAltitude = _pressureToAltitude(e.pressure);
                _log.info('Barometer: ${e.pressure.toStringAsFixed(1)} hPa → ${_currentAltitude.toStringAsFixed(1)} m');
              },
              onError: (e) {
                _log.warn('Barometer stream error (altitude disabled): $e');
              },
            );
        _log.sync('startTracking() — barometer stream started');
      } catch (baroError) {
        _log.warn('Barometer init failed (altitude disabled): $baroError');
        _barometerSub = null;
      }

      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        final current = state.valueOrNull;
        if (current != null && current.status == TrackingStatus.active && _lastResumeTime != null) {
          state = AsyncData(current.copyWith(
            elapsed: _accumulatedElapsed + DateTime.now().difference(_lastResumeTime!),
          ));
        }
      });

      // Start background service to keep Dart isolate alive when locked
      try {
        await FlutterBackgroundService().startService();
        _log.sync('startTracking() — background service started');
      } catch (e) {
        _log.warn('Background service start failed (tracking continues): $e');
      }

      _startEmitTimer();
      _log.sync('startTracking() — all streams started successfully');
    } catch (e) {
      _log.error('Failed to start streams: $e');
      state = AsyncData(const TrackingState(status: TrackingStatus.idle));
      _log.sync('startTracking() — CAUGHT ERROR, returning to idle');
    }
  }

  // Debug counter for tracking rapid position batch arrivals
  int _processedCount = 0;

  void _processRawPosition(
    double latitude, double longitude, double speedMs, double accuracy,
    DateTime timestamp,
  ) {
    _processedCount++;
    final prevState = state.valueOrNull;
    if (prevState == null) {
      _log.warn('_processRawPosition#$_processedCount — state is null, dropping');
      return;
    }
    if (_processedCount % 100 == 0) {
      _log.info('_processRawPosition#$_processedCount — buffer=${_pointBuffer.length} '
          'dist=${prevState.distanceMeters.toStringAsFixed(0)}m '
          'speed=${prevState.currentSpeedKmh.toStringAsFixed(1)}km/h');
    }

    // Tracelet's EKF already smoothed these coordinates — use directly

    // 5-second rolling speed
    final rawSpeed = speedMs * 3.6;
    _speedTimeWindow.add(SpeedEntry(timestamp: timestamp, speed: rawSpeed));
    _speedTimeWindow.removeWhere((e) => timestamp.difference(e.timestamp).inSeconds > 5);
    final smoothSpeed = _speedTimeWindow.isEmpty
        ? rawSpeed
        : _speedTimeWindow.map((e) => e.speed).reduce((a, b) => a + b) / _speedTimeWindow.length;

    _log.info('Speed window: ${_speedTimeWindow.length} entries, smooth=$smoothSpeed');
    if (smoothSpeed > _maxSpeedKmh) _maxSpeedKmh = smoothSpeed;

    // Slope from barometer — use _pointBuffer instead of prevState.points
    double slope = 0;
    if (_pointBuffer.isNotEmpty && _lastAltitude != 0) {
      final lastPt = _pointBuffer.last;
      final dx = Geolocator.distanceBetween(lastPt.latitude, lastPt.longitude, latitude, longitude);
      if (dx > 1) {
        final dh = _currentAltitude - _lastAltitude;
        slope = (dh / dx) * 100;
      }
    }
    _lastAltitude = _currentAltitude;

    if (!_elevationSeeded && _currentAltitude != 0) {
      _lastElevationForGain = _currentAltitude;
      _elevationSeeded = true;
    } else if (_currentAltitude > _lastElevationForGain) {
      _elevationGainM += _currentAltitude - _lastElevationForGain;
    }
    _lastElevationForGain = _currentAltitude;

    final speedNorm = (smoothSpeed / _beastSpeedThreshold).clamp(0.0, 1.0);
    final slopeNorm = (slope.abs() / _beastSlopeThreshold).clamp(0.0, 1.0);
    final intensity = (speedNorm * 0.6 + slopeNorm * 0.4).clamp(0.0, 1.0);

    final isBeast = smoothSpeed >= _beastSpeedThreshold || slope.abs() >= _beastSlopeThreshold;
    if (isBeast && !_beastModeEverTriggered) {
      _beastModeEverTriggered = true;
    }
    if (isBeast != prevState.beastModeActive) {
      ref.read(themeProvider.notifier).setBeastMode(isBeast);
    }

    // Distance delta — use _pointBuffer for accurate last-point reference
    double newDist = prevState.distanceMeters;
    if (_pointBuffer.isNotEmpty) {
      final last = _pointBuffer.last;
      final delta = Geolocator.distanceBetween(last.latitude, last.longitude, latitude, longitude);
      newDist += delta;
      _log.info('Distance delta=${delta.toStringAsFixed(1)}m total=${newDist.toStringAsFixed(1)}m');
    }

    final point = TrackPoint(
      latitude: latitude, longitude: longitude, altitude: _currentAltitude,
      speedKmh: smoothSpeed, slopePct: slope, intensity: intensity, timestamp: timestamp,
    );

    _pointBuffer.add(point);

    // [OPT-012] Live stats update every tick — points unchanged (keep last snapshot)
    state = AsyncData(prevState.copyWith(
      currentSpeedKmh: smoothSpeed, currentSlopePct: slope,
      currentIntensity: intensity, distanceMeters: newDist,
      currentAltitude: _currentAltitude,
      beastModeActive: isBeast,
    ));

    // [OPT-012] Snapshot points to state on threshold
    if (_pointBuffer.length % _emitThreshold == 0) {
      _emitState();
    }
  }

  // [OPT-012] _emitState — snapshots _pointBuffer into state.points. Called periodically (5s timer), on threshold (50 points), on pause, and on stop.
  void _emitState() {
    if (_pointBuffer.isEmpty) return;
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(
      points: List.unmodifiable(_pointBuffer),
    ));
  }

  // [OPT-012] _startEmitTimer — starts the periodic timer for batched point snapshots.
  void _startEmitTimer() {
    _emitTimer?.cancel();
    _emitTimer = Timer.periodic(_emitInterval, (_) => _emitState());
  }

  // [TRACK-010] pauseTracking / resumeTracking — toggles status between active and paused. Accumulates elapsed correctly by tracking _accumulatedElapsed and _lastResumeTime.
  void pauseTracking() {
    final current = state.valueOrNull;
    if (current == null) return;
    _emitTimer?.cancel();
    _emitTimer = null;
    _emitState();
    _accumulatedElapsed = current.elapsed;
    state = AsyncData(current.copyWith(status: TrackingStatus.paused));
  }
  void resumeTracking() {
    _lastResumeTime = DateTime.now();
    final current = state.valueOrNull;
    if (current == null) return;
    _startEmitTimer();
    state = AsyncData(current.copyWith(status: TrackingStatus.active));
  }

  // [TRACK-011] stopTracking — stops Tracelet (drains any remaining positions), computes RideSummary from _pointBuffer, disables Beast Mode, clears tracking_in_progress pref.
  Future<void> stopTracking() async {
    _log.info('stopTracking() entry — _pointBuffer has ${_pointBuffer.length} points');

    // Stop Tracelet first — this flushes native buffer to the Dart stream
    // so any positions recorded while the phone was locked arrive now
    _log.info('stopTracking() — stopping Tracelet');
    await tl.Tracelet.stop();
    _log.info('stopTracking() — Tracelet stopped, _pointBuffer has ${_pointBuffer.length} points');

    _traceletSub?.cancel();
    _traceletSub = null;
    await _barometerSub?.cancel();
    _timer?.cancel();
    _emitTimer?.cancel();
    _emitTimer = null;

    // [OPT-012] Final snapshot before computing RideSummary
    _emitState();

    _log.info('stopTracking() — after emitState, _pointBuffer has ${_pointBuffer.length} points');

    final endedAt = DateTime.now();
    final current = state.valueOrNull;
    if (current == null) {
      _log.warn('stopTracking() — state is null, aborting');
      return;
    }

    final avgSpeed = _pointBuffer.isEmpty ? 0.0
        : _pointBuffer.map((p) => p.speedKmh).reduce((a, b) => a + b) / _pointBuffer.length;

    if (_pointBuffer.isNotEmpty) {
      state = AsyncData(current.copyWith(lastRide: RideSummary(
        distanceMeters: current.distanceMeters,
        durationSeconds: current.elapsed.inSeconds,
        avgSpeedKmh: avgSpeed,
        maxSpeedKmh: _maxSpeedKmh,
        elevationGainM: _elevationGainM,
        beastModeTriggered: _beastModeEverTriggered,
        startedAt: _startedAt!,
        endedAt: endedAt,
        points: List.from(_pointBuffer),
      )));
      _log.info('lastRide computed: dist=${current.distanceMeters}m');
    }

    _pointBuffer.clear();
    _speedTimeWindow.clear();
    ref.read(themeProvider.notifier).setBeastMode(false);

    final afterRide = state.valueOrNull;
    state = AsyncData((afterRide ?? const TrackingState()).copyWith(
      status: TrackingStatus.idle,
      points: const [],
      lastRide: afterRide?.lastRide,
    ));

    // Clear local in-progress flag
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SharedPrefsKeys.trackingInProgress, false);

    // Stop background service
    try {
      FlutterBackgroundService().invoke('stop');
      _log.sync('stopTracking() — background service stopped');
    } catch (e) {
      _log.warn('Background service stop failed: $e');
    }

    _log.info('Stopped, lastRide=${state.valueOrNull?.lastRide != null ? "present" : "null"}');
  }

  // [TRACK-012] _insertAllSegments — batch inserts trail_segments in groups of 20 with WKT point encoding and expires_at.
  Future<void> _insertAllSegments(String rideId, List<TrackPoint> points) async {
    if (points.isEmpty) return;
    final expiresAt = DateTime.now().add(Duration(days: AppConstants.trailExpiryDays));
    const batchSize = 20;

    for (int i = 0; i < points.length; i += batchSize) {
      final batch = points.skip(i).take(batchSize);
      final rows = batch.toList().asMap().entries.map((e) {
        final p = e.value;
        return {
          'ride_id': rideId,
          'segment_index': i + e.key,
          'point': 'POINT(${p.longitude} ${p.latitude})',
          'speed_kmh': p.speedKmh,
          'slope_pct': p.slopePct,
          'intensity': p.intensity,
          'recorded_at': p.timestamp.toIso8601String(),
          'expires_at': expiresAt.toIso8601String(),
        };
      }).toList();

      try {
        await SupabaseConfig.client.from(SupabaseSchema.trailSegments).insert(rows);
      } catch (e) {
        _log.error('Segment batch insert error: $e');
        throw e; // rethrow so caller knows save failed
      }
    }
    _log.info('Inserted ${points.length} segments for ride $rideId');
  }

  // [TRACK-013] makeRidePublic — inserts ride (is_public=true), uploads photos, inserts trail_segments, inserts social_feed ride_complete event, with rollback on failure.
  Future<void> makeRidePublic({
    String name = '',
    String description = '',
    List<({String name, Uint8List bytes})> photos = const [],
  }) async {
    final ride = state.valueOrNull?.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) return;

    _log.info('makeRidePublic: name="$name" desc="$description" photos=${photos.length}');

    String? rideId;
    final photoPaths = <String>[];
    try {
      rideId = const Uuid().v4();
      final coordsStr = ride.points.map((p) => '${p.longitude} ${p.latitude}').join(',');
      final routeWkt = 'LINESTRING($coordsStr)';
      final expiresAt = ride.endedAt.add(Duration(days: AppConstants.trailExpiryDays));

      await SupabaseConfig.client.from(SupabaseSchema.rides).insert({
        'id': rideId,
        'user_id': user.id,
        'route': routeWkt,
        'started_at': ride.startedAt.toIso8601String(),
        'ended_at': ride.endedAt.toIso8601String(),
        'distance_m': ride.distanceMeters,
        'duration_s': ride.durationSeconds,
        'is_public': true,
        'avg_speed_kmh': ride.avgSpeedKmh,
        'max_speed_kmh': ride.maxSpeedKmh,
        'elevation_gain_m': ride.elevationGainM,
        'status': 'casual',
        'beast_mode_triggered': ride.beastModeTriggered,
        'expires_at': expiresAt.toIso8601String(),
        'name': name,
        'description': description,
      }).select(SupabaseSchema.colId).single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

      await ref.read(socialFeedProvider.notifier).insertRideFeedEvent(
        rideId: rideId, distanceM: ride.distanceMeters,
        durationS: ride.durationSeconds, isPublic: true,
      );

      state = AsyncData(state.valueOrNull!.copyWith(clearLastRide: true, points: const []));
      _log.info('Ride published: $rideId');
    } catch (e) {
      _log.error('makeRidePublic error: $e');
      if (rideId != null) {
        await _cleanupRide(rideId, photoPaths);
      }
      state = AsyncError(e.toAppError(), StackTrace.current);
    }
  }

  // [TRACK-014] saveRidePrivate — same as makeRidePublic but with is_public=false. No social_feed insert.
  Future<void> saveRidePrivate({
    String name = '',
    String description = '',
    List<({String name, Uint8List bytes})> photos = const [],
  }) async {
    final ride = state.valueOrNull?.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) {
      final current = state.valueOrNull;
      if (current != null) {
        state = AsyncData(current.copyWith(clearLastRide: true));
      }
      return;
    }

    _log.info('saveRidePrivate: name="$name" desc="$description" photos=${photos.length}');

    String? rideId;
    final photoPaths = <String>[];
    try {
      rideId = const Uuid().v4();
      final coordsStr = ride.points.map((p) => '${p.longitude} ${p.latitude}').join(',');
      final routeWkt = 'LINESTRING($coordsStr)';
      final expiresAt = ride.endedAt.add(Duration(days: AppConstants.trailExpiryDays));

      await SupabaseConfig.client.from(SupabaseSchema.rides).insert({
        'id': rideId,
        'user_id': user.id,
        'route': routeWkt,
        'started_at': ride.startedAt.toIso8601String(),
        'ended_at': ride.endedAt.toIso8601String(),
        'distance_m': ride.distanceMeters,
        'duration_s': ride.durationSeconds,
        'is_public': false,
        'avg_speed_kmh': ride.avgSpeedKmh,
        'max_speed_kmh': ride.maxSpeedKmh,
        'elevation_gain_m': ride.elevationGainM,
        'status': 'casual',
        'beast_mode_triggered': ride.beastModeTriggered,
        'expires_at': expiresAt.toIso8601String(),
        'name': name,
        'description': description,
      }).select(SupabaseSchema.colId).single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

      state = AsyncData(state.valueOrNull!.copyWith(clearLastRide: true, points: const []));
      _log.info('Ride saved privately: $rideId');
    } catch (e) {
      _log.error('saveRidePrivate error: $e');
      if (rideId != null) {
        await _cleanupRide(rideId, photoPaths);
      }
      state = AsyncError(e.toAppError(), StackTrace.current);
    }
  }

  // [TRACK-015] discardRide — clears lastRide from state without persisting anything.
  void discardRide() {
    _log.info('discardRide');
    final current = state.valueOrNull;
    if (current != null) {
      state = AsyncData(current.copyWith(clearLastRide: true, points: const []));
    }
  }

  // [TRACK-016] _uploadRidePhotos — uploads each photo to ride_photos storage bucket. Converts HEIC and oversized images (>7MB) to JPEG via `image` package, resizes to max 1920px, quality 80.
  Future<void> _uploadRidePhotos(
    String rideId,
    List<({String name, Uint8List bytes})> photos,
    List<String> uploadedPaths,
  ) async {
    if (photos.isEmpty) return;
    final uuid = const Uuid();
    for (final photo in photos) {
      final ext = photo.name.split('.').last.toLowerCase();
      Uint8List bytes = photo.bytes;
      String finalExt = ext;
      String? contentType;

      final needsConvert = ext == 'heic' || bytes.length > 7 * 1024 * 1024;
      if (needsConvert) {
        try {
          final codec = await ui.instantiateImageCodec(photo.bytes);
          final frame = await codec.getNextFrame();
          final uiImage = frame.image;

          final rgba = await uiImage.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          if (rgba != null) {
            final w = uiImage.width;
            final h = uiImage.height;
            const maxDim = 1920;
            final scale = (w > h) ? maxDim / w : maxDim / h;

            img.Image decoded = img.Image.fromBytes(
              width: w,
              height: h,
              bytes: rgba.buffer,
              numChannels: 4,
            );

            if (scale < 1) {
              decoded = img.copyResize(decoded,
                width: (w * scale).round(),
                height: (h * scale).round(),
              );
            }

            bytes = Uint8List.fromList(img.encodeJpg(decoded, quality: 80));
            finalExt = 'jpg';
            contentType = 'image/jpeg';
          }
        } catch (e) {
          _log.warn('Image conversion failed, uploading as-is: $e');
        }
      }

      final fileName = '${uuid.v4()}.$finalExt';
      final path = '$rideId/$fileName';
      final fileOptions = contentType != null
          ? FileOptions(upsert: true, contentType: contentType)
          : const FileOptions(upsert: true);
      final publicUrl = SupabaseConfig.client.storage.from(SupabaseSchema.bucketRidePhotos).getPublicUrl(path);
      await SupabaseConfig.client.storage.from(SupabaseSchema.bucketRidePhotos)
          .uploadBinary(path, bytes, fileOptions: fileOptions);
      await SupabaseConfig.client.from(SupabaseSchema.ridePhotos).insert({
        'ride_id': rideId, 'photo_url': publicUrl,
      });
      uploadedPaths.add(path);
    }
    _log.info('Uploaded ${photos.length} photos for ride $rideId');
  }

  // [TRACK-017] _cleanupRide — rollback helper that deletes the ride row and removes uploaded photos on publish/save failure.
  Future<void> _cleanupRide(String rideId, List<String> photoPaths) async {
    try {
      await SupabaseConfig.client.from(SupabaseSchema.rides).delete().eq(SupabaseSchema.colId, rideId);
    } catch (_) {}
    if (photoPaths.isNotEmpty) {
      try {
        await SupabaseConfig.client.storage.from(SupabaseSchema.bucketRidePhotos).remove(photoPaths);
      } catch (_) {}
    }
  }

  // [TRACK-018] hasActiveRide — static check if a tracking session was in progress (used for crash recovery across app restarts).
  static Future<bool> hasActiveRide() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(SharedPrefsKeys.trackingInProgress) ?? false;
  }

  // [TRACK-019] updateBeastThresholds — dynamically adjusts Beast Mode activation thresholds (future leaderboard integration).
  void updateBeastThresholds(double speedKmh, double slopePct) {
    _beastSpeedThreshold = speedKmh;
    _beastSlopeThreshold = slopePct;
  }

  // [TRACK-020] _pressureToAltitude — converts barometric pressure (hPa) to altitude in meters using the barometric formula.
  static double _pressureToAltitude(double pressureHpa) {
    if (pressureHpa <= 0) return 0;
    return 44330.0 * (1.0 - math.pow(pressureHpa / 1013.25, 1.0 / 5.255));
  }

  // [TRACK-021] formatDistance / formatDuration — static formatters: distance (≥1000m → X.XX km, else X m), duration (H:MM:SS or MM:SS).
  static String formatDistance(double meters) {
    if (meters >= 1000) return '${(meters / 1000).toStringAsFixed(2)} km';
    return '${meters.toStringAsFixed(0)} m';
  }

  static String formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

}

// [TRACK-022] trackingProvider — Riverpod AsyncNotifierProvider for TrackingNotifier/TrackingState.
final trackingProvider = AsyncNotifierProvider<TrackingNotifier, TrackingState>(
  TrackingNotifier.new,
);
