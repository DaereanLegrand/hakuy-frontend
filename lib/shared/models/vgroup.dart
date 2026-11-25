// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'vgroup.freezed.dart';
part 'vgroup.g.dart';

// [SOC-001]
@freezed
abstract class VGroup with _$VGroup {
  const factory VGroup({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: 'cover_url') String? coverUrl,
    @JsonKey(name: 'created_by_user_id') required String createdByUserId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'my_role') String? myRole,
  }) = _VGroup;

  factory VGroup.fromJson(Map<String, dynamic> json) =>
      _$VGroupFromJson(json);
}
