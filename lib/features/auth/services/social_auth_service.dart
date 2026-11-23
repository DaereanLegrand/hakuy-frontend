import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors/app_error.dart';
import '../../../shared/services/supabase_config.dart';

/// Native social sign-in (Google + Apple) via the GoTrue id-token flow.
///
/// Both providers obtain an ID token on-device and exchange it through
/// [GoTrueClient.signInWithIdToken] — no browser redirect, no OAuth callback
/// URL. Hakuy has no anonymous/guest users, so unlike Samay there is no
/// `linkIdentityWithIdToken` path: a social sign-in always signs a new or
/// existing provider-identified account straight in.
///
/// Configuration is compile-time (`--dart-define`), injected by the Makefile /
/// release material:
///   * GOOGLE_OAUTH_CLIENT_ID     — the Web client id (serverClientId)
///   * GOOGLE_OAUTH_IOS_CLIENT_ID — the iOS client id (required on iOS/macOS)
class SocialAuthService {
  SocialAuthService._();

  static const String _googleServerClientId = String.fromEnvironment(
    'GOOGLE_OAUTH_CLIENT_ID',
  );

  static const String _googleIosClientId = String.fromEnvironment(
    'GOOGLE_OAUTH_IOS_CLIENT_ID',
  );

  static GoTrueClient get _auth => SupabaseConfig.client.auth;

  static bool _googleInitialized = false;

  /// True when the builds' defines carry enough to attempt a Google sign-in.
  /// Lets the UI hide the button instead of failing on tap.
  static bool get isGoogleConfigured {
    if (_googleServerClientId.isEmpty) return false;
    final applePlatform = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    return !applePlatform || _googleIosClientId.isNotEmpty;
  }

  /// True when Apple sign-in can be attempted (iOS/macOS only).
  static bool get isAppleConfigured {
    final applePlatform = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    return applePlatform;
  }

  /// Native Google Sign-In: obtain the ID token on-device, then exchange it
  /// with Supabase. Throws [ValidationError] when the build is not configured
  /// and [UnauthorizedError] when Google returns no token.
  static Future<void> signInWithGoogle() async {
    if (_googleServerClientId.isEmpty) {
      throw const ValidationError(
        'google.oauth',
        'Google sign-in is not configured (GOOGLE_OAUTH_CLIENT_ID missing).',
      );
    }
    final applePlatform = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    if (applePlatform && _googleIosClientId.isEmpty) {
      throw const ValidationError(
        'google.oauth.ios',
        'Google sign-in is not configured (GOOGLE_OAUTH_IOS_CLIENT_ID missing).',
      );
    }

    final googleSignIn = GoogleSignIn.instance;
    if (!_googleInitialized) {
      await googleSignIn.initialize(
        serverClientId: _googleServerClientId,
        clientId: applePlatform ? _googleIosClientId : null,
      );
      _googleInitialized = true;
    }

    final account = await googleSignIn.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw const UnauthorizedError();
    }
    await _auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
    );
  }

  /// Native Sign in with Apple. Apple receives the SHA-256 hex digest of the
  /// nonce; the raw nonce goes to Supabase so it can verify the token.
  static Future<void> signInWithApple() async {
    final rawNonce = _randomNonce();
    final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();
    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: const [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: hashedNonce,
    );
    final idToken = credential.identityToken;
    if (idToken == null || idToken.isEmpty) {
      throw const UnauthorizedError();
    }
    await _auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: idToken,
      nonce: rawNonce,
    );
  }

  /// True when the user dismissed the provider sheet — a no-op, not an error.
  static bool isCancellation(Object error) {
    if (error is GoogleSignInException) {
      return error.code == GoogleSignInExceptionCode.canceled;
    }
    if (error is SignInWithAppleAuthorizationException) {
      return error.code == AuthorizationErrorCode.canceled;
    }
    return false;
  }

  static String _randomNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }
}
