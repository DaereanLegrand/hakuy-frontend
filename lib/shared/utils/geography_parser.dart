import 'dart:typed_data';

import 'package:latlong2/latlong.dart';

import '../../core/utils/app_logger.dart';

final _log = AppLogger('GeographyParser');

LatLng parseGeography(dynamic raw) {
  if (raw == null) return const LatLng(0, 0);

  if (raw is Map<String, dynamic>) {
    final coords = raw['coordinates'] as List<dynamic>?;
    if (coords != null && coords.length >= 2) {
      final lat = (coords[1] as num).toDouble();
      final lng = (coords[0] as num).toDouble();
      return LatLng(lat, lng);
    }
    return const LatLng(0, 0);
  }

  if (raw is String) {
    try {
      final hex = raw.trim();
      if (hex.length < 42) return const LatLng(0, 0);
      if (hex.length % 2 != 0) return const LatLng(0, 0);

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

      if (geometryType != 1) return const LatLng(0, 0);

      int offset = 5;
      if (hasSrid) offset += 4;

      final x = byteData.getFloat64(offset, endian);
      final y = byteData.getFloat64(offset + 8, endian);

      return LatLng(y, x);
    } catch (_) {
      return const LatLng(0, 0);
    }
  }

  return const LatLng(0, 0);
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
    final points = coords.map((c) {
      final lng = (c[0] as num).toDouble();
      final lat = (c[1] as num).toDouble();
      return LatLng(lat, lng);
    }).toList();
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
      if (numPoints > 100000) {
        _log.warn('parseLineStringGeography: EWKB suspicious point count=$numPoints');
        return [];
      }
      offset += 4;

      final result = <LatLng>[];
      for (int i = 0; i < numPoints; i++) {
        final x = byteData.getFloat64(offset, endian);
        final y = byteData.getFloat64(offset + 8, endian);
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
