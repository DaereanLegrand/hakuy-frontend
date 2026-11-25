import 'dart:math' as math;

import '../../../shared/models/privacy_zone.dart';

/// A visible-coordinate filter run entirely on device (D4). The server never
/// learns a zone's location or radius; it returns the plaintext public-route
/// points and the device drops the ones inside an active zone.
///
/// Directions (D1): a [PrivacyZone] hides any coordinate within its
/// [PrivacyZone.radiusM] metres of its centre.
class PrivacyZoneEvaluator {
  const PrivacyZoneEvaluator({required this.zones});

  final List<PrivacyZone> zones;

  static const double _earthRadiusM = 6371000.0;

  /// True when [lat]/[lng] falls inside any active zone. Inactive zones and
  /// zones with a non-positive radius never hide anything.
  bool isHidden(double lat, double lng) {
    for (final zone in zones) {
      if (!zone.isActive || zone.radiusM <= 0) continue;
      if (distanceMeters(lat, lng, zone.latitude, zone.longitude) <=
          zone.radiusM) {
        return true;
      }
    }
    return false;
  }

  /// Returns the subset of [points] that must NOT be drawn, in input order.
  List<({double lat, double lng})> hiddenFrom(
    List<({double lat, double lng})> points,
  ) =>
      points.where((p) => isHidden(p.lat, p.lng)).toList();

  /// Returns [points] with the hidden ones removed. Consecutive survivors keep
  /// their order, so a polyline drawn from the result simply skips inside-zone
  /// segments.
  List<({double lat, double lng})> filterVisible(
    List<({double lat, double lng})> points,
  ) =>
      points.where((p) => !isHidden(p.lat, p.lng)).toList();

  /// Great-circle distance in metres (haversine). Accurate to a few metres at
  /// the scales a privacy zone uses (≤ 5 km).
  static double distanceMeters(double lat1, double lng1, double lat2, double lng2) {
    final dLat = _radians(lat2 - lat1);
    final dLng = _radians(lng2 - lng1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_radians(lat1)) *
            math.cos(_radians(lat2)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    return 2 * _earthRadiusM * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  static double _radians(double deg) => deg * math.pi / 180.0;
}
