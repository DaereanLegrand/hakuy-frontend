import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileState {
  final Map<String, dynamic>? profile;
  final bool loading;
  final String? error;

  const ProfileState({this.profile, this.loading = false, this.error});

  ProfileState copyWith({Map<String, dynamic>? profile, bool? loading, String? error}) =>
      ProfileState(
        profile: profile ?? this.profile,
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
}

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref),
);
