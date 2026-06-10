// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_zone.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrivacyZoneImpl _$$PrivacyZoneImplFromJson(Map<String, dynamic> json) =>
    _$PrivacyZoneImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      radiusM: (json['radius_m'] as num?)?.toDouble() ?? 100.0,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$$PrivacyZoneImplToJson(_$PrivacyZoneImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'radius_m': instance.radiusM,
      'is_active': instance.isActive,
    };
