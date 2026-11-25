// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'track_point.dart';

part 'ride_summary.freezed.dart';
part 'ride_summary.g.dart';

// [TRACK-003]
@freezed
abstract class RideSummary with _$RideSummary {
  const factory RideSummary({
    @Default('') String rideId,
    required double distanceMeters,
    required int durationSeconds,
    required double avgSpeedKmh,
    required double maxSpeedKmh,
    required double elevationGainM,
    required bool beastModeTriggered,
    required DateTime startedAt,
    required DateTime endedAt,
    required List<TrackPoint> points,
  }) = _RideSummary;

  factory RideSummary.fromJson(Map<String, dynamic> json) =>
      _$RideSummaryFromJson(json);
}
