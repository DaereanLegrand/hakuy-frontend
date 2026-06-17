import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors/app_error.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../shared/models/profile.dart';
import '../../../shared/models/ride_item.dart';
import '../../../shared/models/ride_stats.dart';
import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';
import 'package:juega/core/constants/supabase_schema.dart';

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
    return ProfileScreenData(
      profile: profile,
      rideStats: stats,
      rides: rides,
    );
  }

  // [PROF-004]
  Future<Profile> _fetchProfile(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.profiles)
        .select()
        .eq(SupabaseSchema.colId, userId)
        .single();
    final profile = Profile.fromJson(res);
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
  void incrementLocalShards(int amount) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        profile: current.profile.copyWith(
          prismaShards: current.profile.prismaShards + amount,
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

    final current = state.valueOrNull;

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

      state = AsyncLoading<ProfileScreenData>().copyWithPrevious(state);
      state = await AsyncValue.guard(() async {
        await SupabaseConfig.client
            .from(SupabaseSchema.profiles)
            .update(updates)
            .eq(SupabaseSchema.colId, user.id);
        final updatedProfile = current.profile.copyWith(
          displayName: updates[SupabaseSchema.colDisplayName] as String?,
          avatarUrl: updates[SupabaseSchema.colAvatarUrl] as String?,
          activityType: updates[SupabaseSchema.colActivityType] as String? ?? current.profile.activityType,
          themePreference: updates[SupabaseSchema.colThemePreference] as String? ?? current.profile.themePreference,
          isPublicByDefault: updates[SupabaseSchema.colIsPublicByDefault] as String? ?? current.profile.isPublicByDefault,
          timeObfuscationMinutes: updates[SupabaseSchema.colTimeObfuscationMinutes] as int? ?? current.profile.timeObfuscationMinutes,
          onboardingComplete: updates[SupabaseSchema.colOnboardingComplete] as bool? ?? current.profile.onboardingComplete,
        );
        return current.copyWith(profile: updatedProfile);
      });

      return state is AsyncData;
    } catch (e) {
      state = AsyncError(e.toAppError(), StackTrace.current);
      return false;
    }
  }

  // [PROF-007]
  Future<void> fetchRideStats() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final current = state.valueOrNull;
    if (current == null) return;
    try {
      final (rides, stats) = await _fetchRidesAndStats(user.id);
      state = AsyncData(current.copyWith(rideStats: stats, rides: rides));
    } catch (_) {}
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
    } catch (e) {
      state = AsyncError(e.toAppError(), StackTrace.current);
    }
  }

  // [PROF-009]
  Future<void> updateRideMetadata(String rideId, String name, String description) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      await SupabaseConfig.client
          .from(SupabaseSchema.rides)
          .update({SupabaseSchema.colName: name, SupabaseSchema.colDescription: description})
          .eq(SupabaseSchema.colId, rideId)
          .eq(SupabaseSchema.colUserId, user.id);
      await fetchRideStats();
    } catch (e) {
      state = AsyncError(e.toAppError(), StackTrace.current);
    }
  }

  // [PROF-010]
  Future<void> uploadAvatar(String fileName, Uint8List bytes) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncLoading<ProfileScreenData>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final path = '${user.id}/$fileName';
      await SupabaseConfig.client.storage
          .from(SupabaseSchema.bucketAvatars)
          .uploadBinary(path, bytes, fileOptions: const FileOptions(upsert: true));
      final rawUrl = SupabaseConfig.client.storage.from(SupabaseSchema.bucketAvatars).getPublicUrl(path);
      final publicUrl = SupabaseConfig.normalizeStorageUrl(rawUrl);
      await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .update({SupabaseSchema.colAvatarUrl: publicUrl})
          .eq(SupabaseSchema.colId, user.id);
      return current.copyWith(
        profile: current.profile.copyWith(avatarUrl: publicUrl),
      );
    });
  }
}

// [PROF-011]
final profileProvider = AsyncNotifierProvider<ProfileNotifier, ProfileScreenData>(
  ProfileNotifier.new,
);
