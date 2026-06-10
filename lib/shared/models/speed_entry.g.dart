// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speed_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SpeedEntryImpl _$$SpeedEntryImplFromJson(Map<String, dynamic> json) =>
    _$SpeedEntryImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      speed: (json['speed'] as num).toDouble(),
    );

Map<String, dynamic> _$$SpeedEntryImplToJson(_$SpeedEntryImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'speed': instance.speed,
    };
