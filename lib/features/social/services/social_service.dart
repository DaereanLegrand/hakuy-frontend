import '../../../core/constants/supabase_schema.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/friend.dart';
import '../../../shared/models/friend_request.dart';
import '../../../shared/models/friendship.dart';
import '../../../shared/models/group_invite.dart';
import '../../../shared/models/group_member.dart';
import '../../../shared/models/profile.dart';
import '../../../shared/models/user_search_result.dart';
import '../../../shared/models/vgroup.dart';
import '../../../shared/services/supabase_config.dart';

class SocialService {
  static final _log = AppLogger('SocialService');

  static Map<String, dynamic> _cleanRow(dynamic row) => row as Map<String, dynamic>;
  static List<Map<String, dynamic>> _cleanRows(List<dynamic> rows) => rows.map(_cleanRow).toList();

  String get uid => SupabaseConfig.currentUser!.id;

  FriendshipStatus? _parseStatus(String? s) {
    switch (s) {
      case 'accepted': return FriendshipStatus.accepted;
      case 'blocked': return FriendshipStatus.blocked;
      case 'pending': return FriendshipStatus.pending;
      default: return null;
    }
  }

  Future<FriendshipStatus?> getFriendshipStatus(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colRequesterId}, ${SupabaseSchema.colAddresseeId}, ${SupabaseSchema.colFriendshipStatus}')
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$uid')
          .or('${SupabaseSchema.colRequesterId}.eq.$userId,${SupabaseSchema.colAddresseeId}.eq.$userId');
      final rows = res as List<dynamic>? ?? [];
      _log.info('getFriendshipStatus rows: ${rows.length} for uid=$uid userId=$userId');
      if (rows.isEmpty) return null;
      final bothMatch = rows.where((r) {
        final m = r as Map<String, dynamic>;
        return (m[SupabaseSchema.colRequesterId] == uid && m[SupabaseSchema.colAddresseeId] == userId) ||
            (m[SupabaseSchema.colRequesterId] == userId && m[SupabaseSchema.colAddresseeId] == uid);
      });
      _log.info('getFriendshipStatus bothMatch: ${bothMatch.length}');
      if (bothMatch.isEmpty) return null;
      final status = bothMatch.first[SupabaseSchema.colFriendshipStatus] as String?;
      _log.info('getFriendshipStatus status: $status');
      return _parseStatus(status);
    } catch (e) {
      _log.error('getFriendshipStatus error: $e');
      return null;
    }
  }

  Future<Friendship?> getFriendshipDetail(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select()
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$uid')
          .or('${SupabaseSchema.colRequesterId}.eq.$userId,${SupabaseSchema.colAddresseeId}.eq.$userId')
          .limit(1)
          .single();
      return Friendship.fromJson(res);
    } catch (_) {
      return null;
    }
  }

  Future<String?> getFriendshipIdForUser(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colId)
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$uid')
          .or('${SupabaseSchema.colRequesterId}.eq.$userId,${SupabaseSchema.colAddresseeId}.eq.$userId')
          .limit(1)
          .maybeSingle();
      final row = res;
      return row?[SupabaseSchema.colId] as String?;
    } catch (_) {
      return null;
    }
  }

  // [OPT-013] 1 query (no N+1) — view returns friendship_status + friendship_requester_id
  Future<List<UserSearchResult>> searchUsers(String query) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.userSearchView)
          .select('${SupabaseSchema.colId}, username, ${SupabaseSchema.colAvatarUrl}, friendship_status, friendship_requester_id')
          .ilike('username', '$query%')
          .neq(SupabaseSchema.colId, uid)
          .limit(50);
      final rows = _cleanRows(res as List<dynamic>? ?? []);
      return rows
          .map((m) {
            final u = UserSearchResult.fromJson(m);
            return u.copyWith(
              avatarUrl: SupabaseConfig.normalizeStorageUrl(u.avatarUrl),
            );
          })
          // [OPT-013] Filter sent-blocks in memory (no extra DB call)
          .where((u) => !_isSentBlock(u))
          .toList();
    } catch (e) {
      _log.error('searchUsers error: $e');
      return [];
    }
  }

  // [OPT-013] Skip users where current user is the blocker (sent block)
  bool _isSentBlock(UserSearchResult u) =>
      u.friendshipStatus == FriendshipStatus.blocked &&
      u.friendshipRequesterId == uid;

  Future<void> sendFriendRequest(String userId) async {
    final existingId = await getFriendshipIdForUser(userId);
    if (existingId != null) return;
    await SupabaseConfig.client.from(SupabaseSchema.friendships).insert({
      SupabaseSchema.colRequesterId: uid,
      SupabaseSchema.colAddresseeId: userId,
      SupabaseSchema.colFriendshipStatus: 'pending',
    });
  }

  Future<void> acceptFriendRequest(String friendshipId) async {
    await SupabaseConfig.client
        .from(SupabaseSchema.friendships)
        .update({SupabaseSchema.colFriendshipStatus: 'accepted'})
        .eq(SupabaseSchema.colId, friendshipId);
  }

  Future<void> declineFriendRequest(String friendshipId) async {
    await SupabaseConfig.client.from(SupabaseSchema.friendships).delete().eq(SupabaseSchema.colId, friendshipId);
  }

  Future<void> blockUser(String userId) async {
    final existingId = await getFriendshipIdForUser(userId);
    if (existingId != null) {
      await SupabaseConfig.client.from(SupabaseSchema.friendships).delete().eq(SupabaseSchema.colId, existingId);
    }
    await SupabaseConfig.client.from(SupabaseSchema.friendships).insert({
      SupabaseSchema.colRequesterId: uid,
      SupabaseSchema.colAddresseeId: userId,
      SupabaseSchema.colFriendshipStatus: 'blocked',
    });
  }

  Future<void> unblockUser(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colId)
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$uid')
          .or('${SupabaseSchema.colRequesterId}.eq.$userId,${SupabaseSchema.colAddresseeId}.eq.$userId')
          .eq(SupabaseSchema.colFriendshipStatus, 'blocked')
          .maybeSingle();
      final row = res;
      if (row != null) {
        await SupabaseConfig.client.from(SupabaseSchema.friendships).delete().eq(SupabaseSchema.colId, row[SupabaseSchema.colId] as String);
      }
    } catch (_) {}
  }

  Future<bool> getBlockStatus(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colId)
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$uid')
          .or('${SupabaseSchema.colRequesterId}.eq.$userId,${SupabaseSchema.colAddresseeId}.eq.$userId')
          .eq(SupabaseSchema.colFriendshipStatus, 'blocked')
          .maybeSingle();
      return res != null;
    } catch (_) {
      return false;
    }
  }

  Future<List<Friend>> getFriends() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colRequesterId}, ${SupabaseSchema.colAddresseeId}')
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$uid')
          .eq(SupabaseSchema.colFriendshipStatus, 'accepted');
      final rows = _cleanRows(res as List<dynamic>? ?? []);
      return rows.map((m) {
        final otherId = m[SupabaseSchema.colRequesterId] == uid
            ? m[SupabaseSchema.colAddresseeId] as String
            : m[SupabaseSchema.colRequesterId] as String;
        return Friend(
          friendshipId: m[SupabaseSchema.colId] as String,
          userId: otherId,
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> removeFriend(String friendshipId) async {
    await SupabaseConfig.client.from(SupabaseSchema.friendships).delete().eq(SupabaseSchema.colId, friendshipId);
  }

  Future<List<FriendRequest>> getFriendRequests() async {
    try {
      final received = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colRequesterId}, ${SupabaseSchema.colCreatedAt}, profiles!friendships_requester_id_fkey(${SupabaseSchema.colDisplayName}, ${SupabaseSchema.colAvatarUrl})')
          .eq(SupabaseSchema.colAddresseeId, uid)
          .eq(SupabaseSchema.colFriendshipStatus, 'pending');
      final sent = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colAddresseeId}, ${SupabaseSchema.colCreatedAt}, profiles!friendships_addressee_id_fkey(${SupabaseSchema.colDisplayName}, ${SupabaseSchema.colAvatarUrl})')
          .eq(SupabaseSchema.colRequesterId, uid)
          .eq(SupabaseSchema.colFriendshipStatus, 'pending');

      final result = <FriendRequest>[];
      for (final r in (received as List<dynamic>? ?? [])) {
        final m = r as Map<String, dynamic>;
        final profile = m[SupabaseSchema.profiles] as Map<String, dynamic>?;
        result.add(FriendRequest(
          type: 'received',
          friendshipId: m[SupabaseSchema.colId] as String,
          userId: m[SupabaseSchema.colRequesterId] as String,
          createdAt: DateTime.parse(m[SupabaseSchema.colCreatedAt] as String),
          username: profile?[SupabaseSchema.colDisplayName] as String?,
          avatarUrl: SupabaseConfig.normalizeStorageUrl(profile?[SupabaseSchema.colAvatarUrl] as String?),
        ));
      }
      for (final r in (sent as List<dynamic>? ?? [])) {
        final m = r as Map<String, dynamic>;
        final profile = m[SupabaseSchema.profiles] as Map<String, dynamic>?;
        result.add(FriendRequest(
          type: 'sent',
          friendshipId: m[SupabaseSchema.colId] as String,
          userId: m[SupabaseSchema.colAddresseeId] as String,
          createdAt: DateTime.parse(m[SupabaseSchema.colCreatedAt] as String),
          username: profile?[SupabaseSchema.colDisplayName] as String?,
          avatarUrl: SupabaseConfig.normalizeStorageUrl(profile?[SupabaseSchema.colAvatarUrl] as String?),
        ));
      }
      return result;
    } catch (e) {
      _log.error('getFriendRequests error: $e');
      return [];
    }
  }

  Future<List<UserSearchResult>> getBlockedUsers() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colAddresseeId)
          .eq(SupabaseSchema.colRequesterId, uid)
          .eq(SupabaseSchema.colFriendshipStatus, 'blocked');
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => UserSearchResult(id: (r as Map)[SupabaseSchema.colAddresseeId] as String, username: '')).toList();
    } catch (_) {
      return [];
    }
  }

  Future<VGroup> createTeam({
    required String name,
    String? description,
    String? coverUrl,
  }) async {
    final groupId = await SupabaseConfig.client.rpc(
      SupabaseSchema.createGroupAtomic,
      params: {
        'p_name': name,
        'p_description': description,
        'p_cover_url': coverUrl,
      },
    ) as String;
    return VGroup(
      id: groupId,
      name: name,
      description: description,
      coverUrl: coverUrl,
      createdByUserId: uid,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      myRole: 'group_admin',
    );
  }

  Future<VGroup?> getGroup(String groupId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.groups)
          .select('*, group_members!inner(${SupabaseSchema.colRole})')
          .eq(SupabaseSchema.colId, groupId)
          .eq('group_members.${SupabaseSchema.colUserId}', uid)
          .single();
      final m = res;
      final members = m[SupabaseSchema.groupMembers] as List<dynamic>? ?? [];
      final role = members.isNotEmpty ? (members.first as Map)[SupabaseSchema.colRole] as String? : null;
      final clean = Map<String, dynamic>.from(m);
      if (role != null) clean['my_role'] = role;
      return VGroup.fromJson(clean);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateGroup(String groupId, Map<String, dynamic> patch) async {
    await SupabaseConfig.client.from(SupabaseSchema.groups).update(patch).eq(SupabaseSchema.colId, groupId);
  }

  Future<List<VGroup>> getMyGroups() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.groups)
          .select('*, group_members!inner(${SupabaseSchema.colRole})')
          .eq('group_members.${SupabaseSchema.colUserId}', uid)
          .eq('group_members.${SupabaseSchema.colMemberStatus}', 'active');
      final rows = _cleanRows(res as List<dynamic>? ?? []);
      return rows.map((m) {
        final gm = (m[SupabaseSchema.groupMembers] as List<dynamic>?)?.first;
        final role = gm != null ? (gm as Map)[SupabaseSchema.colRole] as String? : null;
        final clean = Map<String, dynamic>.from(m);
        if (role != null) clean['my_role'] = role;
        return VGroup.fromJson(clean);
      }).toList();
    } catch (e) {
      _log.error('getMyGroups error: $e');
      return [];
    }
  }

  Future<List<GroupMember>> getGroupMembers(String groupId) async {
    try {
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.getGroupMembers,
        params: {'p_group_id': groupId},
      ) as List<dynamic>? ?? [];
      final rows = _cleanRows(res as List<dynamic>? ?? []);
      return rows.map((m) {
        final profile = m[SupabaseSchema.profiles] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        if (profile != null) {
          clean['username'] ??= profile[SupabaseSchema.colDisplayName];
          clean[SupabaseSchema.colAvatarUrl] ??= profile[SupabaseSchema.colAvatarUrl];
        }
        return GroupMember.fromJson(clean);
      }).toList();
    } catch (e) {
      _log.error('getGroupMembers error: $e');
      return [];
    }
  }

  Future<int> getUserGroupCount() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.groupMembers)
          .select(SupabaseSchema.colId)
          .eq(SupabaseSchema.colUserId, uid)
          .eq(SupabaseSchema.colRole, 'group_admin');
      return (res as List<dynamic>?)?.length ?? 0;
    } catch (_) {
      return 0;
    }
  }

  Future<List<GroupInvite>> getGroupInvites() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.groupMembers)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colGroupId}, ${SupabaseSchema.colRole}, groups(${SupabaseSchema.colName})')
          .eq(SupabaseSchema.colUserId, uid)
          .eq(SupabaseSchema.colMemberStatus, 'invited');
      final rows = _cleanRows(res as List<dynamic>? ?? []);
      _log.info('getGroupInvites raw: $rows');
      return rows.map((m) {
        final group = m[SupabaseSchema.groups] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        clean['group_name'] = group?[SupabaseSchema.colName] as String? ?? '';
        return GroupInvite.fromJson(clean);
      }).toList();
    } catch (e) {
      _log.error('getGroupInvites error: $e');
      return [];
    }
  }

  Future<void> acceptGroupInvite(String membershipId) async {
    await SupabaseConfig.client
        .from(SupabaseSchema.groupMembers)
        .update({SupabaseSchema.colMemberStatus: 'active'})
        .eq(SupabaseSchema.colId, membershipId);
  }

  Future<void> declineGroupInvite(String membershipId) async {
    await SupabaseConfig.client.from(SupabaseSchema.groupMembers).delete().eq(SupabaseSchema.colId, membershipId);
  }

  Future<void> joinGroup(String groupId) async {
    await SupabaseConfig.client.from(SupabaseSchema.groupMembers).insert({
      SupabaseSchema.colGroupId: groupId,
      SupabaseSchema.colUserId: uid,
      SupabaseSchema.colRole: 'member',
    });
  }

  Future<void> leaveTeam(String groupId) async {
    await SupabaseConfig.client.rpc(
      SupabaseSchema.leaveGroup,
      params: {'p_group_id': groupId},
    );
  }

  Future<void> inviteMember(String groupId, String userId) async {
    await SupabaseConfig.client.rpc(
      SupabaseSchema.inviteMember,
      params: {'p_group_id': groupId, 'p_user_id': userId},
    );
  }

  Future<void> kickMember(String groupId, String userId) async {
    await SupabaseConfig.client.rpc(
      SupabaseSchema.kickMember,
      params: {'p_group_id': groupId, 'p_user_id': userId},
    );
  }

  Future<void> transferAdmin(String groupId, String newAdminId) async {
    await SupabaseConfig.client.rpc(
      SupabaseSchema.transferAdmin,
      params: {'p_group_id': groupId, 'p_new_admin_id': newAdminId},
    );
  }

  Future<void> setMemberRole(String groupId, String userId, String role) async {
    await SupabaseConfig.client.rpc(
      SupabaseSchema.setMemberRole,
      params: {'p_group_id': groupId, 'p_user_id': userId, 'p_role': role},
    );
  }

  Future<Profile?> getUserProfile(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colDisplayName}, ${SupabaseSchema.colAvatarUrl}')
          .eq(SupabaseSchema.colId, userId)
          .single();
      final m = res as Map<String, dynamic>?;
      if (m == null) return null;
      final clean = Map<String, dynamic>.from(m);
      clean['displayName'] = clean.remove(SupabaseSchema.colDisplayName);
      clean['avatarUrl'] = clean.remove(SupabaseSchema.colAvatarUrl);
      if (clean['avatarUrl'] != null) {
        clean['avatarUrl'] = SupabaseConfig.normalizeStorageUrl(clean['avatarUrl'] as String?);
      }
      return Profile.fromJson(clean);
    } catch (_) {
      return null;
    }
  }
}
