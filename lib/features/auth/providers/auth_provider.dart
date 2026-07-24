import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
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
  final _log = AppLogger('Auth');

  bool _suppressAuthEvents = false;
  bool _listenerSetup = false;

  @override
  Future<AuthState> build() async {
    debugPrint('[SplashDebug] AuthNotifier build() started');
    User? user;
    try {
      user = SupabaseConfig.currentUser;
      debugPrint('[SplashDebug] AuthNotifier currentUser=${user?.id} email=${user?.email} confirmedAt=${user?.emailConfirmedAt}');
    } catch (e, st) {
      debugPrint('[SplashDebug] AuthNotifier currentUser threw: $e\n$st');
    }

    if (!_listenerSetup) {
      _listenerSetup = true;
      debugPrint('[SplashDebug] AuthNotifier setting up auth listener');
      SupabaseConfig.client.auth.onAuthStateChange.listen((data) {
        debugPrint('[SplashDebug] AuthNotifier event: ${data.event} user=${data.session?.user?.id}');
        if (_suppressAuthEvents) {
          debugPrint('[SplashDebug] AuthNotifier suppressed event');
          return;
        }
        state = AsyncData(AuthState(user: data.session?.user));
      });
    }

    debugPrint('[SplashDebug] AuthNotifier build() returning user=${user?.id}');
    return AuthState(user: user);
  }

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
    } on AuthException catch (e, st) {
      _log.error('signIn failed: code=${e.code} msg=${e.message}', e, st);
      state = AsyncError(e.toAppError(), st);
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
    } on AuthException catch (e, st) {
      _suppressAuthEvents = false;
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } catch (e, st) {
      _suppressAuthEvents = false;
      _log.error('sendOtp failed', e, st);
      state = AsyncError(e.toAppError(), st);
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
    } catch (e, st) {
      _suppressAuthEvents = false;
      await SupabaseConfig.client.auth.signOut();
      state = AsyncError(e.toAppError(), st);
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

  // ── Password Reset ──────────────────────────────────────────
  // [AUTH-010]
  Future<void> resetPasswordForEmail(String email) async {
    state = const AsyncLoading<AuthState>();
    try {
      await SupabaseConfig.client.auth.resetPasswordForEmail(email);
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e, st) {
      _log.error('resetPasswordForEmail failed: code=${e.code}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    }
  }

  // [AUTH-011]
  Future<void> updatePassword(String newPassword) async {
    state = const AsyncLoading<AuthState>();
    try {
      await SupabaseConfig.client.auth.updateUser(
        UserAttributes(password: newPassword),
      );
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e, st) {
      _log.error('updatePassword failed: code=${e.code}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    }
  }

  // ── Sign Out ───────────────────────────────────────────────
  // [AUTH-007]
  Future<void> signOut() async {
    _suppressAuthEvents = false;
    await SupabaseConfig.client.auth.signOut();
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
  (ref) => ref.watch(authProvider).asData?.value?.user,
);
