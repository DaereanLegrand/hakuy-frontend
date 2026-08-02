import 'dart:typed_data';

import 'package:latlong2/latlong.dart';

import '../../core/utils/app_logger.dart';

final _log = AppLogger('GeographyParser');

// [S-SOC-009] Defensive cap on LineString points: ~10k points ≈ 3MB of LatLng
// objects. Previously 100k (~25-30MB) allowed crafted payloads to exhaust memory.
const int maxLineStringPoints = 10000;

// [S-CQ-007] / [S-SOC-009] WGS84 angular bounds (degrees). PostGIS geography
// only supports lon/lat coordinate systems (SRID 4326 and similar geodetic SRIDs),
// so latitudes beyond ±90° or longitudes beyond ±180° are always invalid.
bool _isValidCoordinate(double lat, double lng) {
  if (lat.isNaN || lng.isNaN || lat.isInfinite || lng.isInfinite) return false;
  return lat.abs() <= 90 && lng.abs() <= 180;
}

double? _toDoubleOrNull(dynamic v) => v is num ? v.toDouble() : null;

// [S-CQ-007] parseGeography — decodes PostGIS geography POINT columns (GeoJSON
// or EWKB hex). Returns null on ANY failure (never a fabricated LatLng(0,0),
// which is a real location in the Atlantic off Ghana).
LatLng? parseGeography(dynamic raw) {
  if (raw == null) {
    _log.warn('parseGeography: raw is null');
    return null;
  }

  if (raw is Map<String, dynamic>) {
    final type = raw['type'];
    if (type != null && type != 'Point') {
      _log.warn('parseGeography: unexpected GeoJSON type=$type');
      return null;
    }
    final coords = raw['coordinates'];
    if (coords is! List || coords.length < 2) {
      _log.warn('parseGeography: GeoJSON missing or short coordinates');
      return null;
    }
    final lng = _toDoubleOrNull(coords[0]);
    final lat = _toDoubleOrNull(coords[1]);
    if (lat == null || lng == null) {
      _log.warn('parseGeography: GeoJSON coordinates not numeric');
      return null;
    }
    if (!_isValidCoordinate(lat, lng)) {
      _log.warn('parseGeography: GeoJSON coordinate out of bounds lat=$lat lng=$lng');
      return null;
    }
    return LatLng(lat, lng);
  }

  if (raw is String) {
    try {
      final hex = raw.trim();
      if (hex.length < 42) {
        _log.warn('parseGeography: EWKB hex too short len=${hex.length}');
        return null;
      }
      if (hex.length % 2 != 0) {
        _log.warn('parseGeography: EWKB hex odd length');
        return null;
      }

      final bytes = <int>[];
      for (int i = 0; i < hex.length; i += 2) {
        bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
      }

      final byteData = ByteData.sublistView(Uint8List.fromList(bytes));
      final littleEndian = byteData.getUint8(0) == 1;
      final endian = littleEndian ? Endian.little : Endian.big;

      final type = byteData.getUint32(1, endian);
      final hasSrid = (type & 0x20000000) != 0;
      final geometryType = type & 0x0FFFFFFF;

      if (geometryType != 1) {
        _log.warn('parseGeography: EWKB unsupported type=$geometryType');
        return null;
      }

      int offset = 5;
      if (hasSrid) offset += 4;

      final x = byteData.getFloat64(offset, endian);
      final y = byteData.getFloat64(offset + 8, endian);

      if (!_isValidCoordinate(y, x)) {
        _log.warn('parseGeography: EWKB coordinate out of bounds lat=$y lng=$x');
        return null;
      }
      return LatLng(y, x);
    } catch (e, st) {
      _log.warn('parseGeography: EWKB parse failed', e, st);
      return null;
    }
  }

  _log.warn('parseGeography: unknown format type=${raw.runtimeType}');
  return null;
}

List<LatLng> parseLineStringGeography(dynamic raw) {
  if (raw == null) {
    _log.warn('parseLineStringGeography: raw is null');
    return [];
  }

  if (raw is Map<String, dynamic>) {
    if (raw['type'] != 'LineString') {
      _log.warn('parseLineStringGeography: unexpected GeoJSON type=${raw['type']}');
      return [];
    }
    final coords = raw['coordinates'] as List<dynamic>?;
    if (coords == null || coords.isEmpty) {
      _log.warn('parseLineStringGeography: GeoJSON has no coordinates');
      return [];
    }
    if (coords.length > maxLineStringPoints) {
      _log.warn('parseLineStringGeography: GeoJSON suspicious point count=${coords.length}');
      return [];
    }
    final points = <LatLng>[];
    for (final c in coords) {
      if (c is! List || c.length < 2) {
        _log.warn('parseLineStringGeography: GeoJSON malformed point=$c');
        return [];
      }
      final lng = _toDoubleOrNull(c[0]);
      final lat = _toDoubleOrNull(c[1]);
      if (lat == null || lng == null) {
        _log.warn('parseLineStringGeography: GeoJSON point not numeric=$c');
        return [];
      }
      if (!_isValidCoordinate(lat, lng)) {
        _log.warn('parseLineStringGeography: GeoJSON point out of bounds lat=$lat lng=$lng');
        return [];
      }
      points.add(LatLng(lat, lng));
    }
    _log.info('parseLineStringGeography: GeoJSON ${points.length} points');
    return points;
  }

  if (raw is String) {
    try {
      final hex = raw.trim();
      if (hex.length < 50) {
        _log.warn('parseLineStringGeography: EWKB hex too short len=${hex.length}');
        return [];
      }
      if (hex.length % 2 != 0) {
        _log.warn('parseLineStringGeography: EWKB hex odd length');
        return [];
      }

      final bytes = <int>[];
      for (int i = 0; i < hex.length; i += 2) {
        bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
      }

      final byteData = ByteData.sublistView(Uint8List.fromList(bytes));
      final littleEndian = byteData.getUint8(0) == 1;
      final endian = littleEndian ? Endian.little : Endian.big;

      final type = byteData.getUint32(1, endian);
      final hasSrid = (type & 0x20000000) != 0;
      final geometryType = type & 0x0FFFFFFF;

      if (geometryType != 2) {
        _log.warn('parseLineStringGeography: EWKB unsupported type=$geometryType');
        return [];
      }

      int offset = 5;
      if (hasSrid) offset += 4;

      final numPoints = byteData.getUint32(offset, endian);
      if (numPoints > maxLineStringPoints) {
        _log.warn('parseLineStringGeography: EWKB suspicious point count=$numPoints');
        return [];
      }
      offset += 4;

      final result = <LatLng>[];
      for (int i = 0; i < numPoints; i++) {
        final x = byteData.getFloat64(offset, endian);
        final y = byteData.getFloat64(offset + 8, endian);
        if (!_isValidCoordinate(y, x)) {
          _log.warn('parseLineStringGeography: EWKB point out of bounds lat=$y lng=$x');
          return [];
        }
        result.add(LatLng(y, x));
        offset += 16;
      }

      _log.info('parseLineStringGeography: EWKB ${result.length} points');
      return result;
    } catch (e, st) {
      _log.warn('parseLineStringGeography: EWKB parse failed', e, st);
      return [];
    }
  }

  _log.warn('parseLineStringGeography: unknown format type=${raw.runtimeType}');
  return [];
}
