import 'dart:math' as math;
import 'package:latlong2/latlong.dart';

const double _equatorialRadius = 6378137.0;
const double _radiansPerDegree = math.pi / 180.0;

class ProjectedPoint {
  final double x;
  final double y;

  const ProjectedPoint(this.x, this.y);
}

ProjectedPoint latLngToMeters(LatLng latLng) {
  final lngRad = latLng.longitude * _radiansPerDegree;
  final latRad = latLng.latitude * _radiansPerDegree;
  final x = lngRad * _equatorialRadius;
  final y = math.log(math.tan(math.pi / 4 + latRad / 2)) * _equatorialRadius;
  return ProjectedPoint(x, y);
}

LatLng metersToLatLng(double x, double y) {
  final lng = x / _equatorialRadius / _radiansPerDegree;
  final lat = math.atan((math.exp(y / _equatorialRadius) - math.exp(-y / _equatorialRadius)) / 2) / _radiansPerDegree;
  return LatLng(lat, lng);
}
