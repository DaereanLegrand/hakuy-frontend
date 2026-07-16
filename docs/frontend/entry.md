# Juega! — Entry Point (`lib/main.dart`)

> **Last Updated:** 2026-06-11 (full codebase audit)

## Initialization Sequence
1. `WidgetsFlutterBinding.ensureInitialized()`
2. `AppLogger.init()` — Initializes file-based logging to `<Documents>/juega_debug.log`. Recovers previous crash markers. Wrapped in try-catch.
3. Global error handlers — `FlutterError.onError` and `PlatformDispatcher.instance.onError` log all unhandled errors to file, explain them via `_explainError()`, and preserve the red error screen. A `debugPrint` wrapper suppresses "Cancelled" noise from Flutter's internal `ImageStreamCompleter` and `FlutterError.dumpErrorToConsole` calls that bypass the standard handler. `_explainError()` maps 8 error types to human-readable descriptions: Cancelled (tile navigation), No daily seed (cron timing), Socket/HandshakeException (network), TimeoutException, PGRST (database), AuthException (session), StorageException (bucket), Barometer unavailable (simulator).
4. `initializeDateFormatting('es')` — Spanish locale formatting
5. **Orientation Lock** — Portrait only
6. **System UI Overlay** — Transparent status bar for map bleed-through
7. `SupabaseConfig.initialize()` — Async Supabase client setup with PKCE auth flow. Runtime checks for empty `SUPABASE_ANON_KEY`.
8. `FlutterBackgroundService().configure(...)` — Android foreground service setup for background tracking with GPS location type
9. `runApp(ProviderScope(child: JuegaApp()))` — Injects Riverpod providers at root

## `JuegaApp` (ConsumerWidget)
- Watches `routerProvider` and `activeThemeDataProvider`
- Returns `MaterialApp.router` with:
  - Debug banner disabled
  - Clamped text scaling (`0.85`–`1.15`) for UI consistency across accessibility settings
  - Configures `localizationsDelegates` with `AppLocalizations.delegate`, `supportedLocales: [Locale('es')]`, and `locale: const Locale('es')`
