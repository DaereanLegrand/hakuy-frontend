// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'friendship.dart';

part 'user_search_result.freezed.dart';
part 'user_search_result.g.dart';

// [SOC-001]
@freezed
abstract class UserSearchResult with _$UserSearchResult {
  const factory UserSearchResult({
    required String id,
    String? username,
    String? handle,
    @JsonKey(name: 'profile_visibility') @Default('public') String profileVisibility,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'friendship_status') FriendshipStatus? friendshipStatus,
    @JsonKey(name: 'friendship_requester_id') String? friendshipRequesterId, // [OPT-013]
  }) = _UserSearchResult;

  factory UserSearchResult.fromJson(Map<String, dynamic> json) =>
      _$UserSearchResultFromJson(json);
}

extension UserSearchResultDisplay on UserSearchResult {
  /// [WS3] Prefer the decrypted display name; fall back to `@handle` when the
  /// profile is private and the caller cannot see the name.
  String get displayLabel {
    final name = username;
    if (name != null && name.isNotEmpty) return name;
    final h = handle;
    if (h != null && h.isNotEmpty) return '@$h';
    return '';
  }
}
