import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../core/constants/supabase_schema.dart';

// ── Auth State ────────────────────────────────────────────────────────────────
// [AUTH-001]
class AuthState {
  final User? user;
  const AuthState({this.user});
  bool get isAuthenticated => user != null;
  AuthState copyWith({User? user}) => AuthState(user: user ?? this.user);
}

// ── Auth Notifier ─────────────────────────────────────────────────────────────
// [AUTH-002]
class AuthNotifier extends AsyncNotifier<AuthState> {
  bool _suppressAuthEvents = false;
  bool _listenerSetup = false;

  @override
  Future<AuthState> build() async {
    final user = SupabaseConfig.currentUser;

    if (!_listenerSetup) {
      _listenerSetup = true;
      SupabaseConfig.client.auth.onAuthStateChange.listen((data) {
        if (_suppressAuthEvents) return;
        state = AsyncData(AuthState(user: data.session?.user));
      });
    }

    return AuthState(user: user);
  }

  final _googleSignIn = GoogleSignIn(scopes: ['email']);

  // ── Email Auth ────────────────────────────────────────────
  // [AUTH-003]
  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading<AuthState>();
    try {
      final res = await SupabaseConfig.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      state = AsyncData(AuthState(user: res.user));
    } on AuthException catch (e) {
      debugPrint('[JUEGA][AUTH] signInWithEmail failed — code: ${e.code}, message: ${e.message}');
      state = AsyncError(e.toAppError(), StackTrace.current);
      rethrow;
    }
  }

  // [AUTH-004] Sends a 6-digit OTP to the user's email for signup verification.
  /// Creates the auth user if not yet registered (triggers handle_new_user).
  /// Does NOT create a session — the user is not authenticated until verifyOtp succeeds.
  Future<void> sendOtp(String email) async {
    _suppressAuthEvents = true;
    state = const AsyncLoading<AuthState>();
    try {
      await SupabaseConfig.client.auth.signInWithOtp(
        email: email,
        shouldCreateUser: true,
      );
      _suppressAuthEvents = false;
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e) {
      _suppressAuthEvents = false;
      state = AsyncError(e.toAppError(), StackTrace.current);
      rethrow;
    }
  }

  // [AUTH-004b] Verifies the OTP, creates a session, and sets the password.
  Future<void> verifyOtp(String email, String token, String password) async {
    state = const AsyncLoading<AuthState>();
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
      state = AsyncData(AuthState(user: user));
    } catch (e) {
      _suppressAuthEvents = false;
      await SupabaseConfig.client.auth.signOut();
      state = AsyncError(e.toAppError(), StackTrace.current);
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
    state = const AsyncLoading<AuthState>();
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
        return;
      }
      final googleAuth = await googleUser.authentication;
      final res = await SupabaseConfig.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: googleAuth.accessToken,
      );
      state = AsyncData(AuthState(user: res.user));
    } on AuthException catch (e) {
      state = AsyncError(e.toAppError(), StackTrace.current);
      rethrow;
    }
  }

  // ── Apple Auth ────────────────────────────────────────────
  // [AUTH-006]
  Future<void> signInWithApple() async {
    state = const AsyncLoading<AuthState>();
    try {
      // Apple Sign In triggers Supabase PKCE OAuth flow
      await SupabaseConfig.client.auth.signInWithOAuth(
        OAuthProvider.apple,
        redirectTo: 'com.qallariy://login-callback',
      );
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e) {
      state = AsyncError(e.toAppError(), StackTrace.current);
      rethrow;
    }
  }

  // ── Sign Out ───────────────────────────────────────────────
  // [AUTH-007]
  Future<void> signOut() async {
    _suppressAuthEvents = false;
    await SupabaseConfig.client.auth.signOut();
    await _googleSignIn.signOut();
    state = const AsyncData(AuthState());
  }

  // ── Helpers ───────────────────────────────────────────────
  /// Queries profiles.onboarding_complete and returns the next route.
  /// Returns `Routes.map` if onboarding is done, `Routes.onboarding` otherwise (or null if no user).
  static Future<String?> routeAfterAuth() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return null;
    try {
      final profile = await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .select(SupabaseSchema.colOnboardingComplete)
          .eq(SupabaseSchema.colId, user.id)
          .single();
      return (profile[SupabaseSchema.colOnboardingComplete] as bool?) == true
          ? Routes.map
          : Routes.onboarding;
    } catch (_) {
      return Routes.onboarding;
    }
  }

  /// Returns true if the error indicates an expired OTP token.
  static bool isExpiredOtpError(Object error) {
    if (error is AuthException) {
      return error.code == 'otp_expired';
    }
    return false;
  }

  /// Returns true if the error is a Supabase rate limit (email sent, OTP verification, frequency).
  static bool isRateLimitError(Object error) {
    if (error is AuthException) {
      return error.code == 'over_request_rate_limit' ||
             error.code == 'over_email_send_rate_limit' ||
             error.code == 'over_sms_send_rate_limit';
    }
    return false;
  }

  static bool isInvalidCredentialsError(Object error) {
    if (error is AuthException) {
      return error.code == 'invalid_credentials';
    }
    return false;
  }
}

// ── Providers ─────────────────────────────────────────────────────────────────
// [AUTH-008]
final authProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

// [AUTH-009]
final currentUserProvider = Provider<User?>(
  (ref) => ref.watch(authProvider).valueOrNull?.user,
);
