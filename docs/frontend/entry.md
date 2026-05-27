# Juega! — Entry Point (`lib/main.dart`)

## Initialization Sequence
1. `WidgetsFlutterBinding.ensureInitialized()`
2. `AppLogger.init()` — Initializes file-based logging to `<Documents>/juega_debug.log`. Recovers previous crash markers. Wrapped in try-catch.
3. `initializeDateFormatting('es')` — Spanish locale formatting
4. `FlutterBackgroundService().configure(...)` — Android foreground service setup for background tracking with GPS location type
5. **Orientation Lock** — Portrait + Landscape Left/Right (cyclists may mount device horizontally)
6. **System UI Overlay** — Transparent status bar for map bleed-through
7. `SupabaseConfig.initialize()` — Async Supabase client setup with PKCE auth flow. Runtime checks for empty `SUPABASE_ANON_KEY`.
8. **Global Error Handlers** — `FlutterError.onError` and `PlatformDispatcher.instance.onError` log all unhandled errors to file and preserve the red error screen
9. `runApp(ProviderScope(child: JuegaApp()))` — Injects Riverpod providers at root

## `JuegaApp` (ConsumerWidget)
- Watches `routerProvider` and `activeThemeDataProvider`
- Returns `MaterialApp.router` with:
  - Debug banner disabled
  - Clamped text scaling (`0.85`–`1.15`) for UI consistency across accessibility settings
