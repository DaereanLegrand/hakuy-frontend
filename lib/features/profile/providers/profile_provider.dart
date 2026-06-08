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
      _fetchRideStats(user.id),
    ]);
    return ProfileScreenData(
      profile: results[0] as Profile,
      rideStats: results[1] as RideStats,
    );
  }

  Future<Profile> _fetchProfile(String userId) async {
    final res = await SupabaseConfig.client
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();
    final profile = Profile.fromJson(res);
    if (profile.avatarUrl != null) {
      return profile.copyWith(
        avatarUrl: SupabaseConfig.normalizeStorageUrl(profile.avatarUrl!),
      );
    }
    return profile;
  }

  Future<RideStats> _fetchRideStats(String userId) async {
    final res = await SupabaseConfig.client
        .from('rides')
        .select('id, name, distance_m, duration_s, avg_speed_kmh, max_speed_kmh, elevation_gain_m, started_at, is_public, beast_mode_triggered, description')
        .eq('user_id', userId)
        .order('started_at', ascending: false)
        .limit(20);

    final countRes = await SupabaseConfig.client
        .from('rides')
        .select('id')
        .eq('user_id', userId);

    final rows = res as List<dynamic>? ?? [];
    final typed = rows.map((r) => RideItem.fromJson(r as Map<String, dynamic>)).toList();
    final totalRides = (countRes as List<dynamic>?)?.length ?? typed.length;
    final totalDistanceM = typed.fold<double>(
      0.0,
      (sum, r) => sum + r.distanceM,
    );

    return RideStats(totalRides: totalRides, totalDistanceM: totalDistanceM);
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
  Future<void> updateProfile(Map<String, dynamic> updates) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    state = AsyncLoading<ProfileScreenData>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      await SupabaseConfig.client
          .from('profiles')
          .update(updates)
          .eq('id', user.id);
      final current = state.valueOrNull!;
      final updatedProfile = Profile.fromJson({
        ...current.profile.toJson(),
        ...updates,
      });
      return current.copyWith(profile: updatedProfile);
    });
  }

  // [PROF-007]
  Future<void> fetchRideStats() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final current = state.valueOrNull;
    if (current == null) return;
    try {
      final rideStats = await _fetchRideStats(user.id);
      state = AsyncData(current.copyWith(rideStats: rideStats));
    } catch (_) {}
  }

  // [PROF-008]
  Future<void> deleteRide(String rideId) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      await SupabaseConfig.client
          .from('social_feed')
          .delete()
          .filter('payload->>ride_id', 'eq', rideId);
      await SupabaseConfig.client
          .from('rides')
          .delete()
          .eq('id', rideId)
          .eq('user_id', user.id);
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
          .from('rides')
          .update({'name': name, 'description': description})
          .eq('id', rideId)
          .eq('user_id', user.id);
      await fetchRideStats();
    } catch (e) {
      state = AsyncError(e.toAppError(), StackTrace.current);
    }
  }

  // [PROF-010]
  Future<void> uploadAvatar(String fileName, Uint8List bytes) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    state = AsyncLoading<ProfileScreenData>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final path = '${user.id}/$fileName';
      await SupabaseConfig.client.storage
          .from('avatars')
          .uploadBinary(path, bytes, fileOptions: const FileOptions(upsert: true));
      final rawUrl = SupabaseConfig.client.storage.from('avatars').getPublicUrl(path);
      final publicUrl = SupabaseConfig.normalizeStorageUrl(rawUrl);
      await SupabaseConfig.client
          .from('profiles')
          .update({'avatar_url': publicUrl})
          .eq('id', user.id);
      final current = state.valueOrNull!;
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
