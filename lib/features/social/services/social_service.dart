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

// [S-SOC-004] Result of getFriendRequests — the parsed requests plus the count
// of malformed rows dropped defensively instead of crashing the UI.
class FriendRequestsResult {
  final List<FriendRequest> requests;
  final int dropped;

  const FriendRequestsResult({required this.requests, this.dropped = 0});
}

class SocialService {
  static final _log = AppLogger('SocialService');

  // [S-SOC-004] Safe row parsing — never throws, never fabricates values.
  // Returns the row as Map<String, dynamic>, or null for anything else.
  static Map<String, dynamic>? cleanRow(dynamic row) {
    if (row is Map<String, dynamic>) return row;
    if (row is Map) return row.cast<String, dynamic>();
    return null;
  }

  // [S-SOC-004] Same semantics for nested join objects (profiles/groups/group_members).
  static Map<String, dynamic>? cleanMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return value.cast<String, dynamic>();
    return null;
  }

  // [S-SOC-004] Null-safe timestamp parsing — invalid/missing → null (no fallback).
  static DateTime? parseTimestamp(Object? raw) =>
      DateTime.tryParse(raw is String ? raw : '');

  // [S-SOC-004] Filters malformed rows defensively and warns when any are
  // dropped so partial data is visible in the logs.
  static List<Map<String, dynamic>> _cleanRows(List<dynamic> rows) {
    final cleaned = <Map<String, dynamic>>[];
    var dropped = 0;
    for (final row in rows) {
      final m = cleanRow(row);
      if (m == null) {
        dropped++;
        continue;
      }
      cleaned.add(m);
    }
    if (dropped > 0) {
      _log.warn('_cleanRows: skipped $dropped malformed row(s) of ${rows.length}');
    }
    return cleaned;
  }

  String get uid => SupabaseConfig.currentUser!.id;

  FriendshipStatus? _parseStatus(String? s) {
    switch (s) {
      case 'accepted': return FriendshipStatus.accepted;
      case 'blocked': return FriendshipStatus.blocked;
      case 'pending': return FriendshipStatus.pending;
      default: return null;
    }
  }

  // [S-SOC-012] Single AND-of-OR filter for two-sided friendship lookups —
  // replaces two chained .or() calls (which PostgREST composes into a
  // double-nested OR) with one (a=uid AND b=other) OR (a=other AND b=uid)
  // predicate that matches the (requester_id, addressee_id) composite index.
  static String bothDirectionsFilter(String uid, String otherUserId) =>
      'and(${SupabaseSchema.colRequesterId}.eq.$uid,${SupabaseSchema.colAddresseeId}.eq.$otherUserId),'
      'and(${SupabaseSchema.colRequesterId}.eq.$otherUserId,${SupabaseSchema.colAddresseeId}.eq.$uid)';

  Future<FriendshipStatus?> getFriendshipStatus(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select()
          .or(bothDirectionsFilter(uid, userId));
      final rows = res as List<dynamic>? ?? [];
      if (rows.isEmpty) return null;
      final bothMatch = rows.where((r) {
        final m = cleanRow(r);
        if (m == null) {
          _log.warn('getFriendshipStatus: skipping malformed row');
          return false;
        }
        return (m[SupabaseSchema.colRequesterId] == uid && m[SupabaseSchema.colAddresseeId] == userId) ||
            (m[SupabaseSchema.colRequesterId] == userId && m[SupabaseSchema.colAddresseeId] == uid);
      });
      if (bothMatch.isEmpty) return null;
      final status = bothMatch.first[SupabaseSchema.colFriendshipStatus] as String?;
      return _parseStatus(status);
    } catch (e) {
      return null;
    }
  }

  Future<Friendship?> getFriendshipDetail(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select()
          .or(bothDirectionsFilter(uid, userId))
          .limit(1)
          .single();
      return Friendship.fromJson(res);
    } catch (e, st) {
      _log.error('getFriendshipDetail failed', e, st);
      return null;
    }
  }

  Future<String?> getFriendshipIdForUser(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colId)
          .or(bothDirectionsFilter(uid, userId))
          .limit(1)
          .maybeSingle();
      final row = res;
      return row?[SupabaseSchema.colId] as String?;
    } catch (e, st) {
      _log.error('getFriendshipIdForUser failed', e, st);
      return null;
    }
  }

  // [OPT-013] 1 query (no N+1) — view returns friendship_status + friendship_requester_id
  // [S-SOC-007] Rate-limited search_users RPC (30 calls / 10 min, server-side).
  // [S-SOC-008] Received-block filtering now happens inside user_search_view
  // (NULL-safe WHERE), so LIMIT 50 operates on the final visible set — no
  // in-memory post-filter needed.
  Future<List<UserSearchResult>> searchUsers(String query) async {
    try {
      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.searchUsers,
        params: {'p_query': query},
      );
      final rows = _cleanRows(res as List<dynamic>? ?? []);
      return rows.map((m) {
        final u = UserSearchResult.fromJson(m);
        return u.copyWith(
          avatarUrl: SupabaseConfig.normalizeStorageUrl(u.avatarUrl),
        );
      }).toList();
    } catch (e) {
      _log.error('searchUsers error: $e');
      return [];
    }
  }

  // [S-SOC-002] Atomic send_friend_request RPC — single call replaces check-then-insert TOCTOU.
  // Returns one of: 'sent', 'accepted', 'already_friends', 'blocked', 'pending_exists', 'self'.
  // 'accepted' means a mutual request was detected and auto-accepted.
  Future<String> sendFriendRequest(String userId) async {
    final result = await SupabaseConfig.client.rpc('send_friend_request', params: {'p_target_id': userId});
    return result as String;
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

  // [S-SOC-001] Atomic block_user RPC — single call replaces SELECT→DELETE→INSERT
  // to eliminate the TOCTOU race condition.
  Future<void> blockUser(String userId) async {
    await SupabaseConfig.client.rpc('block_user', params: {'p_target_id': userId});
  }

  Future<void> unblockUser(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colId)
          .or(bothDirectionsFilter(uid, userId))
          .eq(SupabaseSchema.colFriendshipStatus, 'blocked')
          .maybeSingle();
      final row = res;
      if (row != null) {
        await SupabaseConfig.client.from(SupabaseSchema.friendships).delete().eq(SupabaseSchema.colId, row[SupabaseSchema.colId] as String);
      }
    } catch (e, st) {
      _log.error('unblockUser failed', e, st);
    }
  }

  Future<bool> getBlockStatus(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colId)
          .or(bothDirectionsFilter(uid, userId))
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
    } catch (e, st) {
      _log.error('getFriends failed', e, st);
      return [];
    }
  }

  // [E2EE-C6] Atomic unfriend: deletes the accepted friendship AND revokes
  // every wrapped content key shared with the target in one RPC. A direct
  // friendships DELETE would leave the ex-friend able to decrypt shared rides.
  Future<void> removeFriend(String targetUserId) async {
    await SupabaseConfig.client
        .rpc(SupabaseSchema.unfriend, params: {'p_target_id': targetUserId});
  }

  Future<FriendRequestsResult> getFriendRequests() async {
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

      final requests = <FriendRequest>[];
      var dropped = 0;
      for (final r in (received as List<dynamic>? ?? [])) {
        final parsed = _parseFriendRequest(r, type: 'received', userIdColumn: SupabaseSchema.colRequesterId);
        if (parsed == null) {
          dropped++;
        } else {
          requests.add(parsed);
        }
      }
      for (final r in (sent as List<dynamic>? ?? [])) {
        final parsed = _parseFriendRequest(r, type: 'sent', userIdColumn: SupabaseSchema.colAddresseeId);
        if (parsed == null) {
          dropped++;
        } else {
          requests.add(parsed);
        }
      }
      return FriendRequestsResult(requests: requests, dropped: dropped);
    } catch (e, st) {
      _log.error('getFriendRequests failed', e, st);
      return const FriendRequestsResult(requests: []);
    }
  }

  // [S-SOC-004] Builds a FriendRequest from a raw row only when every required
  // field is present and well-typed; otherwise returns null (and logs a warning).
  // No fallback values are fabricated — FriendRequest.createdAt is only ever
  // built from a successfully parsed server timestamp.
  FriendRequest? _parseFriendRequest(dynamic row, {required String type, required String userIdColumn}) {
    final m = cleanRow(row);
    if (m == null) {
      _log.warn('getFriendRequests: skipping row — not a map');
      return null;
    }
    final friendshipId = m[SupabaseSchema.colId];
    if (friendshipId is! String || friendshipId.isEmpty) {
      _log.warn('getFriendRequests: skipping row — friendship_id missing or not a non-empty string');
      return null;
    }
    final userId = m[userIdColumn];
    if (userId is! String || userId.isEmpty) {
      _log.warn('getFriendRequests: skipping row — user_id missing or not a non-empty string');
      return null;
    }
    final createdAt = parseTimestamp(m[SupabaseSchema.colCreatedAt]);
    if (createdAt == null) {
      _log.warn('getFriendRequests: skipping row — created_at missing or malformed');
      return null;
    }
    final profile = cleanMap(m[SupabaseSchema.profiles]);
    return FriendRequest(
      type: type,
      friendshipId: friendshipId,
      userId: userId,
      createdAt: createdAt,
      username: profile?[SupabaseSchema.colDisplayName] as String?,
      avatarUrl: SupabaseConfig.normalizeStorageUrl(profile?[SupabaseSchema.colAvatarUrl] as String?),
    );
  }

  Future<List<UserSearchResult>> getBlockedUsers() async {
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select(SupabaseSchema.colAddresseeId)
          .eq(SupabaseSchema.colRequesterId, uid)
          .eq(SupabaseSchema.colFriendshipStatus, 'blocked');
      final rows = res as List<dynamic>? ?? [];
      final blocked = <UserSearchResult>[];
      for (final r in rows) {
        final m = cleanRow(r);
        final id = m?[SupabaseSchema.colAddresseeId];
        if (id is! String || id.isEmpty) {
          _log.warn('getBlockedUsers: skipping malformed row');
          continue;
        }
        blocked.add(UserSearchResult(id: id));
      }
      return blocked;
    } catch (e, st) {
      _log.error('getBlockedUsers failed', e, st);
      return [];
    }
  }

  // [S-SOC-015] create_group_atomic returns {id, created_at, updated_at} from
  // the server (INSERT ... RETURNING) — the client no longer fabricates
  // timestamps with DateTime.now(), so ordering/sync is clock-skew safe.
  Future<VGroup> createTeam({
    required String name,
    String? description,
    String? coverUrl,
  }) async {
    final result = await SupabaseConfig.client.rpc(
      SupabaseSchema.createGroupAtomic,
      params: {
        'p_name': name,
        'p_description': description,
        'p_cover_url': coverUrl,
      },
    );
    final m = cleanRow(result);
    final groupId = m?[SupabaseSchema.colId];
    if (groupId is! String || groupId.isEmpty) {
      throw StateError('create_group_atomic returned no group id');
    }
    final createdAt = parseTimestamp(m?[SupabaseSchema.colCreatedAt]);
    final updatedAt = parseTimestamp(m?[SupabaseSchema.colUpdatedAt]) ?? createdAt;
    return VGroup(
      id: groupId,
      name: name,
      description: description,
      coverUrl: coverUrl,
      createdByUserId: uid,
      // Server timestamps; DateTime.now() only as a last-resort fallback if
      // the (self-owned) RPC response were ever malformed.
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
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
      final m = cleanRow(res);
      if (m == null) return null;
      final rawMembers = m[SupabaseSchema.groupMembers];
      final members = rawMembers is List ? rawMembers : null;
      final firstMember = members != null && members.isNotEmpty ? cleanMap(members.first) : null;
      final role = firstMember?[SupabaseSchema.colRole] as String?;
      if (role != null) m['my_role'] = role;
      return VGroup.fromJson(m);
    } catch (e, st) {
      _log.error('getGroup failed', e, st);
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
        final rawMembers = m[SupabaseSchema.groupMembers];
        final first = rawMembers is List && rawMembers.isNotEmpty ? cleanMap(rawMembers.first) : null;
        final role = first?[SupabaseSchema.colRole] as String?;
        if (role != null) m['my_role'] = role;
        return VGroup.fromJson(m);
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
        final profile = cleanMap(m[SupabaseSchema.profiles]);
        if (profile != null) {
          m['username'] ??= profile[SupabaseSchema.colDisplayName];
          m[SupabaseSchema.colAvatarUrl] ??= profile[SupabaseSchema.colAvatarUrl];
        }
        return GroupMember.fromJson(m);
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
    } catch (e, st) {
      _log.error('getUserGroupCount failed', e, st);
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
      _log.info('getGroupInvites: ${rows.length} invites');
      return rows.map((m) {
        final group = cleanMap(m[SupabaseSchema.groups]);
        m['group_name'] = group?[SupabaseSchema.colName] as String? ?? '';
        return GroupInvite.fromJson(m);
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
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colDisplayName}, '
              '${SupabaseSchema.colAvatarUrl}, ${SupabaseSchema.colTimeObfuscationMinutes}')
          .eq(SupabaseSchema.colId, userId)
          .single();
      final m = cleanRow(res);
      if (m == null) return null;
      final profile = Profile.fromJson(m);
      if (profile.avatarUrl != null) {
        return profile.copyWith(
          avatarUrl: SupabaseConfig.normalizeStorageUrl(profile.avatarUrl),
        );
      }
      return profile;
    } catch (e, st) {
      _log.error('getUserProfile failed: userId=$userId', e, st);
      return null;
    }
  }
}
