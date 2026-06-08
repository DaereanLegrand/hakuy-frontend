// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planned_route.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlannedRouteImpl _$$PlannedRouteImplFromJson(Map<String, dynamic> json) =>
    _$PlannedRouteImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      points: (json['points'] as List<dynamic>?)
              ?.map((e) => RoutePoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$PlannedRouteImplToJson(_$PlannedRouteImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'points': instance.points,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_$RoutePointImpl _$$RoutePointImplFromJson(Map<String, dynamic> json) =>
    _$RoutePointImpl(
      latitude: (json['lat'] as num).toDouble(),
      longitude: (json['lng'] as num).toDouble(),
      label: json['label'] as String? ?? 'waypoint',
    );

Map<String, dynamic> _$$RoutePointImplToJson(_$RoutePointImpl instance) =>
    <String, dynamic>{
      'lat': instance.latitude,
      'lng': instance.longitude,
      'label': instance.label,
    };
