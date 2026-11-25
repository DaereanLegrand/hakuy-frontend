// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_member.freezed.dart';
part 'group_member.g.dart';

// [SOC-001] Wire values are the DB enum text (`group_admin`, `co_admin`), so the
// identifiers must stay snake_case.
// ignore: constant_identifier_names
enum GroupRole { member, group_admin, co_admin }

@freezed
abstract class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    @JsonKey(name: 'group_id') required String groupId,
    @JsonKey(name: 'user_id') required String userId,
    @Default(GroupRole.member) GroupRole role,
    @Default('active') String status,
    @JsonKey(name: 'joined_at') required DateTime joinedAt,
    String? username,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}
