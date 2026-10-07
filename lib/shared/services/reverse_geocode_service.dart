import 'dart:math' as math;
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:vector_tile/vector_tile.dart';

import 'qallariy_tiles.dart';

class ReverseGeocodeService {
  static const _baseUrl = 'https://tiles.qallariy.lat/20260603';
  static const _cityZoom = 12;
  static const _regionZoom = 7;
  static const _countryZoom = 3;

  static Future<String?> getPlace(double lat, double lng) async {
    final city = await _findPlace(lat, lng, _cityZoom, 'locality');
    if (city != null) return city;

    final borough = await _findPlace(lat, lng, _cityZoom, 'borough');
    if (borough != null) return borough;

    final region = await _findPlace(lat, lng, _regionZoom, 'region');
    if (region != null) return region;

    final country = await _findPlace(lat, lng, _countryZoom, 'country');
    if (country != null) return country;

    return null;
  }

  static Future<String?> _findPlace(
      double lat, double lng, int zoom, String kind) async {
    final (x, y) = _latLngToTileXY(lat, lng, zoom);
    final url = '$_baseUrl/$zoom/$x/$y.mvt';

    final bytes = await _fetchTile(url);
    if (bytes == null) return null;

    final tile = VectorTile.fromBytes(bytes: bytes);
    final placesLayer = tile.layers.cast<VectorTileLayer?>().firstWhere(
          (l) => l?.name == 'places',
          orElse: () => null,
        );
    if (placesLayer == null) return null;

    String? closestName;
    double closestDist = double.infinity;

    for (final feature in placesLayer.features) {
      final props = feature.decodeProperties();
      final featureKind = props['kind']?.dartStringValue;
      if (featureKind != kind) continue;

      if (feature.geometryType != GeometryType.Point) continue;
      feature.decodeGeometry();

      try {
        final geo = feature.toGeoJson<GeoJsonPoint>(x: x, y: y, z: zoom);
        if (geo == null || geo.geometry == null) continue;

        final coords = geo.geometry!.coordinates;
        if (coords.length < 2) continue;

        final placeLng = coords[0];
        final placeLat = coords[1];
        final dist = _haversine(lat, lng, placeLat, placeLng);

        if (dist < closestDist) {
          closestDist = dist;
          final name = props['name']?.dartStringValue;
          if (name != null && name.isNotEmpty) {
            closestName = name;
          }
        }
      } catch (_) {}
    }

    return closestName;
  }

  static Future<Uint8List?> _fetchTile(String url) async {
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': 'Hakuy/1.0', ...qallariyTileHeaders()},
      );
      if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
        return response.bodyBytes;
      }
    } catch (_) {}
    return null;
  }

  static (int x, int y) _latLngToTileXY(double lat, double lng, int zoom) {
    final n = math.pow(2, zoom);
    final x = ((lng + 180) / 360 * n).floor();
    final latRad = lat * math.pi / 180;
    final y = ((1 - math.log(math.tan(latRad) + 1 / math.cos(latRad)) / math.pi) / 2 * n).floor();
    return (x, y);
  }

  static double _haversine(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371000;
    final dLat = (lat2 - lat1) * math.pi / 180;
    final dLng = (lng2 - lng1) * math.pi / 180;
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1 * math.pi / 180) *
            math.cos(lat2 * math.pi / 180) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return r * c;
  }
}
