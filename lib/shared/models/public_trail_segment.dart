// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

import '../utils/geography_parser.dart';

part 'public_trail_segment.freezed.dart';

@freezed
// [MAPD-005]
sealed class PublicTrailSegment with _$PublicTrailSegment {
  const factory PublicTrailSegment({
    required String id,
    @JsonKey(name: 'ride_id') required String rideId,
    // [S-CQ-007] Nullable — parseGeography now returns null on failure instead
    // of fabricating LatLng(0,0).
    @JsonKey(fromJson: _parseGeography) required LatLng? point,
    @JsonKey(name: 'speed_kmh') @Default(0.0) double speedKmh,
    @JsonKey(name: 'slope_pct') @Default(0.0) double slopePct,
    @Default(0.0) double intensity,
  }) = _PublicTrailSegment;

  factory PublicTrailSegment.fromJson(Map<String, dynamic> json) {
    return PublicTrailSegment(
      id: json['id'] as String,
      rideId: json['ride_id'] as String,
      point: _parseGeography(json['point']),
      speedKmh: (json['speed_kmh'] as num?)?.toDouble() ?? 0,
      slopePct: (json['slope_pct'] as num?)?.toDouble() ?? 0,
      intensity: (json['intensity'] as num?)?.toDouble() ?? 0,
    );
  }
}

// [S-CQ-007]
LatLng? _parseGeography(dynamic raw) => parseGeography(raw);
