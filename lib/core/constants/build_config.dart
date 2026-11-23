// [BUILD-000] Compile-time build configuration.
//
// Values are injected with `--dart-define` by the Makefile / Fastfile:
//   * LOCAL=true      — dev builds against the local Docker Supabase stack.
//   * PROD=true       — store/release builds (signed, real scoring/anti-cheat on).
//   * APP_ENV=dev|staging|prod — the release environment tag (the Makefile ENV).
//
// Defaults are chosen so a build missing the defines is treated as a DEV build
// (LOCAL=false but not PROD), never as production — anti-cheat enforcement is
// opt-in per build, so accidentally omitting the flag can never lock out QA.
class BuildConfig {
  BuildConfig._();

  /// True when running against the local Docker Supabase stack.
  static const bool isLocal =
      bool.fromEnvironment('LOCAL', defaultValue: false);

  /// True only for signed production builds (`make build ENV=… TARGET=…`).
  /// Gates strict anti-cheat such as rejecting mock GPS.
  static const bool isProd = bool.fromEnvironment('PROD', defaultValue: false);

  /// The release environment tag: `dev` | `staging` | `prod`.
  static const String appEnv =
      String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  /// Anti-cheat strictness: mocks are rejected only when explicitly in PROD.
  static const bool enforceNoMockLocation = isProd;

  /// [EASY-REGISTER] Debug-only auth: username-only, no OTP and no password.
  /// Enabled by default on the `easy-register` branch; override with
  /// `--dart-define=EASY_REGISTER=false`.
  static const bool easyRegister =
      bool.fromEnvironment('EASY_REGISTER', defaultValue: true);

  /// Domain used to synthesize the email for a username-only account.
  static const String easyRegisterDomain = 'hakuy.test';
}
