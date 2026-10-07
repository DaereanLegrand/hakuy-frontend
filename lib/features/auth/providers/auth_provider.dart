import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import '../../../core/router/app_router.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/constants/build_config.dart';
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

  // [S-CQ-001] Monotonic auth transaction counter — replaces the mutable
  // `_suppressAuthEvents` bool. Each async op captures
  // `final txId = ++_authTxId;` and re-checks `shouldApplyState(txId, _authTxId)`
  // after every await (last-writer-wins). `_settledTxId` records the last
  // completed op: while `_authTxId != _settledTxId` an op is in flight and the
  // auth listener is gated (gotrue emits `AuthChangeEvent.signedIn`
  // synchronously inside `verifyOTP` — gotrue 2.26.0 source). Both counters
  // only ever increase, so the gate can never be left stuck in the
  // "suppressed" state by interleaved sendOtp/verifyOtp calls, and a
  // superseded op can never clobber a newer op's state.
  int _authTxId = 0;
  int _settledTxId = 0;

  // [S-CQ-003] Subscription kept as a field so the auth listener can be
  // cancelled in `ref.onDispose` — gotrue's BehaviorSubject would otherwise
  // hold the listener closure and prevent the notifier from being GC'd.
  StreamSubscription<supabase.AuthState>? _authSub;
  bool _listenerSetup = false;

  /// Pure last-writer-wins check: only the current tx may mutate state.
  static bool shouldApplyState(int capturedTxId, int currentTxId) =>
      capturedTxId == currentTxId;

  /// Pure listener gate: true while an auth op is in flight. Both ids are
  /// monotonic and every op settles in a `finally`, so the gate never sticks.
  static bool isAuthTxInFlight(int currentTxId, int settledTxId) =>
      currentTxId != settledTxId;

  @override
  Future<AuthState> build() async {
    _log.debug('build() started');
    User? user;
    try {
      user = SupabaseConfig.currentUser;
      _log.debug('currentUser=${user?.id} email=${user?.email} confirmedAt=${user?.emailConfirmedAt}');
    } catch (e, st) {
      _log.warn('currentUser threw', e, st);
    }

    if (!_listenerSetup) {
      _listenerSetup = true;
      _log.debug('setting up auth listener');
      _authSub ??= SupabaseConfig.client.auth.onAuthStateChange.listen((data) {
        // [S-CQ-001] Gate on the monotonic tx counter instead of a raw bool.
        if (isAuthTxInFlight(_authTxId, _settledTxId)) {
          _log.debug('auth event ${data.event.name} ignored (tx in flight)');
          return;
        }
        state = AsyncData(AuthState(user: data.session?.user));
      });
      // [S-CQ-003] Cancel the subscription when the provider is disposed.
      ref.onDispose(() => _authSub?.cancel());
    }

    _log.debug('build() returning user=${user?.id}');
    return AuthState(user: user);
  }

  // ── Email Auth ────────────────────────────────────────────
  // [AUTH-003]
  Future<void> signInWithEmail(String email, String password) async {
    final txId = ++_authTxId;
    state = const AsyncLoading<AuthState>();
    try {
      final res = await SupabaseConfig.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (!shouldApplyState(txId, _authTxId)) return;
      state = AsyncData(AuthState(user: res.user));
    } on AuthException catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('signIn failed: code=${e.code} msg=${e.message}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
  }

  // [AUTH-004] Sends a 6-digit OTP to the user's email for signup verification.
  /// Creates the auth user if not yet registered (triggers handle_new_user).
  /// Does NOT create a session — the user is not authenticated until verifyOtp succeeds.
  Future<void> sendOtp(String email) async {
    final txId = ++_authTxId;
    state = const AsyncLoading<AuthState>();
    try {
      // [S-CQ-001] signInWithOtp emits no auth events in gotrue >= 2.21
      // (verified in the gotrue 2.26.0 source — plain HTTP POST to /otp), so
      // the old suppression flag was dead weight here; the tx counter still
      // guards against interleaved ops clobbering each other's state.
      await SupabaseConfig.client.auth.signInWithOtp(
        email: email,
        shouldCreateUser: true,
      );
      if (!shouldApplyState(txId, _authTxId)) return;
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('sendOtp failed: code=${e.code} msg=${e.message}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('sendOtp failed', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
  }

  // [AUTH-004b] Verifies the OTP, creates a session, and sets the password.
  Future<void> verifyOtp(String email, String token, String password) async {
    final txId = ++_authTxId;
    state = const AsyncLoading<AuthState>();
    try {
      // [S-CQ-001] verifyOTP emits AuthChangeEvent.signedIn synchronously on
      // session creation (gotrue 2.26.0 source) — the listener gate drops it
      // while this tx is in flight; this method writes the final state itself.
      await SupabaseConfig.client.auth.verifyOTP(
        email: email,
        token: token,
        type: OtpType.email,
      );
      // [S-CQ-001] Re-check after the verifyOTP round-trip: a superseded tx
      // must not keep mutating server-side state (updateUser) nor publish
      // its result — superseded ops swallow their outcome.
      if (!shouldApplyState(txId, _authTxId)) return;
      await SupabaseConfig.client.auth.updateUser(
        UserAttributes(password: password),
      );
      if (!shouldApplyState(txId, _authTxId)) return;
      final user = SupabaseConfig.client.auth.currentUser;
      state = AsyncData(AuthState(user: user));
    } catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('verifyOtp failed', e, st);
      // [S-CQ-001] Only the current tx may sign out; a superseded tx must not
      // destroy the session the newer op is still using.
      await SupabaseConfig.client.auth.signOut();
      // [S-CQ-001] The signOut round-trip is a suspension point: a newer tx
      // can start AND complete while it is in flight (e.g. the OTP screen's
      // Back button → notifier.signOut(), which is not gated by _loading).
      // Re-check before publishing the error: a superseded op swallows its
      // outcome — no state write and no rethrow — exactly like every other
      // superseded path in this file, so the newer op's state is never
      // clobbered by a stale AsyncError.
      if (!shouldApplyState(txId, _authTxId)) return;
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
  }

  // [AUTH-004c] Re-sends OTP for signup (for the "resend" button).
  Future<void> resendOtp(String email) async {
    await SupabaseConfig.client.auth.signInWithOtp(
      email: email,
      shouldCreateUser: false,
    );
  }

  // [EASY-REGISTER] Username-only, no OTP, no onboarding. The email is
  // synthesized from the username and the password is always `tester123`, so a
  // returning username signs straight back in. Every required profile value is
  // prefilled (public + 1h) and onboarding is marked complete, so the app goes
  // straight to the map. Safe only because the debug stack autoconfirms email.
  Future<void> easyRegister(String username) async {
    final txId = ++_authTxId;
    state = const AsyncLoading<AuthState>();
    final handle = username.trim().toLowerCase();
    final email = '$handle@${BuildConfig.easyRegisterDomain}';
    const password = 'tester123';
    try {
      try {
        final res = await SupabaseConfig.client.auth.signUp(
          email: email,
          password: password,
          data: {'username': handle, 'display_name': handle},
        );
        if (res.session == null) {
          // signUp is obfuscated to a no-session user when it already exists.
          await SupabaseConfig.client.auth.signInWithPassword(
            email: email,
            password: password,
          );
        }
      } on AuthException catch (e) {
        // A pre-seeded account (e.g. the `admin` username) rejects signUp with
        // `user_already_exists`; fall back to a normal password sign-in.
        final alreadyRegistered = e.code == 'user_already_exists' ||
            e.message.toLowerCase().contains('already');
        if (!alreadyRegistered) rethrow;
        await SupabaseConfig.client.auth.signInWithPassword(
          email: email,
          password: password,
        );
      }
      if (!shouldApplyState(txId, _authTxId)) return;
      await _prefillProfile(handle);
      if (!shouldApplyState(txId, _authTxId)) return;
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('easyRegister failed: code=${e.code} msg=${e.message}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
  }

  // [EASY-REGISTER] All required profile values, prefilled so no onboarding runs.
  Future<void> _prefillProfile(String handle) async {
    final uid = SupabaseConfig.currentUser?.id;
    if (uid == null) return;
    try {
      await SupabaseConfig.client.from(SupabaseSchema.profiles).update({
        SupabaseSchema.colDisplayName: handle,
        SupabaseSchema.colActivityType: 'bike',
        SupabaseSchema.colThemePreference: 'auto',
        SupabaseSchema.colTimeObfuscationMinutes: 60,
        SupabaseSchema.colIsPublicByDefault: 'public',
        SupabaseSchema.colOnboardingComplete: true,
      }).eq(SupabaseSchema.colId, uid);
    } catch (e, st) {
      _log.warn('easyRegister profile prefill failed', e, st);
    }
  }

  // ── Password Reset ──────────────────────────────────────────
  // [AUTH-010]
  Future<void> resetPasswordForEmail(String email) async {
    final txId = ++_authTxId;
    state = const AsyncLoading<AuthState>();
    try {
      await SupabaseConfig.client.auth.resetPasswordForEmail(email);
      if (!shouldApplyState(txId, _authTxId)) return;
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('resetPasswordForEmail failed: code=${e.code}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
  }

  // [AUTH-011]
  Future<void> updatePassword(String newPassword) async {
    final txId = ++_authTxId;
    state = const AsyncLoading<AuthState>();
    try {
      await SupabaseConfig.client.auth.updateUser(
        UserAttributes(password: newPassword),
      );
      if (!shouldApplyState(txId, _authTxId)) return;
      state = AsyncData(AuthState(user: SupabaseConfig.currentUser));
    } on AuthException catch (e, st) {
      if (!shouldApplyState(txId, _authTxId)) return;
      _log.error('updatePassword failed: code=${e.code}', e, st);
      state = AsyncError(e.toAppError(), st);
      rethrow;
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
  }

  // ── Sign Out ───────────────────────────────────────────────
  // [AUTH-007]
  Future<void> signOut() async {
    final txId = ++_authTxId;
    try {
      await SupabaseConfig.client.auth.signOut();
    } finally {
      if (shouldApplyState(txId, _authTxId)) _settledTxId = txId;
    }
    if (!shouldApplyState(txId, _authTxId)) return;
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
    } catch (e, st) {
      // [AUTH-012] A failed profile query is a stale/unusable session — clear it
      // and route to login. Never fall back to onboarding.
      AppLogger('Auth').error('routeAfterAuth profile query failed', e, st);
      try {
        await SupabaseConfig.client.auth.signOut();
      } catch (_) {}
      return Routes.login;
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
