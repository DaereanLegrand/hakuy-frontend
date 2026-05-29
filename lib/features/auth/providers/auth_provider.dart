import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../shared/services/supabase_config.dart';

// ── Auth State ────────────────────────────────────────────────────────────────
// [AUTH-001]
class AuthState {
  final User? user;
  final bool loading;
  final String? error;

  const AuthState({this.user, this.loading = false, this.error});

  bool get isAuthenticated => user != null;

  AuthState copyWith({User? user, bool? loading, String? error}) => AuthState(
        user: user ?? this.user,
        loading: loading ?? this.loading,
        error: error,
      );
}

// ── Auth Notifier ─────────────────────────────────────────────────────────────
// [AUTH-002]
class AuthNotifier extends StateNotifier<AuthState> {
  bool _suppressAuthEvents = false;

  AuthNotifier() : super(AuthState(user: SupabaseConfig.currentUser)) {
    // Listen to auth changes from Supabase
    SupabaseConfig.client.auth.onAuthStateChange.listen((data) {
      if (_suppressAuthEvents) return;
      state = state.copyWith(user: data.session?.user);
    });
  }

  final _googleSignIn = GoogleSignIn(scopes: ['email']);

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

  // [AUTH-004] Sends a 6-digit OTP to the user's email for signup verification.
  /// Creates the auth user if not yet registered (triggers handle_new_user).
  /// Does NOT create a session — the user is not authenticated until verifyOtp succeeds.
  Future<void> sendOtp(String email) async {
    _suppressAuthEvents = true;
    state = state.copyWith(loading: true);
    try {
      await SupabaseConfig.client.auth.signInWithOtp(
        email: email,
        shouldCreateUser: true,
      );
      _suppressAuthEvents = false;
      state = state.copyWith(loading: false);
    } on AuthException catch (e) {
      _suppressAuthEvents = false;
      state = state.copyWith(loading: false, error: e.message);
      rethrow;
    }
  }

  // [AUTH-004b] Verifies the OTP, creates a session, and sets the password.
  Future<void> verifyOtp(String email, String token, String password) async {
    state = state.copyWith(loading: true);
    try {
      await SupabaseConfig.client.auth.verifyOTP(
        email: email,
        token: token,
        type: OtpType.email,
      );
      await SupabaseConfig.client.auth.updateUser(
        UserAttributes(password: password),
      );
      _suppressAuthEvents = false;
      final user = SupabaseConfig.client.auth.currentUser;
      state = AuthState(user: user, loading: false);
    } catch (e) {
      _suppressAuthEvents = false;
      await SupabaseConfig.client.auth.signOut();
      state = state.copyWith(loading: false, error: e.toString());
      rethrow;
    }
  }

  // [AUTH-004c] Re-sends OTP for signup (for the "resend" button).
  Future<void> resendOtp(String email) async {
    await SupabaseConfig.client.auth.signInWithOtp(
      email: email,
      shouldCreateUser: false,
    );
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
    _suppressAuthEvents = false;
    await SupabaseConfig.client.auth.signOut();
    await _googleSignIn.signOut();
    state = const AuthState();
  }

  // ── Helpers ───────────────────────────────────────────────
  /// Queries profiles.onboarding_complete and returns the next route.
  /// Returns `Routes.map` if onboarding is done, `Routes.onboarding` otherwise (or null if no user).
  static Future<String?> routeAfterAuth() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return null;
    try {
      final profile = await SupabaseConfig.client
          .from('profiles')
          .select('onboarding_complete')
          .eq('id', user.id)
          .single();
      return (profile['onboarding_complete'] as bool?) == true
          ? Routes.map
          : Routes.onboarding;
    } catch (_) {
      return Routes.onboarding;
    }
  }

  /// Returns true if the error indicates the user's email is not confirmed.
  static bool isEmailNotConfirmed(Object error) {
    if (error is AuthException) {
      final msg = error.message.toLowerCase();
      return msg.contains('email not confirmed') ||
             msg.contains('email_not_confirmed');
    }
    return false;
  }

  /// Returns true if the error indicates an expired OTP token.
  static bool isExpiredOtpError(Object error) {
    final msg = error.toString().toLowerCase();
    return msg.contains('expired') || msg.contains('token has expired');
  }

  /// Returns true if the error is a Supabase rate limit (email sent, OTP verification, frequency).
  static bool isRateLimitError(Object error) {
    final msg = error.toString().toLowerCase();
    return msg.contains('rate limit') || msg.contains('rate_limit');
  }

  static bool isInvalidCredentialsError(Object error) {
    final msg = error.toString().toLowerCase();
    return msg.contains('invalid login') || msg.contains('invalid_credentials');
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
