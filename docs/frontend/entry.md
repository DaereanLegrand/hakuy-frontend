# Juega! — Entry Point (`lib/main.dart`)

> **Last Updated:** 2026-08-09 (full codebase audit)

## Initialization Sequence
1. `WidgetsFlutterBinding.ensureInitialized()`
2. `AppLogger.init()` — Initializes file-based logging to `<Documents>/juega_debug.log`. Recovers previous crash markers. Wrapped in try-catch.
3. Global error handlers — `FlutterError.onError` and `PlatformDispatcher.instance.onError` log all unhandled errors to file, explain them via `_explainError()`, and preserve the red error screen. A `debugPrint` wrapper applies two filters: (a) in release mode it suppresses `[SplashDebug]` messages (config-dump logs that would leak Supabase URLs/keys to the console), and (b) it suppresses "Cancelled" noise from Flutter's internal `ImageStreamCompleter` and `FlutterError.dumpErrorToConsole` calls that bypass the standard handler. `_explainError()` maps 8 error types to human-readable descriptions: Cancelled (tile navigation), No daily seed (cron timing), Socket/HandshakeException (network), TimeoutException, PGRST (database), AuthException (session), StorageException (bucket), Barometer unavailable (simulator).
4. `initializeDateFormatting(Platform.localeName)` — device-locale date formatting. Wrapped in try-catch (non-fatal if fails).
5. **Orientation Lock** — Portrait only. Wrapped in try-catch (non-fatal if fails).
6. **System UI Overlay** — Transparent status bar for map bleed-through
7. `SupabaseConfig.initialize()` — Async Supabase client setup with PKCE auth flow. Runtime checks for empty `SUPABASE_ANON_KEY`.
8. **Session recovery wait** — Gated on session **expiry** (`currentUser != null && session.isExpired`): waits up to **5 seconds** for the Supabase auth state change event to fire (confirming session validity). Prevents a flash of authenticated UI when the stored refresh token is invalid (e.g. local Supabase reset). Skips on timeout, unexpired sessions, or no user (S-CQ-002 — an unconditional wait dead-delayed every cold start).
9. `FlutterBackgroundService().configure(...)` — background tracking service configured for **both platforms**: `AndroidConfiguration` (foreground service with GPS `location` type, `autoStart: false`, `autoStartOnBoot: false`, `foregroundServiceNotificationId: 888`, initial notification title "Juega" + content via `_notificationStringForLocale()`) and `IosConfiguration` (`autoStart: false`, `onForeground: _onServiceStart`, `onBackground: _onServiceIosBackground`). `_notificationStringForLocale()` (main.dart:22-45) maps the device locale (via `localeName.split('_').first`) to a localized "Recording your route..." string across **18 locales**, falling back to English. Handlers: `_onServiceStart()` (main.dart:47-50) and `_onServiceIosBackground()` (main.dart:52-56) — both tagged `@pragma('vm:entry-point')` and both wire the `stop` event to `service.stopSelf()` (the iOS background one returns `true`).
10. **Fatal-error fallback** — if `SupabaseConfig.initialize()` throws, `_showFatalError()` (main.dart:86-111, [S-CQ-011]) runs a minimal `MaterialApp` (duplicate `localizationsDelegates` + `supportedLocales` — the same 18-locale list as `JuegaApp`) hosting `_FatalErrorScreen` (main.dart:113-144: black scaffold, `cloud_off` icon, `fatalErrorServerDown` l10n string). It waits 2s for the UI to paint, then calls `AppLogger.flushSync()` and `AppLogger.markCrash('Fatal error')` before `exit(0)` — `dart:io exit()` does not wait for async work, so pending log entries and the crash marker would otherwise never reach disk. The Supabase error is also logged via `crashLog.error(...)` before the screen is shown.
11. `runApp(ProviderScope(child: JuegaApp()))` — Injects Riverpod providers at root

## `JuegaApp` (ConsumerWidget)
- Watches `routerProvider` and `activeThemeDataProvider`
- Returns `MaterialApp.router` with:
  - Debug banner disabled
  - Clamped text scaling (`0.85`–`1.15`) for UI consistency across accessibility settings
  - Configures `localizationsDelegates` with `AppLocalizations.delegate`, `GlobalMaterialLocalizations.delegate`, `GlobalWidgetsLocalizations.delegate`, and `GlobalCupertinoLocalizations.delegate`. `supportedLocales: [Locale('en'), Locale('es'), Locale('fr'), Locale('pt'), Locale('ja'), Locale('zh'), Locale('de'), Locale('it'), Locale('ko'), Locale('ru'), Locale('ar'), Locale('hi'), Locale('nl'), Locale('tr'), Locale('vi'), Locale('th'), Locale('pl'), Locale('sv')]` — no hardcoded `locale`, the system picks the device locale. The same locale list is duplicated in the fatal-error screen (`_showFatalError()`, see step 10).
