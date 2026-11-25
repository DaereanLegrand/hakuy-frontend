// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RideStats _$RideStatsFromJson(Map<String, dynamic> json) => _RideStats(
  totalRides: (json['totalRides'] as num?)?.toInt() ?? 0,
  totalDistanceM: (json['totalDistanceM'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$RideStatsToJson(_RideStats instance) =>
    <String, dynamic>{
      'totalRides': instance.totalRides,
      'totalDistanceM': instance.totalDistanceM,
    };
