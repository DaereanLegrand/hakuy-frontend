import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image/image.dart' as img;
import 'package:juega/generated/l10n/app_localizations.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/ios_location_service.dart';
import '../../../shared/services/supabase_config.dart';
import '../../social/providers/social_feed_provider.dart';
import '../models/track_point.dart';

final _log = AppLogger('Tracking');

// [TRACK-002] _SpeedEntry — timestamped speed value used for the 5-second rolling speed window.
class _SpeedEntry {
  final DateTime t;
  final double s;
  _SpeedEntry(this.t, this.s);
}

// [TRACK-003] RideSummary — in-memory model for a completed ride (distance, duration, speed, elevation, points). Used as lastRide in TrackingState until saved/published.
class RideSummary {
  final String rideId; // set by DB insert, empty until save/publish
  final double distanceMeters;
  final int durationSeconds;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final double elevationGainM;
  final bool beastModeTriggered;
  final DateTime startedAt;
  final DateTime endedAt;
  final List<TrackPoint> points;

  const RideSummary({
    this.rideId = '',
    required this.distanceMeters,
    required this.durationSeconds,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.elevationGainM,
    required this.beastModeTriggered,
    required this.startedAt,
    required this.endedAt,
    required this.points,
  });
}

// [TRACK-004] TrackingStatus — idle | active | paused lifecycle states.
enum TrackingStatus { idle, active, paused }

// [TRACK-005] TrackingState — immutable state model holding all tracking runtime data: points, speed, slope, intensity, distance, altitude, elapsed, beast mode, saving, lastRide.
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
    this.currentAltitude = 0,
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
    double? currentAltitude,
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
        currentAltitude:  currentAltitude  ?? this.currentAltitude,
        elapsed:          elapsed          ?? this.elapsed,
        beastModeActive:  beastModeActive  ?? this.beastModeActive,
        error:            error            ?? this.error,
        saving:           saving           ?? this.saving,
        lastRide:         clearLastRide ? null : (lastRide ?? this.lastRide),
      );
}

// [TRACK-006] TrackingNotifier — StateNotifier managing GPS+barometer streams, Kalman filtering, speed smoothing, beast mode detection, ride persistence (save/publish/discard), and photo upload.
// [TRACK-007] — removed (retired, do not reuse)
class TrackingNotifier extends StateNotifier<TrackingState> {
  TrackingNotifier(this._ref) : super(const TrackingState());

  final Ref _ref;
  AppLocalizations? _l10n;

  void setL10n(AppLocalizations l10n) {
    _l10n = l10n;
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
  final List<_SpeedEntry> _speedTimeWindow = [];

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
    _lat = 0; _lng = 0;

    // Mark in-progress locally
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('tracking_in_progress', true);
    await prefs.setString('tracking_started_at', _startedAt!.toIso8601String());
    _log.sync('startTracking() — prefs written, about to update state');

    state = state.copyWith(
      status: TrackingStatus.active,
      points: const [],
      distanceMeters: 0,
      elapsed: Duration.zero,
      error: null,
      saving: false,
    );

    try {
      if (Platform.isIOS) {
        await IosLocationService.start();
        _log.sync('startTracking() — iOS native location started');
      } else {
        _log.sync('startTracking() — about to start GPS stream');
        _positionSub = Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: AppConstants.minDistanceFilterMeters,
          ),
        ).listen(
          _onPosition,
          onError: (e) {
            _log.error('GPS stream error: $e');
            state = state.copyWith(error: _l10n!.gpsError(e.toString()));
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
        if (state.status == TrackingStatus.active && _lastResumeTime != null) {
          state = state.copyWith(
            elapsed: _accumulatedElapsed + DateTime.now().difference(_lastResumeTime!),
          );
        }
        if (Platform.isIOS && state.status == TrackingStatus.active) {
          _processNativePositions();
        }
      });

      try {
        FlutterBackgroundService().startService();
        _log.sync('startTracking() — background service started');
      } catch (e) {
        _log.warn('Background service start failed (tracking continues): $e');
      }

      _log.sync('startTracking() — all streams started successfully');
    } catch (e) {
      _log.error('Failed to start streams: $e');
      state = state.copyWith(
        status: TrackingStatus.idle,
        error: _l10n!.trackingStartError(e.toString()),
      );
      _log.sync('startTracking() — CAUGHT ERROR, returning to idle');
    }
  }

  // [TRACK-009] _onPosition — per-position processing: delegates to _processRawPosition.
  void _onPosition(Position pos) {
    _log.info('Raw GPS: lat=${pos.latitude.toStringAsFixed(6)} lng=${pos.longitude.toStringAsFixed(6)} '
        'speed=${(pos.speed * 3.6).toStringAsFixed(1)}km/h accuracy=${pos.accuracy}m');

    _processRawPosition(pos.latitude, pos.longitude, pos.speed,
        pos.accuracy, pos.timestamp);
  }

  void _processRawPosition(
    double latitude, double longitude, double speedMs, double accuracy,
    DateTime timestamp,
  ) {
    if (!_kalmanSeeded) {
      _lat = latitude;
      _lng = longitude;
      _kalmanSeeded = true;
      _kalmanP = 1;
      _log.info('Kalman seeded: lat=$_lat lng=$_lng');
    } else {
      _kalmanP += _kalmanQ;
      _kalmanK  = _kalmanP / (_kalmanP + _kalmanR);
      _lat      = _lat + _kalmanK * (latitude  - _lat);
      _lng      = _lng + _kalmanK * (longitude - _lng);
      _kalmanP  = (1 - _kalmanK) * _kalmanP;
    }

    // 5-second rolling speed
    final rawSpeed = speedMs * 3.6;
    _speedTimeWindow.add(_SpeedEntry(timestamp, rawSpeed));
    _speedTimeWindow.removeWhere((e) => timestamp.difference(e.t).inSeconds > 5);
    final smoothSpeed = _speedTimeWindow.isEmpty
        ? rawSpeed
        : _speedTimeWindow.map((e) => e.s).reduce((a, b) => a + b) / _speedTimeWindow.length;

    _log.info('Speed window: ${_speedTimeWindow.length} entries, smooth=$smoothSpeed');
    if (smoothSpeed > _maxSpeedKmh) _maxSpeedKmh = smoothSpeed;

    // Slope from barometer
    double slope = 0;
    if (state.points.isNotEmpty && _lastAltitude != 0) {
      final lastPt = state.points.last;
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
    if (isBeast != state.beastModeActive) {
      _ref.read(themeProvider.notifier).setBeastMode(isBeast);
    }

    double newDist = state.distanceMeters;
    if (state.points.isNotEmpty) {
      final last = state.points.last;
      final delta = Geolocator.distanceBetween(last.latitude, last.longitude, _lat, _lng);
      newDist += delta;
      _log.info('Distance delta=${delta.toStringAsFixed(1)}m total=${newDist.toStringAsFixed(1)}m');
    }

    final point = TrackPoint(
      latitude: _lat, longitude: _lng, altitude: _currentAltitude,
      speedKmh: smoothSpeed, slopePct: slope, intensity: intensity, timestamp: timestamp,
    );

    state = state.copyWith(
      points: [...state.points, point],
      currentSpeedKmh: smoothSpeed, currentSlopePct: slope,
      currentIntensity: intensity, distanceMeters: newDist,
      currentAltitude: _currentAltitude,
      beastModeActive: isBeast,
    );
  }

  // [TRACK-024] _processNativePositions — polls the native iOS location buffer and delegates each point to _processRawPosition.
  void _processNativePositions() {
    if (_processingNativePositions) return;
    _processingNativePositions = true;
    IosLocationService.getPositions().then((positions) {
      if (state.status != TrackingStatus.active) return;
      for (final p in positions) {
        _log.info('Raw GPS (native): lat=${p.lat.toStringAsFixed(6)} lng=${p.lng.toStringAsFixed(6)} '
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

  // [TRACK-010] pauseTracking / resumeTracking — toggles status between active and paused. Accumulates elapsed correctly by tracking _accumulatedElapsed and _lastResumeTime.
  void pauseTracking() {
    _accumulatedElapsed = state.elapsed;
    state = state.copyWith(status: TrackingStatus.paused);
  }
  void resumeTracking() {
    _lastResumeTime = DateTime.now();
    state = state.copyWith(status: TrackingStatus.active);
  }

  // [TRACK-011] stopTracking — cancels all streams, computes RideSummary from in-memory points, disables Beast Mode, clears tracking_in_progress pref.
  Future<void> stopTracking() async {
    _log.info('Stopping, points count=${state.points.length}');

    await _positionSub?.cancel();
    await _barometerSub?.cancel();
    _timer?.cancel();

    if (Platform.isIOS) {
      await IosLocationService.stop();
      try {
        final remaining = await IosLocationService.getPositions();
        for (final p in remaining) {
          _processRawPosition(p.lat, p.lng, p.speed, p.accuracy,
              DateTime.fromMillisecondsSinceEpoch(p.timestampMs));
        }
      } catch (e) {
        _log.warn('Error draining final native positions: $e');
      }
    }

    // Compute ride summary in-memory
    final endedAt = DateTime.now();
    final avgSpeed = state.points.isEmpty ? 0.0
        : state.points.map((p) => p.speedKmh).reduce((a, b) => a + b) / state.points.length;

    if (state.points.isNotEmpty) {
      state = state.copyWith(lastRide: RideSummary(
        distanceMeters: state.distanceMeters,
        durationSeconds: state.elapsed.inSeconds,
        avgSpeedKmh: avgSpeed,
        maxSpeedKmh: _maxSpeedKmh,
        elevationGainM: _elevationGainM,
        beastModeTriggered: _beastModeEverTriggered,
        startedAt: _startedAt!,
        endedAt: endedAt,
        points: List.from(state.points),
      ));
      _log.info('lastRide computed: dist=${state.distanceMeters}m');
    }

    _speedTimeWindow.clear();
    _ref.read(themeProvider.notifier).setBeastMode(false);

    state = state.copyWith(
      status: TrackingStatus.idle,
      saving: false,
      lastRide: state.lastRide,
      error: state.error,
    );

    // Clear local in-progress flag
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('tracking_in_progress', false);

    try {
      FlutterBackgroundService().invoke('stop');
    } catch (_) {}
    _log.info('Stopped, lastRide=${state.lastRide != null ? "present" : "null"}');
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
        await SupabaseConfig.client.from('trail_segments').insert(rows);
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
    final ride = state.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) return;

    _log.info('makeRidePublic: name="$name" desc="$description" photos=${photos.length}');

    state = state.copyWith(saving: true);
    String? rideId;
    final photoPaths = <String>[];
    try {
      rideId = const Uuid().v4();
      final coordsStr = ride.points.map((p) => '${p.longitude} ${p.latitude}').join(',');
      final routeWkt = 'LINESTRING($coordsStr)';
      final expiresAt = ride.endedAt.add(Duration(days: AppConstants.trailExpiryDays));

      await SupabaseConfig.client.from('rides').insert({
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
      }).select('id').single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

      await _ref.read(socialFeedProvider.notifier).insertRideFeedEvent(
        rideId: rideId, distanceM: ride.distanceMeters,
        durationS: ride.durationSeconds, isPublic: true,
      );

      state = state.copyWith(saving: false, clearLastRide: true);
      _log.info('Ride published: $rideId');
    } catch (e) {
      _log.error('makeRidePublic error: $e');
      if (rideId != null) {
        await _cleanupRide(rideId, photoPaths);
      }
      state = state.copyWith(saving: false, error: _l10n!.ridePublishError(e.toString()));
    }
  }

  // [TRACK-014] saveRidePrivate — same as makeRidePublic but with is_public=false. No social_feed insert.
  Future<void> saveRidePrivate({
    String name = '',
    String description = '',
    List<({String name, Uint8List bytes})> photos = const [],
  }) async {
    final ride = state.lastRide;
    final user = SupabaseConfig.currentUser;
    if (ride == null || user == null) {
      state = state.copyWith(clearLastRide: true);
      return;
    }

    _log.info('saveRidePrivate: name="$name" desc="$description" photos=${photos.length}');

    state = state.copyWith(saving: true);
    String? rideId;
    final photoPaths = <String>[];
    try {
      rideId = const Uuid().v4();
      final coordsStr = ride.points.map((p) => '${p.longitude} ${p.latitude}').join(',');
      final routeWkt = 'LINESTRING($coordsStr)';
      final expiresAt = ride.endedAt.add(Duration(days: AppConstants.trailExpiryDays));

      await SupabaseConfig.client.from('rides').insert({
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
      }).select('id').single();

      await _uploadRidePhotos(rideId, photos, photoPaths);
      await _insertAllSegments(rideId, ride.points);

      state = state.copyWith(saving: false, clearLastRide: true);
      _log.info('Ride saved privately: $rideId');
    } catch (e) {
      _log.error('saveRidePrivate error: $e');
      if (rideId != null) {
        await _cleanupRide(rideId, photoPaths);
      }
      state = state.copyWith(saving: false, error: _l10n!.rideSaveError(e.toString()));
    }
  }

  // [TRACK-015] discardRide — clears lastRide from state without persisting anything.
  void discardRide() {
    _log.info('discardRide');
    state = state.copyWith(clearLastRide: true);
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
      final publicUrl = SupabaseConfig.client.storage.from('ride_photos').getPublicUrl(path);
      await SupabaseConfig.client.storage.from('ride_photos')
          .uploadBinary(path, bytes, fileOptions: fileOptions);
      await SupabaseConfig.client.from('ride_photos').insert({
        'ride_id': rideId, 'photo_url': publicUrl,
      });
      uploadedPaths.add(path);
    }
    _log.info('Uploaded ${photos.length} photos for ride $rideId');
  }

  // [TRACK-017] _cleanupRide — rollback helper that deletes the ride row and removes uploaded photos on publish/save failure.
  Future<void> _cleanupRide(String rideId, List<String> photoPaths) async {
    try {
      await SupabaseConfig.client.from('rides').delete().eq('id', rideId);
    } catch (_) {}
    if (photoPaths.isNotEmpty) {
      try {
        await SupabaseConfig.client.storage.from('ride_photos').remove(photoPaths);
      } catch (_) {}
    }
  }

  // [TRACK-018] hasActiveRide — static check if a tracking session was in progress (used for crash recovery across app restarts).
  static Future<bool> hasActiveRide() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('tracking_in_progress') ?? false;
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

  @override
  void dispose() {
    _positionSub?.cancel();
    _barometerSub?.cancel();
    _timer?.cancel();
    super.dispose();
  }
}

// [TRACK-022] trackingProvider — Riverpod StateNotifierProvider for TrackingNotifier/TrackingState.
final trackingProvider = StateNotifierProvider<TrackingNotifier, TrackingState>(
  (ref) => TrackingNotifier(ref),
);
