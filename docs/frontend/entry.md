# Juega! — Entry Point (`lib/main.dart`)

## Initialization Sequence
1. `WidgetsFlutterBinding.ensureInitialized()`
2. `AppLogger.init()` — Initializes file-based logging to `<Documents>/juega_debug.log`. Recovers previous crash markers. Wrapped in try-catch.
3. `initializeDateFormatting('es')` — Spanish locale formatting
4. **Orientation Lock** — Portrait + Landscape Left/Right (cyclists may mount device horizontally)
5. **System UI Overlay** — Transparent status bar for map bleed-through
6. `SupabaseConfig.initialize()` — Async Supabase client setup with PKCE auth flow. Runtime checks for empty `SUPABASE_ANON_KEY`.
7. **Global Error Handlers** — `FlutterError.onError` and `PlatformDispatcher.instance.onError` log all unhandled errors to file and preserve the red error screen
8. `runApp(ProviderScope(child: JuegaApp()))` — Injects Riverpod providers at root

## `JuegaApp` (ConsumerWidget)
- Watches `routerProvider` and `activeThemeDataProvider`
- Returns `MaterialApp.router` with:
  - Debug banner disabled
  - Clamped text scaling (`0.85`–`1.15`) for UI consistency across accessibility settings
