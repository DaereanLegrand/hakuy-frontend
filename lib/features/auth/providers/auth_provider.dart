import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../shared/services/supabase_config.dart';

// ── Auth State ────────────────────────────────────────────────────────────────
// [AUTH-001]
class AuthState {
  final User? user;
  final bool loading;
  final String? error;

  const AuthState({this.user, this.loading = false, this.error});

  bool get isAuthenticated => user != null;

  // [AUTH-001b] Email is confirmed when `email_confirmed_at` is non-null.
  bool get isEmailConfirmed =>
      user?.emailConfirmedAt != null;

  AuthState copyWith({User? user, bool? loading, String? error}) => AuthState(
        user: user ?? this.user,
        loading: loading ?? this.loading,
        error: error,
      );
}

// ── Auth Notifier ─────────────────────────────────────────────────────────────
// [AUTH-002]
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState(user: SupabaseConfig.currentUser)) {
    // Listen to auth changes from Supabase
    SupabaseConfig.client.auth.onAuthStateChange.listen((data) {
      final newUser = data.session?.user;
      state = state.copyWith(user: newUser);
    });
  }

  final _googleSignIn = GoogleSignIn(scopes: ['email']);

  // ── Email Confirmation ────────────────────────────────────

  // [AUTH-002a] Force-refreshes user data to capture email_confirmed_at.
  Future<bool> checkEmailConfirmed() async {
    final res = await SupabaseConfig.client.auth.refreshSession();
    final confirmed = res.user?.emailConfirmedAt != null;
    state = state.copyWith(user: res.user);
    return confirmed;
  }

  // [AUTH-002b] Resends the confirmation email for the current user.
  Future<void> resendVerificationEmail() async {
    final email = state.user?.email;
    if (email == null) return;
    await SupabaseConfig.client.auth.resend(
      type: OtpType.signup,
      email: email,
    );
  }

  // ── Email Auth ────────────────────────────────────────────
  // [AUTH-003]
  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(loading: true);
    try {
      final res = await SupabaseConfig.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      state = state.copyWith(user: res.user, loading: false);
    } on AuthException catch (e) {
      state = state.copyWith(loading: false, error: e.message);
      rethrow;
    }
  }

  // [AUTH-004]
  Future<void> signUpWithEmail(String email, String password) async {
    state = state.copyWith(loading: true);
    try {
      final res = await SupabaseConfig.client.auth.signUp(
        email: email,
        password: password,
        emailRedirectTo: 'com.qallariy://login-callback',
      );
      state = state.copyWith(user: res.user, loading: false);
    } on AuthException catch (e) {
      state = state.copyWith(loading: false, error: e.message);
      rethrow;
    }
  }

  // ── Google Auth ───────────────────────────────────────────
  // [AUTH-005]
  Future<void> signInWithGoogle() async {
    state = state.copyWith(loading: true);
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        state = state.copyWith(loading: false);
        return;
      }
      final googleAuth = await googleUser.authentication;
      final res = await SupabaseConfig.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: googleAuth.accessToken,
      );
      state = state.copyWith(user: res.user, loading: false);
    } on AuthException catch (e) {
      state = state.copyWith(loading: false, error: e.message);
      rethrow;
    }
  }

  // ── Apple Auth ────────────────────────────────────────────
  // [AUTH-006]
  Future<void> signInWithApple() async {
    state = state.copyWith(loading: true);
    try {
      // Apple Sign In triggers Supabase PKCE OAuth flow
      await SupabaseConfig.client.auth.signInWithOAuth(
        OAuthProvider.apple,
        redirectTo: 'com.qallariy://login-callback',
      );
      state = state.copyWith(loading: false);
    } on AuthException catch (e) {
      state = state.copyWith(loading: false, error: e.message);
      rethrow;
    }
  }

  // ── Sign Out ───────────────────────────────────────────────
  // [AUTH-007]
  Future<void> signOut() async {
    await SupabaseConfig.client.auth.signOut();
    await _googleSignIn.signOut();
    state = const AuthState();
  }
}

// ── Providers ─────────────────────────────────────────────────────────────────
// [AUTH-008]
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);

// [AUTH-009]
final currentUserProvider = Provider<User?>(
  (ref) => ref.watch(authProvider).user,
);
