// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_invite.freezed.dart';
part 'group_invite.g.dart';

// [SOC-001]
@freezed
abstract class GroupInvite with _$GroupInvite {
  const factory GroupInvite({
    @JsonKey(name: 'id') required String membershipId,
    @JsonKey(name: 'group_id') required String groupId,
    @Default('member') String role,
    @JsonKey(name: 'group_name') String? groupName,
  }) = _GroupInvite;

  factory GroupInvite.fromJson(Map<String, dynamic> json) =>
      _$GroupInviteFromJson(json);
}
