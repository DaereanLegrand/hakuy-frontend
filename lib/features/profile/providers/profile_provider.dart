import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';

// [PROF-001] RideStats — aggregated ride statistics for a user.
class RideStats {
  final int totalRides;
  final double totalDistanceM;

  const RideStats({this.totalRides = 0, this.totalDistanceM = 0});
}

// [PROF-002] ProfileState — holds the user's profile data, ride stats, ride list, and loading/error state.
class ProfileState {
  final Map<String, dynamic>? profile;
  final RideStats rideStats;
  final List<Map<String, dynamic>> rides;
  final bool loading;
  final String? error;

  const ProfileState({
    this.profile,
    this.rideStats = const RideStats(),
    this.rides = const [],
    this.loading = false,
    this.error,
  });

  ProfileState copyWith({
    Map<String, dynamic>? profile,
    RideStats? rideStats,
    List<Map<String, dynamic>>? rides,
    bool? loading,
    String? error,
  }) =>
      ProfileState(
        profile: profile ?? this.profile,
        rideStats: rideStats ?? this.rideStats,
        rides: rides ?? this.rides,
        loading: loading ?? this.loading,
        error: error,
      );
}

// [PROF-003] ProfileNotifier — manages profile CRUD, ride stats, and avatar upload.
class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier(this._ref) : super(const ProfileState());

  final Ref _ref;

  // [PROF-004] fetchProfile — loads the current user's profile from Supabase.
  Future<void> fetchProfile() async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    state = state.copyWith(loading: true);
    try {
      final res = await SupabaseConfig.client
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();
      final profile = res as Map<String, dynamic>?;
      if (profile != null && profile['avatar_url'] != null) {
        profile['avatar_url'] = SupabaseConfig.normalizeStorageUrl(profile['avatar_url'] as String?);
      }
      state = state.copyWith(profile: profile, loading: false);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  // [PROF-005] incrementLocalShards — optimistically adds shards to the local profile state.
  /// Called after prisma collection to update the counter without a full DB re-fetch.
  void incrementLocalShards(int amount) {
    final current = (state.profile?['prisma_shards'] as num?)?.toInt() ?? 0;
    state = state.copyWith(
      profile: {...?state.profile, 'prisma_shards': current + amount},
    );
  }

  // [PROF-006] updateProfile — persists profile updates to Supabase and merges locally.
  Future<void> updateProfile(Map<String, dynamic> updates) async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    state = state.copyWith(loading: true);
    try {
      await SupabaseConfig.client
          .from('profiles')
          .update(updates)
          .eq('id', user.id);
      state = state.copyWith(
        profile: {...?state.profile, ...updates},
        loading: false,
      );
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  // [PROF-007] fetchRideStats — aggregates ride statistics and fetches user ride list.
  Future<void> fetchRideStats() async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    try {
      // Fetch recent rides for display (limited to 20)
      final res = await SupabaseConfig.client
          .from('rides')
          .select('id, name, distance_m, duration_s, avg_speed_kmh, max_speed_kmh, '
              'elevation_gain_m, started_at, is_public, beast_mode_triggered, description')
          .eq('user_id', user.id)
          .order('started_at', ascending: false)
          .limit(20);

      // Fetch actual total ride count (no limit on the count query)
      final countRes = await SupabaseConfig.client
          .from('rides')
          .select('id')
          .eq('user_id', user.id);

      final rows = res as List<dynamic>? ?? [];
      final typed = rows.map((r) => r as Map<String, dynamic>).toList();
      final totalRides = (countRes as List<dynamic>?)?.length ?? typed.length;
      final totalDistanceM = typed.fold<double>(
        0.0,
        (sum, r) => sum + ((r['distance_m'] as num?)?.toDouble() ?? 0.0),
      );

      state = state.copyWith(
        rideStats: RideStats(totalRides: totalRides, totalDistanceM: totalDistanceM),
        rides: typed,
      );
    } catch (_) {
      // Silently fail — ride stats are non-critical
    }
  }

  // [PROF-008] deleteRide — deletes a ride, its feed entry, and refreshes the list.
  Future<void> deleteRide(String rideId) async {
    final user = _ref.read(currentUserProvider);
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
      state = state.copyWith(error: e.toString());
    }
  }

  // [PROF-009] updateRideMetadata — updates name and description for a ride.
  Future<void> updateRideMetadata(String rideId, String name, String description) async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    try {
      await SupabaseConfig.client
          .from('rides')
          .update({'name': name, 'description': description})
          .eq('id', rideId)
          .eq('user_id', user.id);
      await fetchRideStats();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  // [PROF-010] uploadAvatar — uploads a profile picture to Supabase Storage.
  Future<void> uploadAvatar(String fileName, Uint8List bytes) async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    state = state.copyWith(loading: true);
    try {
      final path = '${user.id}/$fileName';
      await SupabaseConfig.client.storage
          .from('avatars')
          .uploadBinary(
            path,
            bytes,
            fileOptions: const FileOptions(upsert: true),
          );

      final rawUrl = SupabaseConfig.client.storage
          .from('avatars')
          .getPublicUrl(path);
      final publicUrl = SupabaseConfig.normalizeStorageUrl(rawUrl);

      await SupabaseConfig.client
          .from('profiles')
          .update({'avatar_url': publicUrl})
          .eq('id', user.id);

      state = state.copyWith(
        profile: {...?state.profile, 'avatar_url': publicUrl},
        loading: false,
      );
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}

// [PROF-011] profileProvider — Riverpod provider for profile state.
final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref),
);
