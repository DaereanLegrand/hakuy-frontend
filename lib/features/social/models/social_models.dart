// [SOC-001] Social data models for Friends & Groups feature.
enum FriendshipStatus { pending, accepted, blocked }

enum GroupRole { member, group_admin, co_admin }

class Friendship {
  final String id;
  final String requesterId;
  final String addresseeId;
  final FriendshipStatus status;
  final DateTime createdAt;

  const Friendship({
    required this.id,
    required this.requesterId,
    required this.addresseeId,
    required this.status,
    required this.createdAt,
  });

  factory Friendship.fromJson(Map<String, dynamic> json) {
    return Friendship(
      id: json['id'] as String,
      requesterId: json['requester_id'] as String,
      addresseeId: json['addressee_id'] as String,
      status: parseStatus(json['status'] as String?),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  static FriendshipStatus parseStatus(String? s) {
    switch (s) {
      case 'accepted':
        return FriendshipStatus.accepted;
      case 'blocked':
        return FriendshipStatus.blocked;
      default:
        return FriendshipStatus.pending;
    }
  }
}

class VGroup {
  final String id;
  final String name;
  final String? description;
  final String? coverUrl;
  final String createdByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? myRole;
  final String? status;

  const VGroup({
    required this.id,
    required this.name,
    this.description,
    this.coverUrl,
    required this.createdByUserId,
    required this.createdAt,
    required this.updatedAt,
    this.myRole,
    this.status,
  });

  factory VGroup.fromJson(Map<String, dynamic> json, {String? myRole, String? status}) {
    return VGroup(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      coverUrl: json['cover_url'] as String?,
      createdByUserId: json['created_by_user_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      myRole: myRole ?? json['my_role'] as String?,
      status: status ?? json['status'] as String?,
    );
  }
}

class GroupMember {
  final String id;
  final String groupId;
  final String userId;
  final GroupRole role;
  final String status;
  final DateTime joinedAt;
  final String? username;
  final String? avatarUrl;

  const GroupMember({
    required this.id,
    required this.groupId,
    required this.userId,
    required this.role,
    required this.status,
    required this.joinedAt,
    this.username,
    this.avatarUrl,
  });

  factory GroupMember.fromJson(Map<String, dynamic> json) {
    final profile = json['profiles'] as Map<String, dynamic>?;
    return GroupMember(
      id: json['id'] as String,
      groupId: json['group_id'] as String,
      userId: json['user_id'] as String,
      role: _parseRole(json['role'] as String?),
      status: json['status'] as String? ?? 'active',
      joinedAt: DateTime.parse(json['joined_at'] as String),
      username: profile?['display_name'] as String? ?? json['username'] as String?,
      avatarUrl: profile?['avatar_url'] as String? ?? json['avatar_url'] as String?,
    );
  }

  static GroupRole _parseRole(String? s) {
    switch (s) {
      case 'group_admin':
        return GroupRole.group_admin;
      case 'co_admin':
        return GroupRole.co_admin;
      default:
        return GroupRole.member;
    }
  }
}

class UserSearchResult {
  final String id;
  final String username;
  final String? avatarUrl;
  final FriendshipStatus? friendshipStatus;

  const UserSearchResult({
    required this.id,
    required this.username,
    this.avatarUrl,
    this.friendshipStatus,
  });

  UserSearchResult copyWith({FriendshipStatus? friendshipStatus}) {
    return UserSearchResult(
      id: id,
      username: username,
      avatarUrl: avatarUrl,
      friendshipStatus: friendshipStatus ?? this.friendshipStatus,
    );
  }
}

class FriendRequest {
  final String type;
  final String friendshipId;
  final String userId;
  final DateTime createdAt;
  final String? username;
  final String? avatarUrl;

  const FriendRequest({
    required this.type,
    required this.friendshipId,
    required this.userId,
    required this.createdAt,
    this.username,
    this.avatarUrl,
  });

  bool get isReceived => type == 'received';
}

class GroupInvite {
  final String membershipId;
  final String groupId;
  final String role;
  final String groupName;

  const GroupInvite({
    required this.membershipId,
    required this.groupId,
    required this.role,
    required this.groupName,
  });

  factory GroupInvite.fromJson(Map<String, dynamic> json) {
    return GroupInvite(
      membershipId: json['id'] as String,
      groupId: json['group_id'] as String,
      role: json['role'] as String? ?? 'member',
      groupName: (json['groups'] as Map<String, dynamic>?)?['name'] as String? ?? json['group_name'] as String? ?? '',
    );
  }
}
