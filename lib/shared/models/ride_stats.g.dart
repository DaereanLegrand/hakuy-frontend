// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RideStatsImpl _$$RideStatsImplFromJson(Map<String, dynamic> json) =>
    _$RideStatsImpl(
      totalRides: (json['totalRides'] as num?)?.toInt() ?? 0,
      totalDistanceM: (json['totalDistanceM'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$RideStatsImplToJson(_$RideStatsImpl instance) =>
    <String, dynamic>{
      'totalRides': instance.totalRides,
      'totalDistanceM': instance.totalDistanceM,
    };
