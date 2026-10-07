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
| `make supabase-start` | Starts local Supabase Docker stack |
| `make supabase-stop` | Stops local stack |
| `make supabase-status` | Show Supabase Docker container status |
| `make supabase-reset` | Resets DB and re-applies migrations + seeds |
| `make dev` | Runs Flutter against the standard (production) backend; `TESTING=true` uses the local testing stack (Kong `53386`), `URL=<url>` overrides |
| `make dev TARGET=waydroid` | Resolves Waydroid IP and runs on Waydroid Android emulator |
| `make dev TARGET=android` | Runs on first emulator device |
| `make dev TARGET=<device-id>` | Runs on a specific Android device |
| `make dev TARGET=ios` | Runs on connected iOS physical device via `idevice_id` |
| `make dev TARGET=simulator` | Runs on booted iOS simulator via `xcrun simctl` |
| `make build` | Build unsigned APK against the standard backend (`TESTING=true` for local, `URL=` override, `PROD=true` for signed AAB) |
| `make build TARGET=ios-adhoc` | Build ad-hoc IPA locally via fastlane (no upload) |
| `make build TARGET=ios-adhoc-tf` | Build ad-hoc IPA and upload to TestFlight via fastlane |
| `make build TARGET=ios-release` | Build app-store IPA locally via fastlane (no upload) |
| `make build TARGET=ios-release-asc` | Build app-store IPA and upload to App Store Connect via fastlane |
| `make install` | `adb install -r` release APK |
| `make install TARGET=ios-adhoc/TARGET=ios-release` | Install IPA via `ideviceinstaller` |
| `make clear-storage` | Clear app data via ADB (accepts `TARGET=waydroid` or `TARGET=android`) |
| `make clean` | Runs `flutter clean` (removes `build/` and `.dart_tool/` directories) |
| `make test-unit` | Unit tests: `flutter test test/` |
| `make test-backend` | Backend optimization tests: runs `test/opt-*.sh` scripts |
| `make test-integration` | Integration tests: `flutter test integration_test/` |
| `make test-all` | Runs all three test suites |

**Dart Defines:**
By default build/dev target the **standard (production) backend** and produce an **unsigned** (debug-signed) APK — no keystore, no `pass`. Credentials come from `.env` (the single local env file):
- `LOCAL=false`, `PROD=false`
- `SUPABASE_URL=https://hakuy-api.qallariy.lat`
- `SUPABASE_ANON_KEY=<SUPABASE_ANON_KEY from .env>`

With `TESTING=true`, build/dev target the **local testing stack** and read `.env` (never `pass`):
- `LOCAL=true`, `PROD=false`
- `SUPABASE_URL=http://<TESTING_HOST>:53386` (`TESTING_HOST` defaults to `127.0.0.1`)
- `SUPABASE_ANON_KEY=<SUPABASE_PUBLISHABLE_KEY from .env>`

`URL=<url>` overrides the target for ad-hoc command-line testing (`KEY=<publishable>` optionally overrides the key). `PROD=true` builds the signed release AAB (keystore + `pass`) on the standard backend.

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
`ThanosaTrailPainter` accepts `latLngToPixel`/`pixelToLatLng` callbacks. `_TrailLayer` wires them to `MapCamera.project`/`unproject` from `flutter_map`.

### Placeholder Data
- ProfileScreen: prisma gallery section awaits future implementation; "Rutas creadas" (planned routes) section is fully implemented with create/edit/delete + map editor
- SettingsScreen: routes public default toggle is fully functional (cycles `always_private`/`ask_every_time`/`public` and persists to DB); **time obfuscation is fully functional** — cycles 15/30/60 min, persists `time_obfuscation_minutes`, and is applied at display time via `TimeObfuscation` (FNV-1a-seeded, ±N min) in `ride_detail_sheet.dart` (non-owner view) and `feed_screen.dart` (S-APP-002, S-CQ-013); privacy zones are fully implemented with a dedicated screen, provider, and database-backed fog-of-war filtering (radius clamped ≤ 5000 m — S-APP-005); legal section has both EULA and privacy policy in-app
- **Nation colors** (`lib/core/theme/app_colors.dart`): `nationCondor`, `nationPuma`, `nationSerpiente`, `nationVicuna` defined but never referenced — reserved for V1.5 team/nation feature
- **Pit stops:** Displayed on map with tappable detail sheets; no GPS proximity **check-in** logic exists yet (no `PitStop` check-in is triggered by position), but `MapScreen` renders a **30 m** `CircleLayer` (the inner circle of the concentric range rings, commented in code as "pit-stop proximity range", `map_screen.dart:676-689`). Note the inconsistency: the rendered circle is hardcoded at `radius: 30` while `pitStopCheckInRadiusMeters = 50.0` (used as default fallback for `radius_m` in `PitStop.fromJson`) — both values are kept as-is in code, only the visual is drawn.

### Text Scale Clamping
`HakuyApp` wraps the child in `MediaQuery` with `textScaler` (`0.85`–`1.15`) to prevent layout breakage on extreme accessibility font sizes.

### Android Production Configuration
- **Release signing:** `android/app/build.gradle.kts` reads keystore path/alias from `android/key.properties` (gitignored) and password from `pass show hakuy/android/keystore-password`. Falls back to debug signing if either is unavailable.
- **Network security:** `android/app/src/main/res/xml/network_security_config.xml` blocks cleartext traffic globally, allowing it only for `localhost`, `127.0.0.1`, and `10.0.2.2` (emulator). Referenced in `AndroidManifest.xml` via `android:networkSecurityConfig`.
- **CI:** No Android CI workflow — APK/AAB builds are performed locally via `flutter build apk --release` / `flutter build appbundle --release` with `--dart-define` for Supabase credentials.

### iOS App Store Compliance
- **Minimum iOS version:** **14.0** — `IPHONEOS_DEPLOYMENT_TARGET` in `ios/Runner.xcodeproj/project.pbxproj` (all 3 build configs: Debug/Release/Profile). Raised from 13.0 on 2026-08-10 because `file_picker` 12.x requires iOS ≥ 14.0 (Flutter SPM Target Integrity check fails otherwise). The `ios/Podfile` platform line is commented out (inherits the target value).
- **Privacy manifest:** `ios/Runner/PrivacyInfo.xcprivacy` declares 5 API categories (UserDefaults, FileTimestamp, SystemBootTime, DiskSpace, Location) with reasons and 7 collected data types (PreciseLocation, CoarseLocation, UserID, EmailAddress, Name, Photos, Fitness). `NSPrivacyTracking` set to `false`.
- **CI (App Store):** `.github/workflows/build-ios.yml` manually dispatches App Store IPA builds. Uses Apple Distribution certificate (P12) + provisioning profile from GitHub Secrets. Exports `app-store` IPA via xcodebuild. Team: G4Z4T2RXP8.
- **CI (Ad Hoc):** `.github/workflows/build-ios-adhoc.yml` manually dispatches ad-hoc IPA builds. Same pattern as App Store but with ad-hoc provisioning profile and exports `ad-hoc` IPA.
