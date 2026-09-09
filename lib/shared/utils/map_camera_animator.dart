import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

// [CAM-001] Eased camera moves for flutter_map v7, which only exposes instant
// move()/fitCamera(). Reads the current MapCamera as the start point, computes
// an exact destination (CameraFit.fit when fitting bounds) and glides there
// with an AnimationController using an ease-in/out curve. A new request
// cancels the in-flight animation and restarts from the current camera.
class MapCameraAnimator {
  MapCameraAnimator({
    required TickerProvider vsync,
    required MapController controller,
  })  : _controller = controller,
        _animation = AnimationController(vsync: vsync) {
    _animation.addListener(_onTick);
  }

  final MapController _controller;
  final AnimationController _animation;

  Curve _curve = Curves.easeInOutCubic;
  double _startLat = 0;
  double _startLng = 0;
  double _startZoom = 0;
  double _endLat = 0;
  double _endLng = 0;
  double _zoomSpan = 0;

  bool get isRunning => _animation.isAnimating;

  void dispose() {
    _animation.dispose();
  }

  /// Glides to a target [center]/[zoom] (used by follow-user moves).
  Future<void> animateTo(
    LatLng center,
    double zoom, {
    Duration? duration,
    Curve curve = Curves.easeInOutCubic,
  }) async {
    final from = _tryCamera();
    if (from == null) {
      _controller.move(center, zoom);
      return;
    }
    await _run(
      startCenter: from.center,
      startZoom: from.zoom,
      endCenter: center,
      endZoom: zoom,
      duration: duration,
      curve: curve,
    );
  }

  /// Glides to the exact camera a [fit] would produce (bounds + padding +
  /// maxZoom), so it matches the previous instant fitCamera behaviour but
  /// animated.
  Future<void> animateFit(
    CameraFit fit, {
    Duration? duration,
    Curve curve = Curves.easeInOutCubic,
  }) async {
    final from = _tryCamera();
    if (from == null) {
      _controller.fitCamera(fit);
      return;
    }
    final target = fit.fit(from);
    await _run(
      startCenter: from.center,
      startZoom: from.zoom,
      endCenter: target.center,
      endZoom: target.zoom,
      duration: duration,
      curve: curve,
    );
  }

  MapCamera? _tryCamera() {
    try {
      return _controller.camera;
    } catch (_) {
      // Controller not attached to a laid-out FlutterMap yet.
      return null;
    }
  }

  Future<void> _run({
    required LatLng startCenter,
    required double startZoom,
    required LatLng endCenter,
    required double endZoom,
    Duration? duration,
    required Curve curve,
  }) async {
    _animation.stop();

    final moved = (startCenter.latitude - endCenter.latitude).abs() >= 1e-9 ||
        (startCenter.longitude - endCenter.longitude).abs() >= 1e-9 ||
        (startZoom - endZoom).abs() >= 1e-4;
    if (!moved) return;

    _curve = curve;
    _startLat = startCenter.latitude;
    _startLng = startCenter.longitude;
    _startZoom = startZoom;
    _endLat = endCenter.latitude;
    _endLng = endCenter.longitude;
    _zoomSpan = endZoom - startZoom;

    _animation.duration = duration ?? const Duration(milliseconds: 500);
    try {
      await _animation.forward(from: 0);
    } on TickerCanceled {
      // A newer camera request superseded this one — nothing to do.
    }
  }

  void _onTick() {
    final t = _curve.transform(_animation.value);
    _controller.move(
      LatLng(
        _startLat + (_endLat - _startLat) * t,
        _startLng + (_endLng - _startLng) * t,
      ),
      _startZoom + _zoomSpan * t,
    );
  }
}
