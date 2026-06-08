// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prisma_cooldown.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrismaCooldownImpl _$$PrismaCooldownImplFromJson(Map<String, dynamic> json) =>
    _$PrismaCooldownImpl(
      prismaId: json['prisma_id'] as String,
      collectedAt: DateTime.parse(json['collected_at'] as String),
      respawnHours: (json['respawn_hours'] as num).toInt(),
    );

Map<String, dynamic> _$$PrismaCooldownImplToJson(
        _$PrismaCooldownImpl instance) =>
    <String, dynamic>{
      'prisma_id': instance.prismaId,
      'collected_at': instance.collectedAt.toIso8601String(),
      'respawn_hours': instance.respawnHours,
    };
