import 'dart:math' show Point;
import 'dart:ui' show Offset, Size;

import 'package:latlong2/latlong.dart';

// [ALLC-031] Pure camera-framing math for the AlleyCat event map. Kept free of
// Flutter/flutter_map so every mode can be unit-tested: the map is divided by
// the HUD (top) and the station carousel (bottom), and content must be framed
// inside the strip that stays visible between them.
class AlleyCatCameraMath {
  AlleyCatCameraMath._();

  /// Centre of the region visible between the top [topInset] and bottom
  /// [bottomInset] chrome, in viewport coordinates. Used to park the rider in
  /// the middle of the *visible* map rather than the geometric centre (which
  /// the expanded carousel would cover).
  static Offset visibleCenter(
    Size viewport,
    double topInset,
    double bottomInset,
  ) {
    final visibleHeight = viewport.height - topInset - bottomInset;
    final h = visibleHeight < 1 ? 1.0 : visibleHeight;
    return Offset(viewport.width / 2, topInset + h / 2);
  }

  /// The camera centre to pass to `mapController.move` so [target] lands on
  /// [targetScreen] (viewport pixels) at [zoom].
  ///
  /// [project]/[unproject] map between LatLng and world pixels at a zoom, and
  /// [size] is the map's non-rotated viewport size (from `MapCamera`). Rotation
  /// is assumed zero (the AlleyCat map never rotates).
  static LatLng centerToPlaceTarget({
    required LatLng target,
    required Offset targetScreen,
    required double zoom,
    required Point<double> size,
    required Point<double> Function(LatLng, double) project,
    required LatLng Function(Point<double>, double) unproject,
  }) {
    final projTarget = project(target, zoom);
    final centerPx = Point<double>(
      projTarget.x - targetScreen.dx + size.x / 2,
      projTarget.y - targetScreen.dy + size.y / 2,
    );
    return unproject(centerPx, zoom);
  }
}
