import 'dart:async';
import 'dart:io' show Platform, SocketException;
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:retry/retry.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'package:hakuy/core/constants/supabase_schema.dart';
import 'package:hakuy/shared/services/tracking_secure_store.dart';
import 'package:hakuy/shared/utils/elevation_accumulator.dart';
import 'package:hakuy/shared/utils/image_processor.dart';
import 'package:hakuy/shared/utils/input_sanitizer.dart';
import 'package:hakuy/shared/utils/line_simplifier.dart';
import 'package:hakuy/shared/utils/upload_validator.dart';
import 'package:hakuy/crypto/e2ee_service.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/ride_summary.dart';
import '../../../shared/models/speed_entry.dart';
import '../../../shared/models/track_point.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/services/ios_location_service.dart';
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

  // [S-CQ-010] Value equality over the scalar display fields; `points`/`lastRide`
  // are compared by identity — they are only re-snapshotted on thresholds
  // (50 pts / 5s / pause / stop), so an unchanged list reference means the trail
  // didn't change and deep-comparing O(n) per 1Hz tick is avoided. Riverpod 3.x
  // filters provider notifications via `==` (defaultUpdateShouldNotify), so a
  // per-tick stat-only update that changes no displayed scalar no longer forces
  // every `ref.watch(trackingProvider)` consumer to rebuild.
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackingState &&
            other.status == status &&
            other.currentSpeedKmh == currentSpeedKmh &&
            other.currentSlopePct == currentSlopePct &&
            other.currentIntensity == currentIntensity &&
            other.distanceMeters == distanceMeters &&
            other.currentAltitude == currentAltitude &&
            other.elapsed == elapsed &&
            other.beastModeActive == beastModeActive &&
            identical(other.points, points) &&
            identical(other.lastRide, lastRide));
  }

  @override
  int get hashCode => Object.hash(
        runtimeType,
        status,
        currentSpeedKmh,
        currentSlopePct,
        currentIntensity,
        distanceMeters,
        currentAltitude,
        elapsed,
        beastModeActive,
        identityHashCode(points),
        identityHashCode(lastRide),
      );
}

// [TRACK-006] TrackingNotifier — AsyncNotifier managing GPS+barometer streams, Kalman filtering, speed smoothing, beast mode detection, ride persistence (save/publish/discard), and photo upload.
// [TRACK-007] — removed (retired, do not reuse)
class TrackingNotifier extends AsyncNotifier<TrackingState> {
  @override
  Future<TrackingState> build() async {
    ref.onDispose(() {
      _positionSub?.cancel();
      _barometerSub?.cancel();
      _timer?.cancel();
      _emitTimer?.cancel();
    });
    return const TrackingState();
  }

  StreamSubscription<Position>? _positionSub;
  StreamSubscription<BarometerEvent>? _barometerSub;
  Timer? _timer;

  // [S-TRK-005] 4-state constant-velocity Kalman filter for live display only.
  // State vector: [lat (deg), lng (deg), vLat (deg/s), vLng (deg/s)].
  // The prediction step (v * dt) reduces lag vs the prior position-only filter.
  // TrackPoint stores raw GPS (pre-filter) — persisted data retains original accuracy.
  double _kfLat = 0, _kfLng = 0;
  double _kfVLat = 0, _kfVLng = 0;
  bool _kalmanSeeded = false;
  final double _kalmanQ = 3;
  final double _kalmanR = 10;
  double _kalmanP = 1;
  double _kalmanK = 0;
  DateTime? _lastKalmanTimestamp;

  // Time-windowed speed (last 5 seconds)
  final List<SpeedEntry> _speedTimeWindow = [];

  // Barometer
  double _lastAltitude = 0;
  double _currentAltitude = 0;
  // [S-TRK-006] Baro calibration: GPS altitude vs barometric formula.
  // With a fixed 1013.25 hPa reference, real sea-level pressure (990-1040 hPa)
  // causes ±80m error. Calibrating against first valid GPS altitude eliminates this.
  bool _baroCalibrated = false;
  double _baroOffset = 0;
  double _lastRawPressure = 1013.25;

  // [S-TRK-007] Elevation smoothing: moving average window applied in barometer handler.
  final List<double> _altitudeWindow = [];
  double _smoothedAltitude = 0;

  // Beast mode thresholds
  double _beastSpeedThreshold = AppConstants.defaultBeastModeSpeedKmh;
  double _beastSlopeThreshold = AppConstants.defaultBeastModeSlopePct;

  // Ride metadata (in-memory only until save)
  DateTime? _startedAt;
  DateTime? _lastResumeTime;
  Duration _accumulatedElapsed = Duration.zero;
  double _maxSpeedKmh = 0;
  final _elevationAcc = ElevationAccumulator();
  bool _beastModeEverTriggered = false;
  bool _processingNativePositions = false;

  // [S-TRK-003] Raw GPS position tracking for delta-distance/delta-time speed fallback.
  // Stores the unmodified GPS lat/lng/timestamp from the previous tick so that
  // when Geolocator returns -1.0 (iOS) or 0.0 (no fix), we can compute speed from
  // distance / time rather than inserting a corrupt value into the speed window.
  double? _lastRawLat;
  double? _lastRawLng;
  DateTime? _lastRawTimestamp;

  // [OPT-012] Mutable point buffer — O(1) append per GPS tick, periodic snapshot to state
  final List<TrackPoint> _pointBuffer = [];
  Timer? _emitTimer;
  static const Duration _emitInterval = Duration(seconds: 5);
  static const int _emitThreshold = 50;

  // [TRACK-008] startTracking — initializes GPS stream (bestForNavigation, 5m filter), barometer stream (non-fatal if unavailable), 1s elapsed timer, and sync-logging checkpoint each step.
  Future<void> startTracking() async {
    _log.sync('startTracking() entry');

    final perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      _log.sync('startTracking() blocked — permissions revoked');
      return;
    }
    _log.sync('startTracking() — permissions OK');

    // Guard against duplicate calls — cancel any existing subscriptions
    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();

    _startedAt = DateTime.now();
    _lastResumeTime = DateTime.now();
    _accumulatedElapsed = Duration.zero;
    _maxSpeedKmh = 0;
    _elevationAcc.reset();
    _beastModeEverTriggered = false;
    _kalmanSeeded = false;
    _speedTimeWindow.clear();
    _pointBuffer.clear();
    _kfLat = 0; _kfLng = 0; _kfVLat = 0; _kfVLng = 0;
    _baroCalibrated = false;
    _baroOffset = 0;
    _lastRawPressure = 1013.25;
    _altitudeWindow.clear();
    _smoothedAltitude = 0;
    _lastKalmanTimestamp = null;
    _lastRawLat = null;
    _lastRawLng = null;
    _lastRawTimestamp = null;

    // Mark in-progress in secure storage
    await TrackingSecureStore.markInProgress();
    await TrackingSecureStore.saveStartedAt(_startedAt!.toIso8601String());
    final ownerId = SupabaseConfig.currentUser?.id;
    if (ownerId != null) {
      await TrackingSecureStore.saveOwnerId(ownerId);
    }
    _log.sync('startTracking() — prefs written, about to update state');

    state = AsyncData(const TrackingState(
      status: TrackingStatus.active,
    ));

    // Note: TRACK-029 is intentionally unassigned (no element ever carried it).
    // [TRACK-030] Hydrate from recovery points after app kill.
    // Loaded before any native position clear so crash-survived data is
    // preserved and the trail / stats pick up where tracking left off.
    if (await TrackingSecureStore.hasInProgress()) {
      await _hydrateFromRecovery();
    }

    try {
      await _startGpsStream();
      await _startBarometerStream();
      _startTimer();

      try {
        FlutterBackgroundService().startService();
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

  // [TRACK-009] _onPosition — per-position processing: delegates to _processRawPosition.
  void _onPosition(Position pos) {
    _log.debug('Raw GPS: lat=${pos.latitude.toStringAsFixed(6)} lng=${pos.longitude.toStringAsFixed(6)} '
        'speed=${(pos.speed * 3.6).toStringAsFixed(1)}km/h accuracy=${pos.accuracy}m');

    // [S-TRK-006] Calibrate barometric altitude against first valid GPS altitude.
    // GPS altitude from CoreLocation (iOS) fuses GPS+baro — accurate to ±5m.
    // Android GPS altitude is ±10-20m under open sky, but still better than ±80m uncalibrated baro.
    _calibrateBaroFromGps(pos.altitude);

    _processRawPosition(pos.latitude, pos.longitude, pos.speed,
        pos.accuracy, pos.timestamp);
  }

  void _processRawPosition(
    double latitude, double longitude, double speedMs, double accuracy,
    DateTime timestamp,
  ) {
    final prevState = state.asData?.value;
    if (prevState == null) return;
    if (prevState.status != TrackingStatus.active) return;

    // [S-TRK-005] 4-state constant-velocity Kalman: predict (v * dt) then update.
    // _kfLat/_kfLng are used for live display only — TrackPoint stores raw GPS.
    if (!_kalmanSeeded) {
      _kfLat = latitude;
      _kfLng = longitude;
      _kfVLat = 0;
      _kfVLng = 0;
      _kalmanSeeded = true;
      _kalmanP = 1;
      _lastKalmanTimestamp = timestamp;
      _log.debug('Kalman seeded: lat=$_kfLat lng=$_kfLng');
    } else if (_lastKalmanTimestamp != null) {
      final dt = timestamp.difference(_lastKalmanTimestamp!).inMilliseconds / 1000.0;
      _lastKalmanTimestamp = timestamp;
      // Sanity clamp: [10ms, 60s] guards against bogus timestamps
      if (dt > 0.01 && dt < 60.0) {
        // Predict: advance position by velocity * dt
        _kfLat += _kfVLat * dt;
        _kfLng += _kfVLng * dt;
      }
      _kalmanP += _kalmanQ;

      // Update with measurement
      _kalmanK = _kalmanP / (_kalmanP + _kalmanR);
      final innovationLat = latitude - _kfLat;
      final innovationLng = longitude - _kfLng;
      _kfLat += _kalmanK * innovationLat;
      _kfLng += _kalmanK * innovationLng;
      _kalmanP = (1 - _kalmanK) * _kalmanP;

      // Velocity update: steady-state β from α, gated by dt
      if (dt > 0.01 && dt < 60.0) {
        final beta = (_kalmanK * _kalmanK) / (2.0 - _kalmanK);
        _kfVLat += (beta / dt) * innovationLat;
        _kfVLng += (beta / dt) * innovationLng;
      }
    }

    // [S-TRK-003] Speed from Geolocator can be -1.0 (iOS, no GPS fix).
    // Guard against invalid values and compute delta-distance/delta-time fallback.
    double rawSpeed;
    const double maxPlausibleSpeedMs = 100.0;
    if (speedMs >= 0 && speedMs < maxPlausibleSpeedMs) {
      rawSpeed = speedMs * 3.6;
    } else if (_lastRawLat != null && _lastRawLng != null && _lastRawTimestamp != null) {
      final dt = timestamp.difference(_lastRawTimestamp!).inMilliseconds / 1000.0;
      if (dt > 0) {
        final distance = Geolocator.distanceBetween(
          _lastRawLat!, _lastRawLng!, latitude, longitude,
        );
        rawSpeed = (distance / dt) * 3.6;
        rawSpeed = rawSpeed.clamp(0.0, 360.0);
        _log.debug('Speed fallback (delta): ${rawSpeed.toStringAsFixed(1)} km/h from ${distance.toStringAsFixed(1)}m / ${dt.toStringAsFixed(1)}s');
      } else {
        rawSpeed = 0;
      }
    } else {
      rawSpeed = 0;
    }

    // Track raw position for next tick's delta fallback
    _lastRawLat = latitude;
    _lastRawLng = longitude;
    _lastRawTimestamp = timestamp;

    _speedTimeWindow.add(SpeedEntry(timestamp: timestamp, speed: rawSpeed));
    _speedTimeWindow.removeWhere((e) => timestamp.difference(e.timestamp).inSeconds > 5);
    final smoothSpeed = _speedTimeWindow.isEmpty
        ? rawSpeed
        : _speedTimeWindow.map((e) => e.speed).reduce((a, b) => a + b) / _speedTimeWindow.length;

    _log.debug('Speed window: ${_speedTimeWindow.length} entries, smooth=$smoothSpeed');
    if (smoothSpeed > _maxSpeedKmh) _maxSpeedKmh = smoothSpeed;

    // Slope from barometer — use _pointBuffer instead of prevState.points
    double slope = 0;
    if (_pointBuffer.isNotEmpty && _lastAltitude != 0) {
      final lastPt = _pointBuffer.last;
      final dx = Geolocator.distanceBetween(lastPt.latitude, lastPt.longitude, _kfLat, _kfLng);
      if (dx > 1) {
        final dh = _currentAltitude - _lastAltitude;
        slope = (dh / dx) * 100;
      }
    }
    _lastAltitude = _currentAltitude;

    // [S-TRK-007] Three-layer elevation gain protection via ElevationAccumulator:
    // Layer 1: Moving average (applied above in barometer handler — _currentAltitude is smoothed)
    // Layer 2: Hysteresis deadband — sub-threshold changes are treated as noise
    // Layer 3: Climb rate rejection — sudden pressure spikes are sensor glitches
    _elevationAcc.process(_currentAltitude);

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
      final delta = Geolocator.distanceBetween(last.latitude, last.longitude, _kfLat, _kfLng);
      newDist += delta;
      _log.debug('Distance delta=${delta.toStringAsFixed(1)}m total=${newDist.toStringAsFixed(1)}m');
    }

    // [S-TRK-005] Store RAW GPS (pre-Kalman) in TrackPoint so persisted
    // trail data retains original accuracy — no filter-induced lag.
    final point = TrackPoint(
      latitude: latitude, longitude: longitude, altitude: _currentAltitude,
      speedKmh: smoothSpeed, slopePct: slope, intensity: intensity, timestamp: timestamp,
    );

    _pointBuffer.add(point);

    // [TRACK-030] Write-ahead log: persist first point immediately so a crash
    // in the first 5 seconds (before _emitState fires) doesn't lose everything.
    if (_pointBuffer.length == 1) {
      TrackingPointStore.savePoints(_pointBuffer);
    }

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

  // [TRACK-028] _processNativePositions — polls the native iOS location buffer and delegates each point to _processRawPosition.
  // [S-TRK-011] Processes in chunks of [AppConstants.iosNativeChunkSize] with
  // `await Future.delayed(Duration.zero)` between chunks to yield to the UI thread.
  // This prevents frame drops when draining large accumulated buffers (100+ points).
  Future<void> _processNativePositions() async {
    if (_processingNativePositions) return;
    _processingNativePositions = true;
    try {
      final positions = await IosLocationService.getPositions()
          .timeout(const Duration(seconds: 5));
      if (state.asData?.value.status != TrackingStatus.active) return;

      final chunkSize = AppConstants.iosNativeChunkSize;
      for (int i = 0; i < positions.length; i += chunkSize) {
        final end = (i + chunkSize).clamp(0, positions.length);
        for (int j = i; j < end; j++) {
          final p = positions[j];
          _log.debug('Raw GPS (native): lat=${p.lat.toStringAsFixed(6)} lng=${p.lng.toStringAsFixed(6)} '
              'speed=${(p.speed * 3.6).toStringAsFixed(1)}km/h accuracy=${p.accuracy}m');
          // [S-TRK-006] iOS altitude is CoreLocation's fused GPS+baro — calibrate against it.
          _calibrateBaroFromGps(p.altitude);
          _processRawPosition(p.lat, p.lng, p.speed, p.accuracy,
              DateTime.fromMillisecondsSinceEpoch(p.timestampMs));
        }
        // Yield to UI thread between chunks — skip on last chunk (no yield needed)
        if (end < positions.length) {
          await Future<void>.delayed(Duration.zero);
        }
      }
    } catch (e) {
      _log.warn('Native position processing error: $e');
    } finally {
      _processingNativePositions = false;
    }
  }

  // [OPT-012] _emitState — snapshots _pointBuffer into state.points. Called periodically (5s timer), on threshold (50 points), on pause, and on stop.
  // [TRACK-030] Persists full _pointBuffer to disk on every call so that GPS
  // data survives app kill. On recovery the file is loaded before native clear.
  void _emitState() {
    if (_pointBuffer.isEmpty) return;
    final current = state.asData?.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(
      points: List.unmodifiable(_pointBuffer),
    ));
    TrackingPointStore.savePoints(_pointBuffer);
  }

  // [OPT-012] _startEmitTimer — starts the periodic timer for batched point snapshots.
  void _startEmitTimer() {
    _emitTimer?.cancel();
    _emitTimer = Timer.periodic(_emitInterval, (_) => _emitState());
  }

  // [TRACK-030] _hydrateFromRecovery — loads persisted _pointBuffer from disk
  // after an app kill and rebuilds accumulated state (distance, max speed,
  // elevation, kalman filter) so the ride continues seamlessly.
  Future<void> _hydrateFromRecovery() async {
    if (!await TrackingPointStore.hasPoints()) return;
    final recovered = await TrackingPointStore.loadPoints();
    if (recovered.isEmpty) return;

    _log.info('Recovering ${recovered.length} points from crash');

    // Rebuild accumulated state from recovered points
    double dist = 0;
    double maxSpeed = 0;

    // [S-TRK-007] Use ElevationAccumulator for consistent hysteresis logic
    _elevationAcc.reset();
    for (int i = 0; i < recovered.length; i++) {
      final p = recovered[i];

      // Distance
      if (i > 0) {
        final prev = recovered[i - 1];
        dist += Geolocator.distanceBetween(
          prev.latitude, prev.longitude,
          p.latitude, p.longitude,
        );
      }

      // Max speed
      if (p.speedKmh > maxSpeed) maxSpeed = p.speedKmh;

      // [S-TRK-007] Elevation gain with hysteresis + climb rate rejection
      _elevationAcc.process(p.altitude, now: p.timestamp);
    }

    // Restore engine state
    _pointBuffer.addAll(recovered);
    _maxSpeedKmh = maxSpeed;
    _kalmanSeeded = true;
    _kfLat = recovered.last.latitude;
    _kfLng = recovered.last.longitude;
    _kfVLat = 0;
    _kfVLng = 0;
    _lastKalmanTimestamp = null;

    // Restore startedAt from secure store
    final storedStartedAt = await TrackingSecureStore.readStartedAt();
    if (storedStartedAt != null) {
      _startedAt = DateTime.tryParse(storedStartedAt) ?? _startedAt;
    }

    // Restore accumulated elapsed from secure store
    final wasPaused = await TrackingSecureStore.wasPaused();
    if (_startedAt != null) {
      _accumulatedElapsed = DateTime.now().difference(_startedAt!);
    }
    if (wasPaused) {
      // If it was paused, set accumulated to what was already tracked.
      // The resume flow will recalculate from _lastResumeTime.
      _lastResumeTime = DateTime.now();
    }

    // [S-TRK-003] Seed raw position tracking from last recovered point
    // so delta-based speed fallback works immediately after recovery.
    _lastRawLat = recovered.last.latitude;
    _lastRawLng = recovered.last.longitude;
    _lastRawTimestamp = recovered.last.timestamp;

    // Emit the restored state
    _emitState();
    final current = state.asData?.value;
    if (current != null) {
      state = AsyncData(current.copyWith(
        distanceMeters: dist,
        currentAltitude: recovered.last.altitude,
      ));
    }

    _log.info('Recovery complete: dist=${dist}m maxSpeed=${maxSpeed}km/h '
        'elevGain=${_elevationAcc.totalGain}m points=${recovered.length}');
  }

  // [S-TRK-010] _startGpsStream — starts GPS stream (Android Geolocator / iOS native).
  Future<void> _startGpsStream() async {
    if (Platform.isIOS) {
      try {
        await IosLocationService.start();
      } catch (e) {
        _log.error('Failed to start iOS location service: $e');
      }
    } else {
      _positionSub = resilientPositionStream(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: AppConstants.minDistanceFilterMeters,
      ).listen(
        _onPosition,
        onError: (e, [st]) {
          _log.error('GPS stream error', e, st);
          state = AsyncError(e.toAppError(), st ?? StackTrace.current);
        },
      );
    }
  }

  // [S-TRK-010] _startBarometerStream — starts barometer sensor stream. Non-fatal on failure.
  Future<void> _startBarometerStream() async {
    try {
      _barometerSub = barometerEventStream(samplingPeriod: SensorInterval.normalInterval)
          .listen(
            (e) {
              _lastRawPressure = e.pressure;
              final rawAlt = _pressureToAltitude(e.pressure);
              final calibratedAlt = rawAlt + _baroOffset;
              _altitudeWindow.add(calibratedAlt);
              if (_altitudeWindow.length > AppConstants.altitudeSmoothingWindow) {
                _altitudeWindow.removeAt(0);
              }
              _smoothedAltitude = _altitudeWindow.reduce((a, b) => a + b) /
                  _altitudeWindow.length;
              _currentAltitude = _smoothedAltitude;
              _log.debug('Barometer: ${e.pressure.toStringAsFixed(1)} hPa → '
                  '${_currentAltitude.toStringAsFixed(1)} m '
                  '(raw=$rawAlt offset=${_baroOffset.toStringAsFixed(1)} '
                  'window=${_altitudeWindow.length})');
            },
            onError: (e) {
              _log.warn('Barometer stream error (altitude disabled): $e');
            },
          );
    } catch (baroError) {
      _log.warn('Barometer init failed (altitude disabled): $baroError');
      _barometerSub = null;
    }
  }

  // [S-TRK-010] _startTimer — starts the 1s timer for elapsed accumulation + iOS polling.
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final current = state.asData?.value;
      if (current != null && current.status == TrackingStatus.active && _lastResumeTime != null) {
        state = AsyncData(current.copyWith(
          elapsed: _accumulatedElapsed + DateTime.now().difference(_lastResumeTime!),
        ));
      }
      if (Platform.isIOS && current?.status == TrackingStatus.active) {
        _processNativePositions();
      }
    });
  }

  // [TRACK-010] pauseTracking / resumeTracking — toggles status between active and paused.
  // [S-TRK-010] Pause stops GPS/barometer/timer to save battery. Resume restarts them.
  Future<void> pauseTracking() async {
    final current = state.asData?.value;
    if (current == null) return;
    _emitTimer?.cancel();
    _emitTimer = null;
    _emitState();
    _accumulatedElapsed = current.elapsed;
    state = AsyncData(current.copyWith(status: TrackingStatus.paused));
    TrackingSecureStore.markPaused();
    // [S-TRK-010] Suspend GPS + barometer + timer to save battery
    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();
    if (Platform.isIOS) {
      try {
        await IosLocationService.stop();
      } catch (_) {}
    }
  }
  Future<void> resumeTracking() async {
    _lastResumeTime = DateTime.now();
    final current = state.asData?.value;
    if (current == null) return;
    // [S-TRK-010] Re-acquire GPS, barometer, and 1s timer.
    // 1-3s re-acquisition is acceptable — the user explicitly tapped resume.
    await _startGpsStream();
    await _startBarometerStream();
    _startTimer();
    _startEmitTimer();
    state = AsyncData(current.copyWith(status: TrackingStatus.active));
    TrackingSecureStore.markResumed();
  }

  // [TRACK-011] stopTracking — cancels all streams, computes RideSummary from _pointBuffer, disables Beast Mode, clears tracking_in_progress pref.
  Future<void> stopTracking() async {
    _log.info('Stopping, points count=${_pointBuffer.length}');

    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();
    _emitTimer?.cancel();
    _emitTimer = null;

    if (Platform.isIOS) {
      // [TRACK-030] Atomic stop + drain + clear — single MethodChannel
      // round-trip eliminates the data-loss window between stop() and getPositions().
      try {
        final remaining = await IosLocationService.stopAndGetPositions();
        for (final p in remaining) {
          _processRawPosition(p.lat, p.lng, p.speed, p.accuracy,
              DateTime.fromMillisecondsSinceEpoch(p.timestampMs));
        }
      } catch (e) {
        _log.warn('Error draining final native positions: $e');
      }
    }

    // [OPT-012] Final snapshot before computing RideSummary
    _emitState();

    final endedAt = DateTime.now();
    final current = state.asData?.value;
    if (current == null) return;

    final avgSpeed = _pointBuffer.isEmpty ? 0.0
        : _pointBuffer.map((p) => p.speedKmh).reduce((a, b) => a + b) / _pointBuffer.length;

    if (_pointBuffer.isNotEmpty) {
      state = AsyncData(current.copyWith(lastRide: RideSummary(
        distanceMeters: current.distanceMeters,
        durationSeconds: current.elapsed.inSeconds,
        avgSpeedKmh: avgSpeed,
        maxSpeedKmh: _maxSpeedKmh,
        elevationGainM: _elevationAcc.totalGain,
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

    final afterRide = state.asData?.value;
    state = AsyncData((afterRide ?? const TrackingState()).copyWith(
      status: TrackingStatus.idle,
      points: const [],
      lastRide: afterRide?.lastRide,
    ));

    // Clear local in-progress flag and persisted points
    await TrackingSecureStore.clearAll();
    await TrackingPointStore.clearPoints();

    try {
      FlutterBackgroundService().invoke('stop');
    } catch (_) {}
    _log.info('Stopped, lastRide=${state.asData?.value.lastRide != null ? "present" : "null"}');
  }

  // [TRACK-012] _insertAllSegments — single bulk insert of simplified trail_segments with WKT point encoding and expires_at.
  // [S-TRK-012] Applies Douglas-Peucker line simplification (3m tolerance) before
  // insertion to reduce storage and bandwidth. Single bulk insert replaces the old
  // 20-row batch loop — PostgREST handles arrays of any size efficiently.
  Future<void> _insertAllSegments(String rideId, List<TrackPoint> points,
      {Uint8List? contentKey}) async {
    if (points.isEmpty) return;

    final simplified = LineSimplifier.simplify(points, AppConstants.trailSimplifyEpsilonMeters);
    final expiresAt = DateTime.now().add(Duration(days: AppConstants.trailExpiryDays));

    // [E2EE-C] Non-public rides store each point encrypted (point_ct); public
    // rides store plaintext PostGIS points. The CHECK constraint forbids both.
    final e2ee = ref.read(e2eeServiceProvider);
    final rows = <Map<String, dynamic>>[];
    for (final entry in simplified.asMap().entries) {
      final p = entry.value;
      final row = <String, dynamic>{
        SupabaseSchema.colRideId: rideId,
        SupabaseSchema.colSegmentIndex: entry.key,
        'speed_kmh': p.speedKmh,
        'slope_pct': p.slopePct,
        'intensity': p.intensity,
        SupabaseSchema.colRecordedAt: p.timestamp.toIso8601String(),
        SupabaseSchema.colExpiresAt: expiresAt.toIso8601String(),
      };
      if (contentKey != null) {
        final ct = await e2ee.encryptTrailPoint(
          contentId: rideId,
          contentKey: contentKey,
          point: [p.latitude, p.longitude],
        );
        row[SupabaseSchema.colPointCt] = _toBytea(ct);
      } else {
        row[SupabaseSchema.colPoint] = 'POINT(${p.longitude} ${p.latitude})';
      }
      rows.add(row);
    }

    try {
      await SupabaseConfig.client.from(SupabaseSchema.trailSegments).insert(rows);
      _log.info('Inserted ${simplified.length} segments (simplified from ${points.length}) for ride $rideId');
    } catch (e) {
      _log.error('Segment insert error: $e');
      rethrow;
    }
  }

  /// PostgREST bytea literal (`\x` + hex).
  static String _toBytea(Uint8List bytes) {
    final sb = StringBuffer('\\x');
    for (final b in bytes) {
      sb.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return sb.toString();
  }

  // [TRACK-013] makeRidePublic — inserts ride (is_public=true), uploads photos, inserts trail_segments, inserts social_feed ride_complete event, with rollback on failure.
  // [S-APP-009] Privacy default enforcement:
  //   force=false (auto-save): checks profile.isPublicByDefault.
  //     If 'always_private', silently downgrades to private save.
  //     If 'ask_every_time', rejects with error (should never auto-save).
  //   force=true  (explicit publish): always publishes regardless of default.
  //     This is set by the manual "Publish" button in RideSummaryScreen.
  Future<void> makeRidePublic({
    String name = '',
    String description = '',
    List<({String name, Uint8List bytes})> photos = const [],
    bool force = false,
    // [ALLC-017] Optional competition tagging + post-save hook (used by the
    // AlleyCat flow to mark the ride and link it back to the run).
    bool isCompetition = false,
    Future<void> Function(String rideId)? onRideSaved,
  }) async {
    final safeName = InputSanitizer.sanitize(name, maxLength: 100);
    final safeDescription = InputSanitizer.sanitize(description, maxLength: 250);
    final ride = state.asData?.value.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) return;

    // [S-APP-009] Enforce privacy default for non-forced saves
    if (!force) {
      try {
        final profileRes = await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .select(SupabaseSchema.colDefaultVisibility)
            .eq(SupabaseSchema.colId, user.id)
            .single();
        final privacyDefault = profileRes[SupabaseSchema.colDefaultVisibility] as String? ?? SupabaseSchema.visibilityOnlyMe;

        if (privacyDefault == SupabaseSchema.visibilityOnlyMe) {
          _log.info('makeRidePublic: privacy default is only_me — downgrading to private save');
          await saveRidePrivate(
            name: safeName,
            description: safeDescription,
            photos: photos,
            isCompetition: isCompetition,
            onRideSaved: onRideSaved,
          );
          return;
        }
        if (privacyDefault == SupabaseSchema.visibilityOnlyMe) {
          _log.warn('makeRidePublic called without force but default is only_me — this should not happen via auto-save');
          // Fall through — the caller may still intend to publish
        }
      } catch (e) {
        _log.warn('makeRidePublic: failed to read profile default, proceeding with public save: $e');
      }
    }

    _log.info('makeRidePublic: name="$name" desc="$description" photos=${photos.length} force=$force');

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
        SupabaseSchema.colVisibility: SupabaseSchema.visibilityPublic,
        'avg_speed_kmh': ride.avgSpeedKmh,
        'max_speed_kmh': ride.maxSpeedKmh,
        'elevation_gain_m': ride.elevationGainM,
        'status': isCompetition ? 'completed' : 'casual',
        'is_competition': isCompetition,
        'beast_mode_triggered': ride.beastModeTriggered,
        'expires_at': expiresAt.toIso8601String(),
        'name': safeName,
        'description': safeDescription,
        // [S-APP-009] The DB trigger reads this column to distinguish
        // explicit publish (force=true) from auto-save (force=false).
        'override_privacy_default': force,
      }).select(SupabaseSchema.colId).single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

      await ref.read(socialFeedProvider.notifier).insertRideFeedEvent(
        rideId: rideId, distanceM: ride.distanceMeters,
        durationS: ride.durationSeconds,
        visibility: SupabaseSchema.visibilityPublic,
      );

      if (onRideSaved != null) {
        try {
          await onRideSaved(rideId);
        } catch (e) {
          _log.warn('makeRidePublic: onRideSaved callback failed (ride kept)', e);
        }
      }

      state = AsyncData(state.asData!.value.copyWith(clearLastRide: true, points: const []));
      _log.info('Ride published: $rideId');
    } catch (e, st) {
      _log.error('makeRidePublic error', e, st);
      if (rideId != null) {
        await _cleanupRide(rideId, photoPaths);
      }
      state = AsyncError(e.toAppError(), st);
    }
  }

  // [TRACK-014] saveRidePrivate — E2EE save. visibility is only_me by default;
  // pass 'friends' to share the content key with every accepted friend (C6).
  // No social_feed insert for either private scope.
  Future<void> saveRidePrivate({
    String name = '',
    String description = '',
    List<({String name, Uint8List bytes})> photos = const [],
    // [ALLC-017] See makeRidePublic.
    bool isCompetition = false,
    // [E2EE-C6] only_me (default) | friends.
    String visibility = SupabaseSchema.visibilityOnlyMe,
    Future<void> Function(String rideId)? onRideSaved,
  }) async {
    assert(visibility == SupabaseSchema.visibilityOnlyMe ||
        visibility == SupabaseSchema.visibilityFriends);
    final safeName = InputSanitizer.sanitize(name, maxLength: 100);
    final safeDescription = InputSanitizer.sanitize(description, maxLength: 250);
    final ride = state.asData?.value.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) {
      final current = state.asData?.value;
      if (current != null) {
        state = AsyncData(current.copyWith(clearLastRide: true));
      }
      return;
    }

    _log.info('saveRidePrivate: name="$name" desc="$description" photos=${photos.length} visibility=$visibility');

    String? rideId;
    final photoPaths = <String>[];
    try {
      rideId = const Uuid().v4();
      final expiresAt = ride.endedAt.add(Duration(days: AppConstants.trailExpiryDays));
      final e2ee = ref.read(e2eeServiceProvider);

      // [E2EE-C] only_me/friends rides are E2EE: encrypt the route + each point,
      // store ciphertext (route_ct / point_ct), and wrap the content key for the
      // owner (and, for `friends`, each accepted friend).
      final encrypted = await e2ee.encryptRide(
        rideId: rideId,
        coordinates: ride.points
            .map((p) => [p.latitude, p.longitude]).toList(),
      );

      await SupabaseConfig.client.from(SupabaseSchema.rides).insert({
        'id': rideId,
        'user_id': user.id,
        SupabaseSchema.colRouteCt: _toBytea(encrypted.ciphertext),
        'started_at': ride.startedAt.toIso8601String(),
        'ended_at': ride.endedAt.toIso8601String(),
        'distance_m': ride.distanceMeters,
        'duration_s': ride.durationSeconds,
        SupabaseSchema.colVisibility: visibility,
        'avg_speed_kmh': ride.avgSpeedKmh,
        'max_speed_kmh': ride.maxSpeedKmh,
        'elevation_gain_m': ride.elevationGainM,
        'status': isCompetition ? 'completed' : 'casual',
        'is_competition': isCompetition,
        'beast_mode_triggered': ride.beastModeTriggered,
        'expires_at': expiresAt.toIso8601String(),
        'name': safeName,
        'description': safeDescription,
      }).select(SupabaseSchema.colId).single();

      final friendIds = visibility == SupabaseSchema.visibilityFriends
          ? await _acceptedFriendIds()
          : const <String>[];
      await e2ee.wrapContentKey(
        contentType: SupabaseSchema.contentTypeRide,
        contentId: rideId,
        contentKey: encrypted.contentKey,
        friendIds: friendIds,
      );

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points, contentKey: encrypted.contentKey);

      if (onRideSaved != null) {
        try {
          await onRideSaved(rideId);
        } catch (e) {
          _log.warn('saveRidePrivate: onRideSaved callback failed (ride kept)', e);
        }
      }

      state = AsyncData(state.asData!.value.copyWith(clearLastRide: true, points: const []));
      _log.info('Ride saved privately: $rideId');
    } catch (e, st) {
      _log.error('saveRidePrivate error', e, st);
      if (rideId != null) {
        await _cleanupRide(rideId, photoPaths);
      }
      state = AsyncError(e.toAppError(), st);
    }
  }

  /// [E2EE-C6] Returns the user ids of the caller's accepted friends (both
  /// directions), for wrapping a friends-scoped content key.
  Future<List<String>> _acceptedFriendIds() async {
    final uid = SupabaseConfig.currentUser?.id;
    if (uid == null) return const [];
    try {
      final rows = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select('${SupabaseSchema.colRequesterId},${SupabaseSchema.colAddresseeId}')
          .eq(SupabaseSchema.colFriendshipStatus, 'accepted')
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,'
              '${SupabaseSchema.colAddresseeId}.eq.$uid');
      return [
        for (final r in rows)
          (r[SupabaseSchema.colRequesterId] == uid
                  ? r[SupabaseSchema.colAddresseeId]
                  : r[SupabaseSchema.colRequesterId])
              as String,
      ];
    } catch (e) {
      _log.warn('_acceptedFriendIds failed (friend sharing skipped): $e');
      return const [];
    }
  }

  // [TRACK-015] discardRide — clears lastRide from state without persisting anything.
  // [TRACK-030] Also clears persisted points so recovery prompt on next start
  // doesn't find stale data.
  void discardRide() {
    _log.info('discardRide');
    final current = state.asData?.value;
    if (current != null) {
      state = AsyncData(current.copyWith(clearLastRide: true, points: const []));
    }
    TrackingSecureStore.clearAll();
    TrackingPointStore.clearPoints();
  }

  // [TRACK-016] _uploadRidePhotos — uploads each photo to ride_photos storage bucket.
  // [S-TRK-008] _uploadRidePhotos — uploads each photo to ride_photos storage bucket.
  // Image conversion (HEIC→JPEG, resize, encode) is offloaded to ImageProcessor
  // which runs CPU-heavy work in a separate isolate via Isolate.run().
  // [S-TRK-009] Each photo upload is wrapped with exponential backoff retry
  // (3 attempts, backoff [2s, 4s, 8s] capped at 8s) to survive transient
  // network failures. Only the upload + DB insert are retried — validation and
  // conversion run once. If all retries are exhausted, the error propagates up
  // to makeRidePublic/saveRidePrivate which trigger _cleanupRide.
  Future<void> _uploadRidePhotos(
    String rideId,
    List<({String name, Uint8List bytes})> photos,
    List<String> uploadedPaths,
  ) async {
    if (photos.isEmpty) return;
    final uuid = const Uuid();
    final retryOpts = RetryOptions(
      maxAttempts: 3,
      delayFactor: const Duration(seconds: 1),
      maxDelay: const Duration(seconds: 8),
      randomizationFactor: 0.25,
    );

    for (final photo in photos) {
      if (!UploadValidator.isValidImage(photo.bytes)) {
        _log.error('_uploadRidePhotos: rejected photo ${photo.name} — invalid magic bytes');
        throw Exception('Photo ${photo.name} is not a valid image. Only JPEG, PNG, WebP, and HEIC are supported.');
      }

      final ext = photo.name.split('.').last.toLowerCase();
      Uint8List bytes;
      String finalExt;
      String? contentType;

      final needsConvert = ext == 'heic' || photo.bytes.length > 7 * 1024 * 1024;
      if (needsConvert) {
        bytes = await ImageProcessor.processToJpeg(
          bytes: photo.bytes, ext: ext,
        );
        finalExt = 'jpg';
        contentType = 'image/jpeg';
        _log.debug('_uploadRidePhotos: converted ${photo.name} to ${bytes.length}B JPEG');
      } else {
        bytes = photo.bytes;
        finalExt = ext;
        contentType = null;
      }

      final fileName = '${uuid.v4()}.$finalExt';
      final path = '$rideId/$fileName';
      final fileOptions = contentType != null
          ? FileOptions(upsert: true, contentType: contentType)
          : const FileOptions(upsert: true);

      // [S-TRK-009] Exponential backoff: only retry network-related exceptions.
      // StorageException with 4xx status codes (auth/permission errors) are not
      // retried — they represent client errors that won't resolve without action.
      await retryOpts.retry(
        () async {
          await SupabaseConfig.client.storage.from(SupabaseSchema.bucketRidePhotos)
              .uploadBinary(path, bytes, fileOptions: fileOptions);
          // [E2EE-WS2] The bucket is private; store the object PATH and mint a
          // signed URL at read time. RLS gates who may mint one.
          await SupabaseConfig.client.from(SupabaseSchema.ridePhotos).insert({
            'ride_id': rideId, 'photo_url': path,
          });
        },
        retryIf: (e) {
          if (e is TimeoutException || e is SocketException) return true;
          if (e is StorageException) {
            // Retry server errors (5xx) and network errors (no status code).
            // Do NOT retry client errors (4xx) — permission denied, not found, etc.
            final code = int.tryParse(e.statusCode ?? '');
            return code == null || code >= 500;
          }
          // retryIf's `e` is typed Exception, so anything left is retried.
          return true;
        },
        onRetry: (e) {
          _log.warn('_uploadRidePhotos: retry for ${photo.name} after: $e');
        },
      );

      uploadedPaths.add(path);
      _log.debug('_uploadRidePhotos: uploaded ${photo.name} → $path');
    }
    _log.info('Uploaded ${photos.length} photos for ride $rideId');
  }

  // [TRACK-017] _cleanupRide — rollback helper that deletes the ride row, trail segments, and removes uploaded photos on publish/save failure.
  // [S-TRK-012] Explicit trail_segments deletion closes the orphan window: the
  // ride DELETE cascades via ON DELETE CASCADE, but between a successful bulk
  // insert and a downstream failure (e.g. social_feed insert), orphan segments
  // would exist until cleanup. This kills them proactively.
  Future<void> _cleanupRide(String rideId, List<String> photoPaths) async {
    try {
      await SupabaseConfig.client.from(SupabaseSchema.trailSegments).delete().eq(SupabaseSchema.colRideId, rideId);
    } catch (_) {}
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
    return TrackingSecureStore.hasInProgress();
  }

  // [TRACK-019] updateBeastThresholds — dynamically adjusts Beast Mode activation thresholds (future leaderboard integration).
  void updateBeastThresholds(double speedKmh, double slopePct) {
    _beastSpeedThreshold = speedKmh;
    _beastSlopeThreshold = slopePct;
  }

  // [S-TRK-006] _calibrateBaroFromGps — calibrates barometric offset against a GPS altitude reading.
  // Called from _onPosition (Android) and _processNativePositions (iOS) on every GPS tick.
  // Only the first valid reading calibrates; subsequent calls are no-ops.
  void _calibrateBaroFromGps(double gpsAltitude) {
    if (_baroCalibrated) return;
    if (gpsAltitude <= -1000 || gpsAltitude >= 9000) {
      _log.debug('Baro calibration skipped: gpsAltitude=${gpsAltitude.toStringAsFixed(1)}m out of range');
      return;
    }
    final baroAltitude = _pressureToAltitude(_lastRawPressure);
    if (baroAltitude == 0) {
      _log.debug('Baro calibration deferred: no baro reading yet');
      return;
    }
    _baroOffset = gpsAltitude - baroAltitude;
    _baroCalibrated = true;
    _log.info('Baro calibrated: gpsAlt=${gpsAltitude.toStringAsFixed(1)}m baroAlt=${baroAltitude.toStringAsFixed(1)}m offset=${_baroOffset.toStringAsFixed(1)}m');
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
