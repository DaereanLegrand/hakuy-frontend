import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';

class RideStats {
  final int totalRides;
  final double totalDistanceM;

  const RideStats({this.totalRides = 0, this.totalDistanceM = 0});
}

class ProfileState {
  final Map<String, dynamic>? profile;
  final RideStats rideStats;
  final bool loading;
  final String? error;

  const ProfileState({
    this.profile,
    this.rideStats = const RideStats(),
    this.loading = false,
    this.error,
  });

  ProfileState copyWith({
    Map<String, dynamic>? profile,
    RideStats? rideStats,
    bool? loading,
    String? error,
  }) =>
      ProfileState(
        profile: profile ?? this.profile,
        rideStats: rideStats ?? this.rideStats,
        loading: loading ?? this.loading,
        error: error,
      );
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier(this._ref) : super(const ProfileState());

  final Ref _ref;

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
      state = state.copyWith(profile: res as Map<String, dynamic>?, loading: false);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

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

  Future<void> fetchRideStats() async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    try {
      final res = await SupabaseConfig.client
          .from('rides')
          .select('distance_m')
          .eq('user_id', user.id);

      final rows = res as List<dynamic>? ?? [];
      final totalRides = rows.length;
      final totalDistanceM = rows.fold<double>(
        0.0,
        (sum, r) => sum + ((r['distance_m'] as num?)?.toDouble() ?? 0.0),
      );

      state = state.copyWith(
        rideStats: RideStats(totalRides: totalRides, totalDistanceM: totalDistanceM),
      );
    } catch (_) {
      // Silently fail — ride stats are non-critical
    }
  }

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

      final publicUrl = SupabaseConfig.client.storage
          .from('avatars')
          .getPublicUrl(path);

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

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref),
);
