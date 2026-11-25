// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'track_point.freezed.dart';
part 'track_point.g.dart';

// [TRACK-001]
@freezed
abstract class TrackPoint with _$TrackPoint {
  const factory TrackPoint({
    required double latitude,
    required double longitude,
    @Default(0.0) double altitude,
    @JsonKey(name: 'speed_kmh') required double speedKmh,
    @JsonKey(name: 'slope_pct') required double slopePct,
    @Default(0.0) double intensity,
    @JsonKey(name: 'recorded_at') required DateTime timestamp,
  }) = _TrackPoint;

  factory TrackPoint.fromJson(Map<String, dynamic> json) =>
      _$TrackPointFromJson(json);
}
