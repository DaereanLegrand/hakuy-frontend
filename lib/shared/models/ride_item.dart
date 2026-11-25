// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_item.freezed.dart';
part 'ride_item.g.dart';

@freezed
abstract class RideItem with _$RideItem {
  const factory RideItem({
    required String id,
    @JsonKey(name: 'user_id') String? userId,
    String? name,
    String? description,
    @JsonKey(name: 'distance_m') @Default(0.0) double distanceM,
    @JsonKey(name: 'duration_s') @Default(0) int durationS,
    @JsonKey(name: 'avg_speed_kmh') @Default(0.0) double avgSpeedKmh,
    @JsonKey(name: 'max_speed_kmh') @Default(0.0) double maxSpeedKmh,
    @JsonKey(name: 'elevation_gain_m') @Default(0.0) double elevationGainM,
    @JsonKey(name: 'visibility') @Default('only_me') String visibility,
    @JsonKey(name: 'is_public') @Default(false) bool isPublic,
    @JsonKey(name: 'is_competition') @Default(false) bool isCompetition,
    @Default('casual') String status,
    @JsonKey(name: 'beast_mode_triggered') @Default(false) bool beastModeTriggered,
    @JsonKey(name: 'started_at') DateTime? startedAt,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _RideItem;

  factory RideItem.fromJson(Map<String, dynamic> json) =>
      _$RideItemFromJson(json);
}
