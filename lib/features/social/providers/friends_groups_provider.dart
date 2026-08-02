import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/friend.dart';
import '../../../shared/models/friend_request.dart';
import '../../../shared/models/group_invite.dart';
import '../../../shared/models/user_search_result.dart';
import '../../../shared/models/vgroup.dart';
import '../../../shared/utils/input_sanitizer.dart';
import '../services/social_service.dart';
import 'friend_profile_provider.dart';

// [SOC-PRV-001] FriendsGroupsState — plain data, no loading/error
class FriendsGroupsState {
  final List<Friend> friends;
  final List<FriendRequest> friendRequests;
  final List<GroupInvite> groupInvites;
  final List<VGroup> myGroups;
  final List<UserSearchResult> blockedUsers;
  // [S-SOC-004] Non-blocking warning codes for partially loaded data
  // (e.g. 'friend_requests_partial' when some rows were dropped).
  final List<String> warnings;
  final DateTime? lastFetchedAt;

  const FriendsGroupsState({
    this.friends = const [],
    this.friendRequests = const [],
    this.groupInvites = const [],
    this.myGroups = const [],
    this.blockedUsers = const [],
    this.warnings = const [],
    this.lastFetchedAt,
  });

  FriendsGroupsState copyWith({
    List<Friend>? friends,
    List<FriendRequest>? friendRequests,
    List<GroupInvite>? groupInvites,
    List<VGroup>? myGroups,
    List<UserSearchResult>? blockedUsers,
    List<String>? warnings,
    DateTime? lastFetchedAt,
  }) =>
      FriendsGroupsState(
        friends: friends ?? this.friends,
        friendRequests: friendRequests ?? this.friendRequests,
        groupInvites: groupInvites ?? this.groupInvites,
        myGroups: myGroups ?? this.myGroups,
        blockedUsers: blockedUsers ?? this.blockedUsers,
        warnings: warnings ?? this.warnings,
        lastFetchedAt: lastFetchedAt ?? this.lastFetchedAt,
      );
}

// [SOC-PRV-002] FriendsGroupsNotifier
class FriendsGroupsNotifier extends AsyncNotifier<FriendsGroupsState> {
  final _log = AppLogger('FriendsGroups');
  final SocialService _service = SocialService();
  final Set<String> _processingActionIds = {};

  bool isProcessing(String id) => _processingActionIds.contains(id);

  @override
  Future<FriendsGroupsState> build() async {
    final results = await Future.wait([
      _service.getFriends(),
      _service.getFriendRequests(),
      _service.getGroupInvites(),
      _service.getMyGroups(),
      _service.getBlockedUsers(),
    ]);
    final friendRequests = results[1] as FriendRequestsResult;
    final state = FriendsGroupsState(
      friends: results[0] as List<Friend>,
      friendRequests: friendRequests.requests,
      groupInvites: results[2] as List<GroupInvite>,
      myGroups: results[3] as List<VGroup>,
      blockedUsers: results[4] as List<UserSearchResult>,
      // [S-SOC-004] Surface a non-blocking notice when some rows were dropped.
      warnings: friendRequests.dropped > 0 ? const ['friend_requests_partial'] : const [],
      lastFetchedAt: DateTime.now(),
    );
    _log.info('build: ${state.friends.length} friends, ${state.friendRequests.length} requests, ${state.myGroups.length} groups');
    return state;
  }

  Future<void> refreshAll() async {
    ref.invalidateSelf();
  }

  Future<void> refresh() async {
    final current = state.asData?.value;
    if (current?.lastFetchedAt != null &&
        DateTime.now().difference(current!.lastFetchedAt!).inSeconds < 15) {
      return;
    }
    ref.invalidateSelf();
  }

  // [S-CQ-006] Pull-to-refresh also invalidates per-friend profiles so names
  // and avatars refresh after a friend edits their profile (the previous
  // in-State cache was never invalidated).
  Future<void> refreshFriends() async {
    final current = state.asData?.value;
    if (current?.lastFetchedAt != null &&
        DateTime.now().difference(current!.lastFetchedAt!).inSeconds < 15) {
      return;
    }
    ref.invalidateSelf();
    ref.invalidate(friendProfileProvider);
  }

  Future<void> refreshGroups() async {
    final current = state.asData?.value;
    if (current?.lastFetchedAt != null &&
        DateTime.now().difference(current!.lastFetchedAt!).inSeconds < 15) {
      return;
    }
    ref.invalidateSelf();
  }

  // [S-SOC-002] Returns status string from the atomic send_friend_request RPC.
  // Caller screens check for 'accepted' to show the mutual request dialog.
  Future<String> sendFriendRequest(String userId) async {
    _log.info('sendFriendRequest: userId=$userId');
    final result = await _service.sendFriendRequest(userId);
    ref.invalidateSelf();
    return result;
  }

  Future<void> acceptFriendRequest(String friendshipId) async {
    _log.info('acceptFriendRequest: $friendshipId');
    _processingActionIds.add(friendshipId);
    try {
      await _service.acceptFriendRequest(friendshipId);
    } catch (e, st) {
      _log.error('acceptFriendRequest failed', e, st);
      rethrow;
    } finally {
      _processingActionIds.remove(friendshipId);
    }
    ref.invalidateSelf();
  }

  Future<void> declineFriendRequest(String friendshipId) async {
    _log.info('declineFriendRequest: $friendshipId');
    _processingActionIds.add(friendshipId);
    try {
      await _service.declineFriendRequest(friendshipId);
    } finally {
      _processingActionIds.remove(friendshipId);
    }
    ref.invalidateSelf();
  }

  Future<void> cancelFriendRequest(String friendshipId) async {
    _log.info('cancelFriendRequest: $friendshipId');
    _processingActionIds.add(friendshipId);
    try {
      await _service.declineFriendRequest(friendshipId);
    } finally {
      _processingActionIds.remove(friendshipId);
    }
    ref.invalidateSelf();
  }

  Future<void> removeFriend(String friendshipId) async {
    _log.info('removeFriend: $friendshipId');
    await _service.removeFriend(friendshipId);
    ref.invalidateSelf();
  }

  Future<void> blockUser(String userId) async {
    _log.info('blockUser: $userId');
    await _service.blockUser(userId);
    ref.invalidateSelf();
  }

  Future<void> unblockUser(String userId) async {
    _log.info('unblockUser: $userId');
    await _service.unblockUser(userId);
    ref.invalidateSelf();
  }

  Future<VGroup> createTeam(String name, String? description) async {
    final safeName = InputSanitizer.sanitize(name, maxLength: 50);
    final safeDesc = InputSanitizer.sanitizeOptional(description, maxLength: 250);
    _log.info('createTeam: name=$safeName');
    final group = await _service.createTeam(name: safeName, description: safeDesc);
    ref.invalidateSelf();
    return group;
  }

  Future<void> leaveTeam(String groupId) async {
    _log.info('leaveTeam: $groupId');
    await _service.leaveTeam(groupId);
    ref.invalidateSelf();
  }

  Future<void> acceptGroupInvite(String membershipId) async {
    _log.info('acceptGroupInvite: $membershipId');
    _processingActionIds.add(membershipId);
    try {
      await _service.acceptGroupInvite(membershipId);
    } catch (e, st) {
      _log.error('acceptGroupInvite failed', e, st);
      rethrow;
    } finally {
      _processingActionIds.remove(membershipId);
    }
    ref.invalidateSelf();
  }

  Future<void> declineGroupInvite(String membershipId) async {
    _log.info('declineGroupInvite: $membershipId');
    _processingActionIds.add(membershipId);
    try {
      await _service.declineGroupInvite(membershipId);
    } finally {
      _processingActionIds.remove(membershipId);
    }
    ref.invalidateSelf();
  }

  Future<void> kickMember(String groupId, String userId) async {
    _log.info('kickMember: group=$groupId userId=$userId');
    await _service.kickMember(groupId, userId);
    ref.invalidateSelf();
  }

  Future<void> transferAdmin(String groupId, String newAdminId) async {
    _log.info('transferAdmin: group=$groupId newAdmin=$newAdminId');
    await _service.transferAdmin(groupId, newAdminId);
    ref.invalidateSelf();
  }
}

// [SOC-PRV-003]
final friendsGroupsProvider = AsyncNotifierProvider<FriendsGroupsNotifier, FriendsGroupsState>(
  FriendsGroupsNotifier.new,
);
