import 'package:supabase_flutter/supabase_flutter.dart';

/// Central access point for the Supabase client.
/// Call [SupabaseConfig.initialize] once in main() before runApp.
class SupabaseConfig {
  SupabaseConfig._();

  // ── Replace with your actual Supabase project values ──────
  // These will be populated after you create the Supabase project at
  // https://app.supabase.com → Project Settings → API
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://YOUR_PROJECT.supabase.co',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'YOUR_ANON_KEY',
  );

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
        autoRefreshToken: true,
      ),
      realtimeClientOptions: const RealtimeClientOptions(
        logLevel: RealtimeLogLevel.info,
      ),
    );
  }

  /// Shorthand for the Supabase client instance
  static SupabaseClient get client => Supabase.instance.client;

  /// Shorthand for the current authenticated user
  static User? get currentUser => client.auth.currentUser;

  /// Shorthand for the current session
  static Session? get currentSession => client.auth.currentSession;
}
