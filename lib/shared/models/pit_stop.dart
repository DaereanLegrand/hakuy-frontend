// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

import '../../core/constants/app_constants.dart';
import '../utils/geography_parser.dart';

part 'pit_stop.freezed.dart';

@freezed
// [MAPD-002]
class PitStop with _$PitStop {
  const factory PitStop({
    required String id,
    @JsonKey(fromJson: _parseGeography) required LatLng location,
    required String name,
    @Default('casual') String type,
    @JsonKey(name: 'challenge_description') String? challengeDescription,
    @JsonKey(name: 'radius_m') @Default(AppConstants.pitStopCheckInRadiusMeters) double radiusM,
  }) = _PitStop;

  factory PitStop.fromJson(Map<String, dynamic> json) {
    return PitStop(
      id: json['id'] as String,
      location: _parseGeography(json['location']),
      name: json['name'] as String? ?? 'Pit Stop',
      type: json['type'] as String? ?? 'casual',
      challengeDescription: json['challenge_description'] as String?,
      radiusM: (json['radius_m'] as num?)?.toDouble() ?? AppConstants.pitStopCheckInRadiusMeters,
    );
  }
}

LatLng _parseGeography(dynamic raw) => parseGeography(raw);
