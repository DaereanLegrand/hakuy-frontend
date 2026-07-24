import 'dart:math' as math;

import '../../core/utils/app_logger.dart';
import '../models/track_point.dart';

class LineSimplifier {
  LineSimplifier._();

  static final _log = AppLogger('LineSimplifier');

  static List<TrackPoint> simplify(List<TrackPoint> points, double epsilonMeters) {
    if (points.length <= 2) return List.from(points);

    final result = _simplifyRecursive(points, 0, points.length - 1, epsilonMeters);
    final saved = points.length - result.length;
    if (saved > 0) {
      _log.info('Douglas-Peucker: ${points.length} → ${result.length} points '
          '($saved saved, ${(saved / points.length * 100).toStringAsFixed(1)}%)');
    }
    return result;
  }

  static List<TrackPoint> _simplifyRecursive(
    List<TrackPoint> points,
    int start,
    int end,
    double epsilonMeters,
  ) {
    double dmax = 0;
    int index = start;

    for (int i = start + 1; i < end; i++) {
      final d = _perpendicularDistance(points[i], points[start], points[end]);
      if (d > dmax) {
        index = i;
        dmax = d;
      }
    }

    if (dmax > epsilonMeters) {
      final left = _simplifyRecursive(points, start, index, epsilonMeters);
      final right = _simplifyRecursive(points, index, end, epsilonMeters);
      return [...left.sublist(0, left.length - 1), ...right];
    } else {
      return [points[start], points[end]];
    }
  }

  static double _perpendicularDistance(
    TrackPoint point,
    TrackPoint lineStart,
    TrackPoint lineEnd,
  ) {
    final dx = lineEnd.longitude - lineStart.longitude;
    final dy = lineEnd.latitude - lineStart.latitude;
    final lengthSq = dx * dx + dy * dy;

    if (lengthSq == 0) {
      return _haversineMeters(point, lineStart);
    }

    final t = ((point.longitude - lineStart.longitude) * dx +
               (point.latitude - lineStart.latitude) * dy) /
        lengthSq;

    if (t < 0) return _haversineMeters(point, lineStart);
    if (t > 1) return _haversineMeters(point, lineEnd);

    final projLng = lineStart.longitude + t * dx;
    final projLat = lineStart.latitude + t * dy;

    return _haversineMeters(point, TrackPoint(
      latitude: projLat,
      longitude: projLng,
      speedKmh: 0,
      slopePct: 0,
      timestamp: point.timestamp,
    ));
  }

  static double _haversineMeters(TrackPoint a, TrackPoint b) {
    const r = 6371000;
    final dLat = (b.latitude - a.latitude) * math.pi / 180;
    final dLng = (b.longitude - a.longitude) * math.pi / 180;
    final sinDLat = math.sin(dLat / 2);
    final sinDLng = math.sin(dLng / 2);
    final aVal = sinDLat * sinDLat +
        math.cos(a.latitude * math.pi / 180) *
            math.cos(b.latitude * math.pi / 180) *
            sinDLng * sinDLng;
    final c = 2 * math.atan2(math.sqrt(aVal), math.sqrt(1 - aVal));
    return r * c;
  }
}
