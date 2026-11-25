import 'dart:async';
import 'dart:io' show SocketException;
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retry/retry.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../crypto/e2ee_service.dart';
import '../../../shared/models/profile.dart';
import '../../../shared/models/ride_item.dart';
import '../../../shared/models/ride_stats.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/utils/image_processor.dart';
import '../../../shared/utils/input_sanitizer.dart';
import '../../../shared/utils/upload_validator.dart';
import '../../auth/providers/auth_provider.dart';

// [PROF-002]
class ProfileScreenData {
  final Profile profile;
  final RideStats rideStats;
  final List<RideItem> rides;

  const ProfileScreenData({
    required this.profile,
    this.rideStats = const RideStats(),
    this.rides = const [],
  });

  ProfileScreenData copyWith({
    Profile? profile,
    RideStats? rideStats,
    List<RideItem>? rides,
  }) =>
      ProfileScreenData(
        profile: profile ?? this.profile,
        rideStats: rideStats ?? this.rideStats,
        rides: rides ?? this.rides,
      );
}

  // [PROF-003]
class ProfileNotifier extends AsyncNotifier<ProfileScreenData> {
  final _log = AppLogger('Profile');

  // [S-CQ-009] Authoritative shard totals (returned by the collect_prisma RPC)
  // received while the provider is in loading or error state — replayed once
  // build() succeeds so collected prismas are never silently dropped from the
  // UI counter. Convergence is max-semantics: shards never decrease in this
  // economy, so the largest known total wins.
  final List<int> _pendingShardTotals = [];

  @override
  Future<ProfileScreenData> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) throw const UnauthorizedError();
    final results = await Future.wait([
      _fetchProfile(user.id),
      _fetchRidesAndStats(user.id),
    ]);
    final profile = results[0] as Profile;
    final (rides, stats) = results[1] as (List<RideItem>, RideStats);
    // [S-CQ-009] Replay the highest queued total once build() succeeds, then
    // clear the queue so it can never be applied twice across rebuilds. The DB
    // already contains every committed shard, so max(fetched, queued) converges
    // to the authoritative value without double-counting.
    if (_pendingShardTotals.isNotEmpty) {
      final total = _pendingShardTotals.reduce((a, b) => a > b ? a : b);
      _pendingShardTotals.clear();
      _log.warn('applyShardTotal: applying queued total $total after successful rebuild');
      return ProfileScreenData(
        profile: profile.copyWith(
          prismaShards: profile.prismaShards > total ? profile.prismaShards : total,
        ),
        rideStats: stats,
        rides: rides,
      );
    }
    return ProfileScreenData(
      profile: profile,
      rideStats: stats,
      rides: rides,
    );
  }


  /// PostgREST bytea literal (`\x` + hex).
  static String _toBytea(Uint8List bytes) {
    final sb = StringBuffer('\\x');
    for (final b in bytes) {
      sb.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return sb.toString();
  }

  /// [WS3] When the caller updates their display name and their profile is not
  /// public, store the ciphertext in `display_name_ct` (and wrap the key to self
  /// and, for `friends`, each accepted friend) instead of plaintext. Public
  /// profiles keep the plaintext name so search/feed joins work.
  Future<Map<String, dynamic>> _applyProfileNameE2ee(
    Map<String, dynamic> updates,
    String userId,
    String? currentVisibility,
  ) async {
    final name = updates[SupabaseSchema.colDisplayName];
    if (name is! String) return updates;
    final visibility = (updates[SupabaseSchema.colProfileVisibility] as String?) ??
        currentVisibility ??
        SupabaseSchema.visibilityOnlyMe;
    if (visibility == SupabaseSchema.visibilityPublic) {
      // Public: plaintext name, no ciphertext.
      updates[SupabaseSchema.colDisplayNameCt] = null;
      return updates;
    }
    final e2ee = ref.read(e2eeServiceProvider);
    final enc = await e2ee.encryptProfileName(userId: userId, displayName: name);
    updates[SupabaseSchema.colDisplayName] = null;
    updates[SupabaseSchema.colDisplayNameCt] = _toBytea(enc.blob);

    final friendIds = visibility == SupabaseSchema.visibilityFriends
        ? await _acceptedFriendIds(userId)
        : const <String>[];
    await e2ee.wrapContentKey(
      contentType: SupabaseSchema.contentTypeProfile,
      contentId: userId,
      contentKey: enc.contentKey,
      friendIds: friendIds,
    );
    return updates;
  }

  Future<List<String>> _acceptedFriendIds(String uid) async {
    try {
      final rows = await SupabaseConfig.client
          .from(SupabaseSchema.friendships)
          .select('${SupabaseSchema.colRequesterId},${SupabaseSchema.colAddresseeId}')
          .eq(SupabaseSchema.colFriendshipStatus, 'accepted')
          .or('${SupabaseSchema.colRequesterId}.eq.$uid,'
              '${SupabaseSchema.colAddresseeId}.eq.$uid');
      return [
        for (final r in rows)
          (r[SupabaseSchema.colRequesterId] == uid
                  ? r[SupabaseSchema.colAddresseeId]
                  : r[SupabaseSchema.colRequesterId]) as String,
      ];
    } catch (e) {
      _log.warn('_acceptedFriendIds failed: $e');
      return const [];
    }
  }

  /// [WS3] Decrypts the caller's own display name from `display_name_ct` when
  /// the plaintext column is NULL (non-public profile).
  Future<String?> _decryptOwnName(String userId, dynamic displayNameCt) async {
    if (displayNameCt == null) return null;
    final blob = _decodeBytea(displayNameCt);
    if (blob == null) return null;
    return ref.read(e2eeServiceProvider).decryptProfileName(userId: userId, blob: blob);
  }

  static Uint8List? _decodeBytea(dynamic raw) {
    if (raw is List<int>) return Uint8List.fromList(raw);
    if (raw is! String) return null;
    final hex = raw.startsWith('\\x') ? raw.substring(2) : raw;
    if (hex.isEmpty || hex.length.isOdd) return null;
    final out = Uint8List(hex.length ~/ 2);
    for (var i = 0; i < out.length; i++) {
      final b = int.tryParse(hex.substring(i * 2, i * 2 + 2), radix: 16);
      if (b == null) return null;
      out[i] = b;
    }
    return out;
  }

  // [PROF-004]
  Future<Profile> _fetchProfile(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.profiles)
        .select()
        .eq(SupabaseSchema.colId, userId)
        .single();
    var profile = Profile.fromJson(res);
    // [WS3] Non-public profiles store the name as ciphertext; decrypt own name.
    if (profile.displayName == null && res[SupabaseSchema.colDisplayNameCt] != null) {
      try {
        final name = await _decryptOwnName(userId, res[SupabaseSchema.colDisplayNameCt]);
        if (name != null) profile = profile.copyWith(displayName: name);
      } catch (e) {
        _log.warn('profile name decrypt failed: $e');
      }
    }
    if (profile.avatarUrl != null) {
      return profile.copyWith(
        avatarUrl: SupabaseConfig.normalizeStorageUrl(profile.avatarUrl!),
      );
    }
    return profile;
  }

  Future<(List<RideItem>, RideStats)> _fetchRidesAndStats(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.rides)
        .select('${SupabaseSchema.colId}, ${SupabaseSchema.colName}, ${SupabaseSchema.colDistanceM}, ${SupabaseSchema.colDurationS}, ${SupabaseSchema.colAvgSpeedKmh}, ${SupabaseSchema.colMaxSpeedKmh}, ${SupabaseSchema.colElevationGainM}, ${SupabaseSchema.colStartedAt}, ${SupabaseSchema.colIsPublic}, ${SupabaseSchema.colBeastModeTriggered}, ${SupabaseSchema.colDescription}')
        .eq(SupabaseSchema.colUserId, userId)
        .order(SupabaseSchema.colStartedAt, ascending: false)
        .limit(20);

    final countRes = await SupabaseConfig.client
        .from(SupabaseSchema.rides)
        .select(SupabaseSchema.colId)
        .eq(SupabaseSchema.colUserId, userId);

    final rows = res as List<dynamic>? ?? [];
    final rides = rows.map((r) => RideItem.fromJson(r as Map<String, dynamic>)).toList();
    final totalRides = (countRes as List<dynamic>?)?.length ?? rides.length;
    final totalDistanceM = rides.fold<double>(
      0.0,
      (sum, r) => sum + r.distanceM,
    );

    return (rides, RideStats(totalRides: totalRides, totalDistanceM: totalDistanceM));
  }

  // [PROF-005]
  /// [S-CQ-009] Applies the authoritative shard total returned by the
  /// collect_prisma RPC. The DB has already committed the increment, so this is
  /// a convergence (`max`) rather than an increment — applying it twice can
  /// never double-count. With loaded state the value only ever moves upward;
  /// while the provider is loading or in error state, the total is queued and
  /// replayed exactly once on the next successful build().
  void applyShardTotal(int authoritativeTotal) {
    final current = state.asData?.value;
    if (current == null) {
      // [S-CQ-009] Provider is still loading or in error state — queue the
      // total and replay it on the next successful build().
      _pendingShardTotals.add(authoritativeTotal);
      _log.warn('applyShardTotal: queued total $authoritativeTotal (provider not in data state)');
      return;
    }
    // Monotonic convergence: shards never decrease in this economy.
    if (authoritativeTotal <= current.profile.prismaShards) {
      return;
    }
    state = AsyncData(
      current.copyWith(
        profile: current.profile.copyWith(
          prismaShards: authoritativeTotal,
        ),
      ),
    );
  }

  // [PROF-006]
  /// Updates the current user's profile in the DB and returns `true` on success.
  /// Performs the DB write even when the local provider state is still loading,
  /// avoiding the silent no-op that caused onboarding to be replayed.
  Future<bool> updateProfile(Map<String, dynamic> updates) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;

    final current = state.asData?.value;

    // [S-APP-006] Sanitize user text input at the trust boundary
    if (updates.containsKey(SupabaseSchema.colDisplayName) && updates[SupabaseSchema.colDisplayName] is String) {
      updates[SupabaseSchema.colDisplayName] = InputSanitizer.sanitize(
        updates[SupabaseSchema.colDisplayName] as String,
        maxLength: 50,
      );
    }

    // [WS3] Encrypt the display name for a non-public profile before writing.
    try {
      updates = await _applyProfileNameE2ee(
        updates, user.id, current?.profile.profileVisibility);
    } catch (e, st) {
      _log.error('profile name E2EE failed', e, st);
      return false;
    }

    try {
      // If the provider hasn't finished loading yet, perform the DB update
      // without touching local state. The next read will fetch the updated row.
      if (current == null) {
        await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .update(updates)
            .eq(SupabaseSchema.colId, user.id);
        return true;
      }

      state = AsyncLoading<ProfileScreenData>();
      try {
        await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .update(updates)
            .eq(SupabaseSchema.colId, user.id);
        final updatedProfile = current.profile.copyWith(
          displayName: (updates[SupabaseSchema.colDisplayName] as String?) ?? current.profile.displayName,
          handle: updates[SupabaseSchema.colHandle] as String? ?? current.profile.handle,
          profileVisibility: updates[SupabaseSchema.colProfileVisibility] as String? ?? current.profile.profileVisibility,
          avatarUrl: updates[SupabaseSchema.colAvatarUrl] as String?,
          activityType: updates[SupabaseSchema.colActivityType] as String? ?? current.profile.activityType,
          themePreference: updates[SupabaseSchema.colThemePreference] as String? ?? current.profile.themePreference,
          defaultVisibility: updates[SupabaseSchema.colDefaultVisibility] as String? ?? current.profile.defaultVisibility,
          timeObfuscationMinutes: updates[SupabaseSchema.colTimeObfuscationMinutes] as int? ?? current.profile.timeObfuscationMinutes,
          onboardingComplete: updates[SupabaseSchema.colOnboardingComplete] as bool? ?? current.profile.onboardingComplete,
        );
        state = AsyncData(current.copyWith(profile: updatedProfile));
      } catch (e, st) {
        _log.error('updateProfile failed', e, st);
        state = AsyncError(e.toAppError(), st);
        return false;
      }

      return state is AsyncData;
    } catch (e, st) {
      _log.error('updateProfile failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }

  // [PROF-007]
  Future<void> fetchRideStats() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final current = state.asData?.value;
    if (current == null) return;
    try {
      final (rides, stats) = await _fetchRidesAndStats(user.id);
      state = AsyncData(current.copyWith(rideStats: stats, rides: rides));
    } catch (e, st) {
      _log.error('fetchRideStats failed', e, st);
    }
  }

  // [PROF-008]
  Future<void> deleteRide(String rideId) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      await SupabaseConfig.client
          .from(SupabaseSchema.socialFeed)
          .delete()
          .filter('payload->>ride_id', 'eq', rideId);
      await SupabaseConfig.client
          .from(SupabaseSchema.rides)
          .delete()
          .eq(SupabaseSchema.colId, rideId)
          .eq(SupabaseSchema.colUserId, user.id);
      await fetchRideStats();
    } catch (e, st) {
      _log.error('deleteRide failed', e, st);
      state = AsyncError(e.toAppError(), st);
    }
  }

  // [PROF-009]
  Future<void> updateRideMetadata(String rideId, String name, String description) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      final safeName = InputSanitizer.sanitize(name, maxLength: 100);
      final safeDesc = InputSanitizer.sanitize(description, maxLength: 250);
      await SupabaseConfig.client
          .from(SupabaseSchema.rides)
          .update({SupabaseSchema.colName: safeName, SupabaseSchema.colDescription: safeDesc})
          .eq(SupabaseSchema.colId, rideId)
          .eq(SupabaseSchema.colUserId, user.id);
      await fetchRideStats();
    } catch (e, st) {
      _log.error('updateRideMetadata failed', e, st);
      state = AsyncError(e.toAppError(), st);
    }
  }

  // [PROF-010]
  Future<void> uploadAvatar(String fileName, Uint8List bytes) async {
    final user = ref.read(currentUserProvider);
    if (user == null) {
      _log.warn('uploadAvatar: no authenticated user');
      return;
    }
    final current = state.asData?.value;
    if (current == null) {
      _log.warn('uploadAvatar: provider state not loaded yet');
      return;
    }

    _log.info('uploadAvatar: start file=$fileName size=${bytes.length}B');

    state = AsyncLoading<ProfileScreenData>();
    try {
      if (!UploadValidator.isValidImage(bytes)) {
        _log.error('uploadAvatar: rejected — invalid magic bytes');
        throw const ValidationError('image', 'Formato de imagen no válido. Selecciona JPEG, PNG, WebP o HEIC.');
      }

      Uint8List processedBytes = bytes;
      final ext = fileName.split('.').last.toLowerCase();
      final needsConvert = ext == 'heic' || bytes.length > 7 * 1024 * 1024;

      if (needsConvert) {
        _log.info('uploadAvatar: converting image ext=$ext size=${bytes.length}B');
        processedBytes = await ImageProcessor.processToJpeg(
          bytes: bytes, ext: ext,
        );
        _log.info('uploadAvatar: encoded to ${processedBytes.length}B JPEG');
      }

      final path = '${user.id}/avatar.jpg';

      // [S-TRK-009] Exponential backoff retry for transient network failures
      await RetryOptions(
        maxAttempts: 3,
        delayFactor: const Duration(seconds: 1),
        maxDelay: const Duration(seconds: 8),
        randomizationFactor: 0.25,
      ).retry(
        () async {
          await SupabaseConfig.client.storage
              .from(SupabaseSchema.bucketAvatars)
              .uploadBinary(path, processedBytes, fileOptions: const FileOptions(
                upsert: true,
                contentType: 'image/jpeg',
              ));
        },
        retryIf: (e) {
          if (e is TimeoutException || e is SocketException) return true;
          if (e is StorageException) {
            final code = int.tryParse(e.statusCode ?? '');
            return code == null || code >= 500;
          }
          // retryIf's `e` is typed Exception, so anything left is retried.
          return true;
        },
        onRetry: (e) {
          _log.warn('uploadAvatar: retry after: $e');
        },
      );
      _log.info('uploadAvatar: storage upload complete path=$path');

      final rawUrl = SupabaseConfig.client.storage.from(SupabaseSchema.bucketAvatars).getPublicUrl(path);
      final publicUrl = SupabaseConfig.normalizeStorageUrl(rawUrl);

      // Cache-bust: append timestamp so CachedNetworkImageProvider re-downloads
      final bustedUrl = '$publicUrl?t=${DateTime.now().millisecondsSinceEpoch}';

      await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .update({SupabaseSchema.colAvatarUrl: bustedUrl})
          .eq(SupabaseSchema.colId, user.id);
      _log.info('uploadAvatar: DB updated with cache-busted URL');

      state = AsyncData(current.copyWith(
        profile: current.profile.copyWith(avatarUrl: bustedUrl),
      ));
      _log.info('uploadAvatar: success');
    } catch (e, st) {
      _log.error('uploadAvatar: failed', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    }
  }
}

// [PROF-011]
final profileProvider = AsyncNotifierProvider<ProfileNotifier, ProfileScreenData>(
  ProfileNotifier.new,
);
