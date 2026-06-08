// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RideItemImpl _$$RideItemImplFromJson(Map<String, dynamic> json) =>
    _$RideItemImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      distanceM: (json['distance_m'] as num?)?.toDouble() ?? 0.0,
      durationS: (json['duration_s'] as num?)?.toInt() ?? 0,
      avgSpeedKmh: (json['avg_speed_kmh'] as num?)?.toDouble() ?? 0.0,
      maxSpeedKmh: (json['max_speed_kmh'] as num?)?.toDouble() ?? 0.0,
      elevationGainM: (json['elevation_gain_m'] as num?)?.toDouble() ?? 0.0,
      isPublic: json['is_public'] as bool? ?? false,
      isCompetition: json['is_competition'] as bool? ?? false,
      status: json['status'] as String? ?? 'casual',
      beastModeTriggered: json['beast_mode_triggered'] as bool? ?? false,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$RideItemImplToJson(_$RideItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'description': instance.description,
      'distance_m': instance.distanceM,
      'duration_s': instance.durationS,
      'avg_speed_kmh': instance.avgSpeedKmh,
      'max_speed_kmh': instance.maxSpeedKmh,
      'elevation_gain_m': instance.elevationGainM,
      'is_public': instance.isPublic,
      'is_competition': instance.isCompetition,
      'status': instance.status,
      'beast_mode_triggered': instance.beastModeTriggered,
      'started_at': instance.startedAt?.toIso8601String(),
      'expires_at': instance.expiresAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };
