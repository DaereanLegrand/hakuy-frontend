// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vgroup.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VGroup _$VGroupFromJson(Map<String, dynamic> json) => _VGroup(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  coverUrl: json['cover_url'] as String?,
  createdByUserId: json['created_by_user_id'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  myRole: json['my_role'] as String?,
);

Map<String, dynamic> _$VGroupToJson(_VGroup instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'cover_url': instance.coverUrl,
  'created_by_user_id': instance.createdByUserId,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'my_role': instance.myRole,
};
