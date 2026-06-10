// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrackPointImpl _$$TrackPointImplFromJson(Map<String, dynamic> json) =>
    _$TrackPointImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      altitude: (json['altitude'] as num?)?.toDouble() ?? 0.0,
      speedKmh: (json['speed_kmh'] as num).toDouble(),
      slopePct: (json['slope_pct'] as num).toDouble(),
      intensity: (json['intensity'] as num?)?.toDouble() ?? 0.0,
      timestamp: DateTime.parse(json['recorded_at'] as String),
    );

Map<String, dynamic> _$$TrackPointImplToJson(_$TrackPointImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'altitude': instance.altitude,
      'speed_kmh': instance.speedKmh,
      'slope_pct': instance.slopePct,
      'intensity': instance.intensity,
      'recorded_at': instance.timestamp.toIso8601String(),
    };
