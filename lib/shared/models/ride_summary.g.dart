// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RideSummaryImpl _$$RideSummaryImplFromJson(Map<String, dynamic> json) =>
    _$RideSummaryImpl(
      rideId: json['rideId'] as String? ?? '',
      distanceMeters: (json['distanceMeters'] as num).toDouble(),
      durationSeconds: (json['durationSeconds'] as num).toInt(),
      avgSpeedKmh: (json['avgSpeedKmh'] as num).toDouble(),
      maxSpeedKmh: (json['maxSpeedKmh'] as num).toDouble(),
      elevationGainM: (json['elevationGainM'] as num).toDouble(),
      beastModeTriggered: json['beastModeTriggered'] as bool,
      startedAt: DateTime.parse(json['startedAt'] as String),
      endedAt: DateTime.parse(json['endedAt'] as String),
      points: (json['points'] as List<dynamic>)
          .map((e) => TrackPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RideSummaryImplToJson(_$RideSummaryImpl instance) =>
    <String, dynamic>{
      'rideId': instance.rideId,
      'distanceMeters': instance.distanceMeters,
      'durationSeconds': instance.durationSeconds,
      'avgSpeedKmh': instance.avgSpeedKmh,
      'maxSpeedKmh': instance.maxSpeedKmh,
      'elevationGainM': instance.elevationGainM,
      'beastModeTriggered': instance.beastModeTriggered,
      'startedAt': instance.startedAt.toIso8601String(),
      'endedAt': instance.endedAt.toIso8601String(),
      'points': instance.points,
    };
