import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/utils/app_logger.dart';

// [SUPA-000] SupabaseConfig — central initialization and accessor for Supabase client.
class SupabaseConfig {
  SupabaseConfig._();

  static final _log = AppLogger('Supabase');

  // [SUPA-001] Environment flag — true when running against local Docker Supabase stack.
  static const bool isLocal = bool.fromEnvironment('LOCAL', defaultValue: false);

  // [SUPA-002] Credentials injected via --dart-define
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'http://127.0.0.1:53386',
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
      );
    }

    final url = effectiveUrl;

    await Supabase.initialize(
      url: url,
      publishableKey: supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
        autoRefreshToken: true,
      ),
      realtimeClientOptions: const RealtimeClientOptions(
        logLevel: RealtimeLogLevel.info,
      ),
    );

    _log.info('Initialized → $supabaseUrl (local: $isLocal)');
  }

  // [SUPA-004] Returns the appropriate Supabase URL based on environment.
  static String get effectiveUrl {
    if (isLocal) return supabaseUrl;
    if (supabaseUrl != 'http://127.0.0.1:53386') return supabaseUrl;
    throw StateError(
      'SUPABASE_URL is not configured for production. '
      'Set SUPABASE_URL via --dart-define or .env, or set LOCAL=true for development.',
    );
  }

  // [SUPA-005] The Supabase client instance.
  static SupabaseClient get client => Supabase.instance.client;

  // [SUPA-006] The currently authenticated user, or null.
  static User? get currentUser => client.auth.currentUser;

  // [SUPA-007] The current session, or null.
  static Session? get currentSession => client.auth.currentSession;

  // [SUPA-008] Rewrites a Supabase storage URL to use the current effective URL.
  /// Accepts URLs from any Supabase instance (local IP, old host, etc.) and
  /// replaces the origin with the current [effectiveUrl] while preserving the
  /// storage path. Returns the original URL if it doesn't contain a storage path.
  static String normalizeStorageUrl(String? rawUrl) {
    if (rawUrl == null || rawUrl.isEmpty) return '';
    final storageIndex = rawUrl.indexOf('/storage/v1/');
    if (storageIndex == -1) return rawUrl;
    final path = rawUrl.substring(storageIndex + '/storage/v1/'.length);
    return '$effectiveUrl/storage/v1/$path';
  }

  // [SUPA-009] Public storage URL for image widgets. Kong's key-auth guards
  // `/storage/v1/` (even public buckets), so the publishable `apikey` must ride
  // on the request; widgets like CachedNetworkImage send no headers. Normalizes
  // the origin first, then adds `apikey` without dropping existing params.
  static String publicImageUrl(String? rawUrl) {
    final normalized = normalizeStorageUrl(rawUrl);
    if (normalized.isEmpty || supabaseAnonKey.isEmpty) return normalized;
    final uri = Uri.tryParse(normalized);
    if (uri == null) return normalized;
    return uri
        .replace(queryParameters: {
          ...uri.queryParameters,
          'apikey': supabaseAnonKey,
        })
        .toString();
  }

  /// [E2EE-WS2] Extracts the bucket-relative object path from either a stored
  /// path (`<rideId>/<file>`) or a legacy full public/signed URL. Returns the
  /// raw value unchanged when it is already a bare path.
  static String storagePathFrom(String? raw) {
    if (raw == null || raw.isEmpty) return '';
    final publicIndex = raw.indexOf('/object/public/');
    if (publicIndex != -1) {
      final rest = raw.substring(publicIndex + '/object/public/'.length);
      final slash = rest.indexOf('/');
      return slash == -1 ? rest : rest.substring(slash + 1);
    }
    final signIndex = raw.indexOf('/object/sign/');
    if (signIndex != -1) {
      var rest = raw.substring(signIndex + '/object/sign/'.length);
      final q = rest.indexOf('?');
      if (q != -1) rest = rest.substring(0, q);
      final slash = rest.indexOf('/');
      return slash == -1 ? rest : rest.substring(slash + 1);
    }
    final authIndex = raw.indexOf('/object/authenticated/');
    if (authIndex != -1) {
      final rest = raw.substring(authIndex + '/object/authenticated/'.length);
      final slash = rest.indexOf('/');
      return slash == -1 ? rest : rest.substring(slash + 1);
    }
    if (raw.startsWith('http')) return raw; // unknown URL shape — caller handles
    return raw;
  }

  /// [E2EE-WS2] Resolves a ride photo path to a short-lived signed URL. The
  /// `ride_photos` bucket is private; a caller without SELECT (see the RLS
  /// policy) cannot mint a URL, so this throws for an unreadable photo.
  static Future<String?> signedRidePhotoUrl(
    String? pathOrUrl, {
    int expiresInSeconds = 3600,
  }) async {
    final path = storagePathFrom(pathOrUrl);
    if (path.isEmpty) return null;
    return client.storage
        .from('ride_photos')
        .createSignedUrl(path, expiresInSeconds);
  }
}
