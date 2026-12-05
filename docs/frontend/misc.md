# Hakuy — Assets, Build & Implementation Details

> **Last Updated:** 2026-08-09 (full codebase audit)

## Assets

```yaml
assets:
  - assets/audio/
  - assets/animations/
  - assets/icons/
  - assets/images/
  - assets/fonts/
  - assets/legal/
```

Audio, Lottie animation, and font asset directories exist on disk but most files have not been committed yet. The `assets/fonts/` directory is reserved for bundled font files. The `assets/legal/` directory contains `eula.txt` (End User License Agreement, Spanish) and `privacy_policy.txt` (Privacy Policy, Spanish), both loaded by their respective screens via `LegalTextScreen`. The privacy policy and terms are also published at `https://hakuy.qallariy.lat/privacy` and `https://hakuy.qallariy.lat/terms` for App Store and Play Store dashboards.

## Build & Development Workflow

| Target | Description |
|--------|-------------|
| `make start APP=hakuy ENV=testing-local` | Starts local Supabase Docker stack (backend repo) |
| `make stop APP=hakuy ENV=testing-local` | Stops local stack |
| `make status APP=hakuy ENV=testing-local` | Show Supabase Docker container status |
| `make reset APP=hakuy ENV=testing-local` | Resets DB and re-applies migrations + seeds |
| `make dev ENV=<testing-local\|testing\|prod>` | Runs Flutter against the selected ENV: `testing` (tunneled API), `testing-local` (local stack, Kong `53386`), or `prod` |
| `make dev ENV=<env> TARGET=waydroid` | Resolves Waydroid IP and runs on Waydroid Android emulator |
| `make dev ENV=<env> TARGET=android` | Runs on first emulator device |
| `make dev ENV=<env> TARGET=<device-id>` | Runs on a specific Android device |
| `make dev ENV=<env> TARGET=ios` | Runs on connected iOS physical device via `idevice_id` |
| `make dev ENV=<env> TARGET=simulator` | Runs on booted iOS simulator via `xcrun simctl` |
| `make build ENV=<testing-local\|testing\|prod>` | Build for the selected ENV (`prod` is a signed AAB) |
| `make build ENV=<env> TARGET=ios-adhoc` | Build ad-hoc IPA locally via fastlane (no upload) |
| `make deploy ENV=<env> TARGET=ios TRACK=<internal\|external\|prod>` | Build + upload IPA to the named TestFlight/App Store track |
| `make deploy ENV=<env> TARGET=android TRACK=<internal\|alpha\|beta\|production>` | Build + upload AAB to the named Play track |
| `make release ENV=<env>` | Build ios + android artifacts (no upload) |
| `make install ENV=<env>` | `adb install -r` release APK |
| `make install ENV=<env> TARGET=ios-adhoc` | Install IPA via `devicectl` |
| `make clear TARGET=waydroid\|android` | Clear app data via ADB |
| `make clean` | Runs `flutter clean` (removes `build/` and `.dart_tool/` directories) |
| `make test` | Static Makefile test (`test/opt-008-makefile-static.sh`) + `flutter test test/tail` |

**Dart Defines:**
`ENV` is required on every build/dev verb; there is no default. There is no
frontend `.env`. With `ENV=testing-local`, build/dev target the **local Docker
stack** and read `../backend/.env/testing-local.env`:
- `LOCAL=true`, `PROD=false`
- `SUPABASE_URL=http://<TESTING_HOST>:53396`
- `SUPABASE_ANON_KEY=<stack SUPABASE_ANON_KEY>`
- `GOOGLE_OAUTH_CLIENT_ID` / `GOOGLE_OAUTH_IOS_CLIENT_ID` (web/iOS split)

`ENV=testing|staging|prod` are **release** envs: they fetch the vault profile
(`tools/release-secrets.sh` → RAM disk) and produce signed artifacts. `testing`
maps to the `dev` Android flavor and `APP_ENV=dev`; it differs from staging/prod
only by the vault profile and the app-env tag. `PROD`, `TESTING`, `URL`, and
`KEY` are not inputs.

## Notable Implementation Details

### GPS Position Caching
Both `MapScreen` and `PlannedRouteEditorScreen` cache the last known GPS position in `SharedPreferences` under `cached_lat` and `cached_lng` keys. On launch, the cached position loads immediately (sync read after `getInstance()`) and the `FlutterMap` centers on it via `_mapController.move()`. When a real GPS fix arrives, the position updates and re-caches. This eliminates the jump from the default center on subsequent launches. First-time users (no cache) fall back to the default coordinates until GPS resolves.

**Edit mode exception (`PlannedRouteEditorScreen`):** when editing an existing route (`_isEditing == true`), both `_loadCachedPosition()` and `_initUserPosition()` skip `_mapController.move()` so the map stays centered on the route's first waypoint set by `_loadExisting()`. A floating `my_location` button in the bottom-left corner provides explicit recentering on the user's GPS position in both create and edit modes.

Entry points:
  - `MapScreen._loadCachedPosition()` — loads cache on init, moves map
  - `MapScreen._saveCachedPosition()` — called from `_getCurrentPosition()` and each `_startPositionStream` update
  - `PlannedRouteEditorScreen._loadCachedPosition()` — loads cache and moves map in create mode only (skipped in edit mode)
  - `PlannedRouteEditorScreen._initUserPosition()` — gets GPS fix, caches it, moves map in create mode only (skipped in edit mode)
  - `PlannedRouteEditorScreen._saveCachedPosition()` — called after successful GPS fix via `_initUserPosition()`

### Retry Vector Tile Provider
`RetryVectorTileProvider` (`lib/shared/services/retry_vector_tile_provider.dart`) wraps any `VectorTileProvider` with resilience logic. On tile fetch failure, it retries up to 3 times at 1s intervals. If all retries fail, the tile enters a 5min cooldown to avoid hammering a degraded server. Per-tile attempt counts and cooldown expiry are tracked in memory. Used in `MapScreen`, `PlannedRouteEditorScreen`, and `RideRoutePreview` to replace bare `NetworkVectorTileProvider`.

### Avatar Cache-Busting
`ProfileNotifier.uploadAvatar()` [PROF-010] now appends a cache-busting timestamp parameter (`?t=<epochMs>`) to uploaded avatar URLs. Without this, `CachedNetworkImageProvider` retained the old cached image even after a new upload. The timestamp is generated once per upload, stored in `profiles.avatar_url`, and triggers a fresh network request on next load. The error handling was also refactored from `AsyncValue.guard` to try/catch/rethrow for better error visibility in logs.

### EWKB LINESTRING Parsing
`parseLineStringGeography()` [MAPD-001B] in `lib/shared/utils/geography_parser.dart` handles both GeoJSON and EWKB hex wire formats from PostGIS, matching the existing `parseGeography()` Point parser. Previously GeoJSON-only, the EWKB path parses little/big endian, detects SRID flags, validates coordinate bounds and rejects NaN/Inf, enforces a **10,000-point cap** (checked before allocation — S-SOC-009; was 100k), and safely handles odd-length and empty input. Used by `RideRoutePreview._fetchRoute()` to render ride trail segments on the mini-map.

### Kalman Filter
The tracking engine implements a **4-state constant-velocity Kalman filter** (S-TRK-005): state vector `[lat, lng, v_lat, v_lng]` with `v·dt` prediction to cut position lag (Q=3, R=10). **TrackPoint stores raw (pre-filter) GPS** — filtered coordinates are used for live display only, so persisted routes retain original accuracy.

### Input Sanitization & Upload Validation
- **`InputSanitizer`** (S-APP-006): NFKC normalization (via `unorm_dart`) + control-character strip + length clamp, applied at all 5 trust boundaries (profile, planned routes, privacy zones, friends/groups, tracking engine).
- **`UploadValidator`** (S-APP-007): magic-byte checks for JPEG/PNG/WebP/HEIC before processing; invalid images are **rejected** (the old "upload as-is" fallback was removed).

### Beast Mode Coupling
The tracking engine directly calls `themeProvider.notifier.setBeastMode()` through its `Ref`. Physical intensity drives UI theme — intentional for immediate visual feedback but creates a cross-feature dependency.

### Trail Painter Projection
`TailPainter` accepts `latLngToPixel`/`pixelToLatLng` callbacks. `_TrailLayer` wires them to `MapCamera.project`/`unproject` from `flutter_map`.

### Placeholder Data
- ProfileScreen: prisma gallery section awaits future implementation; "Rutas creadas" (planned routes) section is fully implemented with create/edit/delete + map editor
- SettingsScreen: route default-visibility toggle is fully functional (cycles `only_me`/`friends`/`public` and persists `default_visibility`); **time obfuscation is fully functional** — cycles 15/30/60 min, persists `time_obfuscation_minutes`, and is applied at display time via `TimeObfuscation` (FNV-1a-seeded, ±N min) in `ride_detail_sheet.dart` (non-owner view) and `feed_screen.dart` (S-APP-002, S-CQ-013); privacy zones are fully implemented with a dedicated screen and provider; evaluation is **on device** (`PrivacyZoneEvaluator`) so the server never learns a zone's location or radius, with the radius clamped ≤ 5000 m (S-APP-005, D4); legal section has both EULA and privacy policy in-app
- **Nation colors** (`lib/core/theme/app_colors.dart`): `nationCondor`, `nationPuma`, `nationSerpiente`, `nationVicuna` defined but never referenced — reserved for V1.5 team/nation feature
- **Pit stops:** Displayed on map with tappable detail sheets; no GPS proximity **check-in** logic exists yet (no `PitStop` check-in is triggered by position), but `MapScreen` renders a **30 m** `CircleLayer` (the inner circle of the concentric range rings, commented in code as "pit-stop proximity range", `map_screen.dart:676-689`). Note the inconsistency: the rendered circle is hardcoded at `radius: 30` while `pitStopCheckInRadiusMeters = 50.0` (used as default fallback for `radius_m` in `PitStop.fromJson`) — both values are kept as-is in code, only the visual is drawn.

### Text Scale Clamping
`HakuyApp` wraps the child in `MediaQuery` with `textScaler` (`0.85`–`1.15`) to prevent layout breakage on extreme accessibility font sizes.

### Android Production Configuration
- **Release signing:** `android/app/build.gradle.kts` reads the §3.3 keystore env contract (`ANDROID_KEYSTORE_PATH/PASSWORD/ALIAS/KEY_ALIAS_PASSWORD`), or a `KEYSTORE_PROPERTIES` file — both materialized from the vault by `tools/release-secrets.sh` into a RAM disk. Release packaging fails fast (never falls back to the debug key) when unset.
- **Network security:** `android/app/src/main/res/xml/network_security_config.xml` blocks cleartext traffic globally, allowing it only for `localhost`, `127.0.0.1`, and `10.0.2.2` (emulator). Referenced in `AndroidManifest.xml` via `android:networkSecurityConfig`.
- **CI:** No Android CI workflow — APK/AAB builds are performed locally via `flutter build apk --release` / `flutter build appbundle --release` with `--dart-define` for Supabase credentials.

### iOS App Store Compliance
- **Minimum iOS version:** **14.0** — `IPHONEOS_DEPLOYMENT_TARGET` in `ios/Runner.xcodeproj/project.pbxproj` (all 3 build configs: Debug/Release/Profile). Raised from 13.0 on 2026-08-10 because `file_picker` 12.x requires iOS ≥ 14.0 (Flutter SPM Target Integrity check fails otherwise). The `ios/Podfile` platform line is commented out (inherits the target value).
- **Privacy manifest:** `ios/Runner/PrivacyInfo.xcprivacy` declares 5 API categories (UserDefaults, FileTimestamp, SystemBootTime, DiskSpace, Location) with reasons and 7 collected data types (PreciseLocation, CoarseLocation, UserID, EmailAddress, Name, Photos, Fitness). `NSPrivacyTracking` set to `false`.
- **CI (App Store):** `.github/workflows/build-ios.yml` manually dispatches App Store IPA builds. Uses Apple Distribution certificate (P12) + provisioning profile from GitHub Secrets. Exports `app-store` IPA via xcodebuild. Team: G4Z4T2RXP8.
- **CI (Ad Hoc):** `.github/workflows/build-ios-adhoc.yml` manually dispatches ad-hoc IPA builds. Same pattern as App Store but with ad-hoc provisioning profile and exports `ad-hoc` IPA.
