# Juega! — Assets, Build & Implementation Details

## Assets

```yaml
assets:
  - assets/audio/
  - assets/animations/
  - assets/images/
  - assets/fonts/
  - assets/legal/
```

Audio, Lottie animation, and font asset directories exist on disk but most files have not been committed yet. The `assets/fonts/` directory is reserved for bundled font files. The `assets/legal/` directory contains `eula.txt` (End User License Agreement, Spanish) and `privacy_policy.txt` (Privacy Policy, Spanish), both loaded by their respective screens via `LegalTextScreen`. The privacy policy is also hosted at `https://juega-privacy.qallariy.lat/` for App Store and Play Store dashboards.

## Build & Development Workflow

| Target | Description |
|--------|-------------|
| `make supabase-start` | Starts local Supabase Docker stack |
| `make supabase-stop` | Stops local stack |
| `make supabase-status` | Show Supabase service URLs and keys |
| `make supabase-reset` | Resets DB and re-applies migrations + seeds |
| `make dev` | Runs Flutter against local Supabase (reads `.env.local`) |
| `make dev TARGET=ios` | Builds unsigned IPA for AltStore sideloading |
| `make dev TARGET=waydroid` | Resolves Waydroid IP and runs on Waydroid Android emulator |
| `make dev TARGET=<device-id>` | Runs on a specific Android device |
| `make build-local TARGET=ios` | Same as above, without running |
| `make prod` | Run Flutter against production Supabase (requires `PROD_ANON_KEY`) |
| `make run` | Runs Flutter without credential injection |
| `make build-local` | Debug APK with local credentials |
| `make install` | `adb install -r` release APK |
| `make ios-install` | Build IPA on macvm, pull back, sideload via AltServer |
| `make test` | Launch app via ADB monkey (alias for `adb shell monkey`) |
| `make clean` | Deletes APK/IPA outputs |
| `make android-logs` | Stream Android logs filtered to Flutter + crashes |
| `make ios-logs` | Stream iOS device system logs (requires `libimobiledevice`) |
| `make android-debug` | Run Android debug with DevTools and local credentials |
| `make ipa-local` | Shorthand for `make build-local TARGET=ios` |

**PREVIOUS=X flag:** The `build-local`, `install`, and `ios-install` targets accept `PREVIOUS=X` to checkout `HEAD~X`, build/install from that commit, then restore to the original HEAD. Example: `make build-local PREVIOUS=3` builds the debug APK from 3 commits ago.

**Dart Defines:**
- `LOCAL=true`
- `SUPABASE_URL=http://127.0.0.1:54321`
- `SUPABASE_ANON_KEY=<from .env.local>`

## Notable Implementation Details

### GPS Position Caching
Both `MapScreen` and `PlannedRouteEditorScreen` cache the last known GPS position in `SharedPreferences` under `cached_lat` and `cached_lng` keys. On launch, the cached position loads immediately (sync read after `getInstance()`) and the `FlutterMap` centers on it via `_mapController.move()`. When a real GPS fix arrives, the position updates and re-caches. This eliminates the Arequipa flash on subsequent launches. First-time users (no cache) fall back to the default Plaza de Armas coordinates until GPS resolves.

Entry points:
  - `MapScreen._loadCachedPosition()` — loads cache on init, moves map
  - `MapScreen._saveCachedPosition()` — called from `_getCurrentPosition()` and each `_startPositionStream` update
  - `PlannedRouteEditorScreen._loadCachedPosition()` — loads cache and moves map in create mode
  - `PlannedRouteEditorScreen._saveCachedPosition()` — called after successful GPS fix via `_initUserPosition()`

### Kalman Filter
The tracking engine implements a **1D Kalman filter** independently for latitude and longitude. Reduces GPS noise without a full geodesic model.

### Beast Mode Coupling
The tracking engine directly calls `themeProvider.notifier.setBeastMode()` through its `Ref`. Physical intensity drives UI theme — intentional for immediate visual feedback but creates a cross-feature dependency.

### Trail Painter Projection
`ThanosaTrailPainter` accepts `latLngToPixel`/`pixelToLatLng` callbacks. `_TrailLayer` wires them to `MapCamera.project`/`unproject` from `flutter_map`.

### Placeholder Data
- ProfileScreen: prisma gallery section awaits future implementation; "Rutas creadas" (planned routes) section is fully implemented with create/edit/delete + map editor
- SettingsScreen: routes public default toggle and time obfuscation are placeholder UI; privacy zones are fully implemented with a dedicated screen, provider, and database-backed fog-of-war filtering; legal section has both EULA and privacy policy in-app
- **Nation colors** (`lib/core/theme/app_colors.dart`): `nationCondor`, `nationPuma`, `nationSerpiente`, `nationVicuna` defined but never referenced — reserved for V1.5 team/nation feature
- **Pit stops:** Displayed on map with tappable detail sheets; no GPS proximity check-in logic exists yet (`pitStopCheckInRadiusMeters` is used as default fallback in `PitStop.fromJson`)

### Text Scale Clamping
`JuegaApp` wraps the child in `MediaQuery` with `textScaler` (`0.85`–`1.15`) to prevent layout breakage on extreme accessibility font sizes.

### Android Production Configuration
- **Release signing:** `android/app/build.gradle.kts` reads keystore path/alias from `android/key.properties` (gitignored) and password from `pass show android/juega/keystore-password`. Falls back to debug signing if either is unavailable.
- **Network security:** `android/app/src/main/res/xml/network_security_config.xml` blocks cleartext traffic globally, allowing it only for `localhost`, `127.0.0.1`, and `10.0.2.2` (emulator). Referenced in `AndroidManifest.xml` via `android:networkSecurityConfig`.
- **CI:** No Android CI workflow — APK/AAB builds are performed locally via `flutter build apk --release` / `flutter build appbundle --release` with `--dart-define` for Supabase credentials.

### iOS App Store Compliance
- **Privacy manifest:** `ios/Runner/PrivacyInfo.xcprivacy` declares 5 API categories (UserDefaults, FileTimestamp, SystemBootTime, DiskSpace, Location) with reasons and 7 collected data types (PreciseLocation, CoarseLocation, UserID, EmailAddress, Name, Photos, Fitness). `NSPrivacyTracking` set to `false`.
- **CI:** `.github/workflows/build-ios.yml` manually dispatches App Store IPA builds. Uses Apple Distribution certificate (P12) + provisioning profile from GitHub Secrets. Exports `app-store` IPA via xcodebuild. Team: G4Z4T2RXP8.
