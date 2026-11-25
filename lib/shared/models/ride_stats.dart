// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_stats.freezed.dart';
part 'ride_stats.g.dart';

// [PROF-001]
@freezed
abstract class RideStats with _$RideStats {
  const factory RideStats({
    @Default(0) int totalRides,
    @Default(0.0) double totalDistanceM,
  }) = _RideStats;

  factory RideStats.fromJson(Map<String, dynamic> json) =>
      _$RideStatsFromJson(json);
}
