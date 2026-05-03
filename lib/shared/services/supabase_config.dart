import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Central access point for the Supabase client.
/// Call [SupabaseConfig.initialize] once in main() before runApp.
///
/// ── Local dev  ──────────────────────────────────────────────────────────────
/// Run with:  make dev
  ///            (or manually: flutter run --dart-define=LOCAL=true
  ///                                      --dart-define=SUPABASE_URL=http://127.0.0.1:54321
  ///                                      --dart-define=SUPABASE_ANON_KEY=[key from supabase start])
  ///
  /// ── Production ──────────────────────────────────────────────────────────────
  /// Run with:  flutter run --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co
  ///                        --dart-define=SUPABASE_ANON_KEY=[prod anon key]
class SupabaseConfig {
  SupabaseConfig._();

  // ── Environment flags ─────────────────────────────────────────────────────

  /// true when running against the local Docker Supabase stack.
  static const bool isLocal = bool.fromEnvironment('LOCAL', defaultValue: false);

  // ── Credentials (injected via --dart-define) ──────────────────────────────

  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'http://127.0.0.1:54321', // local fallback
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '', // will be populated from .env.local via make dev
  );

  // ── Initialization ────────────────────────────────────────────────────────

  static Future<void> initialize() async {
    assert(
      supabaseAnonKey.isNotEmpty,
      '\n\n'
      '  ⚠️  SUPABASE_ANON_KEY is empty!\n'
      '  Run `make dev` instead of `flutter run` to inject credentials from .env.local\n\n',
    );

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

  // ── Shorthand accessors ───────────────────────────────────────────────────

  // ── Production helper ─────────────────────────────────────────────────────

  /// Returns the appropriate Supabase URL based on environment.
  /// Local dev: http://127.0.0.1:54321 (or dart-define override)
  /// Production: https://juega-api.qallariy.lat
  static String get effectiveUrl {
    if (isLocal) return supabaseUrl;
    // If a non-default URL was injected via dart-define, use it;
    // otherwise fall back to the production domain.
    if (supabaseUrl != 'http://127.0.0.1:54321') return supabaseUrl;
    return 'https://juega-api.qallariy.lat';
  }

  // ── Shorthand accessors ───────────────────────────────────────────────────

  /// The Supabase client instance.
  static SupabaseClient get client => Supabase.instance.client;

  /// The currently authenticated user, or null.
  static User? get currentUser => client.auth.currentUser;

  /// The current session, or null.
  static Session? get currentSession => client.auth.currentSession;
}
