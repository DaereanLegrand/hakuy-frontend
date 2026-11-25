// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speed_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SpeedEntry _$SpeedEntryFromJson(Map<String, dynamic> json) => _SpeedEntry(
  timestamp: DateTime.parse(json['timestamp'] as String),
  speed: (json['speed'] as num).toDouble(),
);

Map<String, dynamic> _$SpeedEntryToJson(_SpeedEntry instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'speed': instance.speed,
    };
