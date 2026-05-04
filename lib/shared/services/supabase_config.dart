import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// [SUPA-000] SupabaseConfig — central initialization and accessor for Supabase client.
///
/// Run with:  make dev
///   (or manually: flutter run --dart-define=LOCAL=true
///                             --dart-define=SUPABASE_URL=http://127.0.0.1:54321
///                             --dart-define=SUPABASE_ANON_KEY=[key from supabase start])
///
/// Production: flutter run --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co
///                         --dart-define=SUPABASE_ANON_KEY=[prod anon key]
class SupabaseConfig {
  SupabaseConfig._();

  // [SUPA-001] Environment flag — true when running against local Docker Supabase stack.
  static const bool isLocal = bool.fromEnvironment('LOCAL', defaultValue: false);

  // [SUPA-002] Credentials injected via --dart-define
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'http://127.0.0.1:54321',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  // [SUPA-003] Initialization — sets up Supabase client with PKCE auth flow and auto-refresh tokens.
  static Future<void> initialize() async {
    if (supabaseAnonKey.isEmpty) {
      throw StateError(
        '\n\n'
        '  ⚠️  SUPABASE_ANON_KEY is not set!\n'
        '  Run `make dev` instead of `flutter run` to inject credentials from .env.local\n\n',
      );
    }

    final url = effectiveUrl;

    await Supabase.initialize(
      url: url,
      anonKey: supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
        autoRefreshToken: true,
      ),
      realtimeClientOptions: const RealtimeClientOptions(
        logLevel: kDebugMode ? RealtimeLogLevel.info : RealtimeLogLevel.error,
      ),
    );

    if (kDebugMode) {
      // ignore: avoid_print
      print('[Supabase] Initialized → $supabaseUrl (local: $isLocal)');
    }
  }

  // [SUPA-004] Returns the appropriate Supabase URL based on environment.
  static String get effectiveUrl {
    if (isLocal) return supabaseUrl;
    if (supabaseUrl != 'http://127.0.0.1:54321') return supabaseUrl;
    throw StateError(
      'SUPABASE_URL is not configured for production. '
      'Set SUPABASE_URL via --dart-define or .env.local, or set LOCAL=true for development.',
    );
  }

  // [SUPA-005] The Supabase client instance.
  static SupabaseClient get client => Supabase.instance.client;

  // [SUPA-006] The currently authenticated user, or null.
  static User? get currentUser => client.auth.currentUser;

  // [SUPA-007] The current session, or null.
  static Session? get currentSession => client.auth.currentSession;
}
