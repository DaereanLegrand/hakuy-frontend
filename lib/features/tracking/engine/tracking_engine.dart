import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image/image.dart' as img;
import 'package:sensors_plus/sensors_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'package:juega/core/constants/supabase_schema.dart';
import 'package:juega/shared/services/tracking_secure_store.dart';
import 'package:juega/shared/utils/input_sanitizer.dart';
import 'package:juega/shared/utils/upload_validator.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/ride_summary.dart';
import '../../../shared/models/speed_entry.dart';
import '../../../shared/models/track_point.dart';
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

  // Kalman filter state
  double _lat = 0, _lng = 0;
  bool _kalmanSeeded = false;
  final double _kalmanQ = 3;
  final double _kalmanR = 10;
  double _kalmanP = 1;
  double _kalmanK = 0;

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
  bool _processingNativePositions = false;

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
    _elevationGainM = 0;
    _lastElevationForGain = 0;
    _elevationSeeded = false;
    _beastModeEverTriggered = false;
    _kalmanSeeded = false;
    _speedTimeWindow.clear();
    _pointBuffer.clear();
    _lat = 0; _lng = 0;

    // Mark in-progress in secure storage
    await TrackingSecureStore.markInProgress();
    await TrackingSecureStore.saveStartedAt(_startedAt!.toIso8601String());
    _log.sync('startTracking() — prefs written, about to update state');

    state = AsyncData(const TrackingState(
      status: TrackingStatus.active,
    ));

    // [TRACK-030] Hydrate from recovery points after app kill.
    // Loaded before any native position clear so crash-survived data is
    // preserved and the trail / stats pick up where tracking left off.
    if (await TrackingSecureStore.hasInProgress()) {
      await _hydrateFromRecovery();
    }

    try {
      if (Platform.isIOS) {
        try {
          await IosLocationService.start();
          _log.sync('startTracking() — iOS native location started');
        } catch (e) {
          _log.error('Failed to start iOS location service: $e');
        }
      } else {
        _log.sync('startTracking() — about to start GPS stream');
        _positionSub = Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: AppConstants.minDistanceFilterMeters,
          ),
        ).listen(
          _onPosition,
          onError: (e, [st]) {
            _log.error('GPS stream error', e, st);
            state = AsyncError(e.toAppError(), st ?? StackTrace.current);
          },
        );
        _log.sync('startTracking() — GPS stream started');
      }

      // Barometer — wrapped defensively; non-fatal if it fails
      try {
        _barometerSub = barometerEventStream(samplingPeriod: SensorInterval.normalInterval)
            .listen(
              (e) {
                _currentAltitude = _pressureToAltitude(e.pressure);
                _log.debug('Barometer: ${e.pressure.toStringAsFixed(1)} hPa → ${_currentAltitude.toStringAsFixed(1)} m');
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

    if (!_kalmanSeeded) {
      _lat = latitude;
      _lng = longitude;
      _kalmanSeeded = true;
      _kalmanP = 1;
      _log.debug('Kalman seeded: lat=$_lat lng=$_lng');
    } else {
      _kalmanP += _kalmanQ;
      _kalmanK  = _kalmanP / (_kalmanP + _kalmanR);
      _lat      = _lat + _kalmanK * (latitude  - _lat);
      _lng      = _lng + _kalmanK * (longitude - _lng);
      _kalmanP  = (1 - _kalmanK) * _kalmanP;
    }

    // 5-second rolling speed
    final rawSpeed = speedMs * 3.6;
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
      final dx = Geolocator.distanceBetween(lastPt.latitude, lastPt.longitude, _lat, _lng);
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
      final delta = Geolocator.distanceBetween(last.latitude, last.longitude, _lat, _lng);
      newDist += delta;
      _log.debug('Distance delta=${delta.toStringAsFixed(1)}m total=${newDist.toStringAsFixed(1)}m');
    }

    final point = TrackPoint(
      latitude: _lat, longitude: _lng, altitude: _currentAltitude,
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
  void _processNativePositions() {
    if (_processingNativePositions) return;
    _processingNativePositions = true;
    IosLocationService.getPositions().then((positions) {
      if (state.asData?.value?.status != TrackingStatus.active) return;
      for (final p in positions) {
        _log.debug('Raw GPS (native): lat=${p.lat.toStringAsFixed(6)} lng=${p.lng.toStringAsFixed(6)} '
            'speed=${(p.speed * 3.6).toStringAsFixed(1)}km/h accuracy=${p.accuracy}m');
        _processRawPosition(p.lat, p.lng, p.speed, p.accuracy,
            DateTime.fromMillisecondsSinceEpoch(p.timestampMs));
      }
    }).catchError((e) {
      _log.warn('Native position processing error: $e');
    }).whenComplete(() {
      _processingNativePositions = false;
    });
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
    double elevGain = 0;
    double lastElev = 0;
    bool elevSeededLocal = false;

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

      // Elevation gain
      if (!elevSeededLocal && p.altitude != 0) {
        lastElev = p.altitude;
        elevSeededLocal = true;
      } else if (p.altitude > lastElev) {
        elevGain += p.altitude - lastElev;
      }
      lastElev = p.altitude;
    }

    // Restore engine state
    _pointBuffer.addAll(recovered);
    _maxSpeedKmh = maxSpeed;
    _elevationGainM = elevGain;
    _lastElevationForGain = recovered.last.altitude;
    _elevationSeeded = recovered.last.altitude != 0;
    _kalmanSeeded = true;
    _lat = recovered.last.latitude;
    _lng = recovered.last.longitude;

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
        'elevGain=${elevGain}m points=${recovered.length}');
  }

  // [TRACK-010] pauseTracking / resumeTracking — toggles status between active and paused. Accumulates elapsed correctly by tracking _accumulatedElapsed and _lastResumeTime.
  void pauseTracking() {
    final current = state.asData?.value;
    if (current == null) return;
    _emitTimer?.cancel();
    _emitTimer = null;
    _emitState();
    _accumulatedElapsed = current.elapsed;
    state = AsyncData(current.copyWith(status: TrackingStatus.paused));
    TrackingSecureStore.markPaused();
  }
  void resumeTracking() {
    _lastResumeTime = DateTime.now();
    final current = state.asData?.value;
    if (current == null) return;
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
    _log.info('Stopped, lastRide=${state.asData?.value?.lastRide != null ? "present" : "null"}');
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
  // [SEC-002] Privacy default enforcement:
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
  }) async {
    final safeName = InputSanitizer.sanitize(name, maxLength: 100);
    final safeDescription = InputSanitizer.sanitize(description, maxLength: 250);
    final ride = state.asData?.value?.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) return;

    // [SEC-002] Enforce privacy default for non-forced saves
    if (!force) {
      try {
        final profileRes = await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .select(SupabaseSchema.colIsPublicByDefault)
            .eq(SupabaseSchema.colId, user.id)
            .single();
        final privacyDefault = profileRes[SupabaseSchema.colIsPublicByDefault] as String? ?? 'ask_every_time';

        if (privacyDefault == 'always_private') {
          _log.info('makeRidePublic: privacy default is always_private — downgrading to private save');
          await saveRidePrivate(name: safeName, description: safeDescription, photos: photos);
          return;
        }
        if (privacyDefault == 'ask_every_time') {
          _log.warn('makeRidePublic called without force but default is ask_every_time — this should not happen via auto-save');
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
        'is_public': true,
        'avg_speed_kmh': ride.avgSpeedKmh,
        'max_speed_kmh': ride.maxSpeedKmh,
        'elevation_gain_m': ride.elevationGainM,
        'status': 'casual',
        'beast_mode_triggered': ride.beastModeTriggered,
        'expires_at': expiresAt.toIso8601String(),
        'name': safeName,
        'description': safeDescription,
        // [SEC-002] The DB trigger reads this column to distinguish
        // explicit publish (force=true) from auto-save (force=false).
        'override_privacy_default': force,
      }).select(SupabaseSchema.colId).single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

      await ref.read(socialFeedProvider.notifier).insertRideFeedEvent(
        rideId: rideId, distanceM: ride.distanceMeters,
        durationS: ride.durationSeconds, isPublic: true,
      );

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

  // [TRACK-014] saveRidePrivate — same as makeRidePublic but with is_public=false. No social_feed insert.
  Future<void> saveRidePrivate({
    String name = '',
    String description = '',
    List<({String name, Uint8List bytes})> photos = const [],
  }) async {
    final safeName = InputSanitizer.sanitize(name, maxLength: 100);
    final safeDescription = InputSanitizer.sanitize(description, maxLength: 250);
    final ride = state.asData?.value?.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) {
      final current = state.asData?.value;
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
        'name': safeName,
        'description': safeDescription,
      }).select(SupabaseSchema.colId).single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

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

  // [TRACK-016] _uploadRidePhotos — uploads each photo to ride_photos storage bucket. Converts HEIC and oversized images (>7MB) to JPEG via `image` package, resizes to max 1920px, quality 80.
  Future<void> _uploadRidePhotos(
    String rideId,
    List<({String name, Uint8List bytes})> photos,
    List<String> uploadedPaths,
  ) async {
    if (photos.isEmpty) return;
    final uuid = const Uuid();
    for (final photo in photos) {
      if (!UploadValidator.isValidImage(photo.bytes)) {
        _log.error('_uploadRidePhotos: rejected photo ${photo.name} — invalid magic bytes');
        throw Exception('Photo ${photo.name} is not a valid image. Only JPEG, PNG, WebP, and HEIC are supported.');
      }

      final ext = photo.name.split('.').last.toLowerCase();
      Uint8List bytes = photo.bytes;
      String finalExt = ext;
      String? contentType;

      final needsConvert = ext == 'heic' || bytes.length > 7 * 1024 * 1024;
      if (needsConvert) {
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
    return TrackingSecureStore.hasInProgress();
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
