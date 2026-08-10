# Juega! — Shared Layer & State Management

> **Last Updated:** 2026-08-10 (full codebase audit)

## Shared Layer

### Geography Parsing (`lib/shared/utils/geography_parser.dart` [MAPD-001])
`parseGeography(dynamic raw)` [MAPD-001] is the shared utility for decoding PostGIS geography columns. Defined in `lib/shared/utils/geography_parser.dart` and used across all features. It handles two wire formats returned by Supabase:
- **GeoJSON** — `{"type":"Point","coordinates":[lng,lat]}` (preferred)
- **EWKB hex** — Little-endian or big-endian hex strings (`0101000020E6100000...`)

Used by `PrismaItem.fromJson()`, `PitStop.fromJson()`, `PublicTrailSegment.fromJson()`, and `PrivacyZoneNotifier._fetchZones()` to convert DB geography columns into `LatLng` objects. **Returns `LatLng?` — every failure path returns `null` with a warn log, never `LatLng(0, 0)`** (S-CQ-007; `LatLng(0,0)` is a real location — the Atlantic off Ghana). Models' location fields are nullable and all consumers null-guard. Note: `PrivacyZone.fromJson()` does NOT use `parseGeography` — it reads plain `double` fields (`latitude`, `longitude`) rather than a geography column. A companion `parseLineStringGeography()` [MAPD-001B] handles LINESTRING values (GeoJSON and EWKB, **10,000-point cap** + coordinate-bounds validation — S-SOC-009) and is used by `RideRoutePreview._fetchRoute()`. Note: the 5-sample altitude moving average is NOT here — it lives in `tracking_engine.dart:617` (`AppConstants.altitudeSmoothingWindow` = 5, `app_constants.dart:85`); `elevation_accumulator.dart` only does hysteresis + climb-rate gating.

### Web Mercator Projection (`lib/shared/utils/projection.dart`)
Spherical Web Mercator (EPSG:3857) conversions for meter-based geometry math (equatorial radius `6378137.0`):
- `ProjectedPoint` — immutable `(x, y)` pair in projected meters
- `latLngToMeters(LatLng)` → `ProjectedPoint` — forward projection (`x = lng·R`, `y = R·ln(tan(π/4 + lat/2))`)
- `metersToLatLng(x, y)` → `LatLng` — inverse projection
- Used by `PrismaGenerator` (`prisma_generator.dart:38,55`) for deterministic prisma placement and by trail rendering math.

### Image Processor (`lib/shared/utils/image_processor.dart`)
`ImageProcessor` — static helper that processes image bytes to JPEG:
- Constants: `maxDimension` = 1920, `jpegQuality` = 80 (image_processor.dart:11)
- `processToJpeg({bytes, ext})` — isolate-first strategy: pure Dart `img` decode in a worker isolate; on failure falls back to Flutter's main-thread codec (HEIC on iOS/macOS); resize/encode always run in the isolate
- **Note:** the `ext` parameter (image_processor.dart:23) is currently **unused** (legacy) — kept for API stability

### Supabase Configuration (`lib/shared/services/supabase_config.dart` [SUPA-*])
`SupabaseConfig` [SUPA-000] is the central initialization and accessor for the Supabase client.
- **Environment:** `LOCAL` dart-define flag [SUPA-001], `SUPABASE_URL` (defaults to `http://127.0.0.1:54321`), `SUPABASE_ANON_KEY` injected via dart-define [SUPA-002]
- **Initialization:** `initialize()` [SUPA-003] — `Supabase.initialize(url, anonKey, authOptions: pkce + autoRefreshToken, realtimeClientOptions: RealtimeLogLevel.info)`. Runtime check for empty `SUPABASE_ANON_KEY`.
- **`effectiveUrl`** [SUPA-004] — returns appropriate URL based on environment (local vs production). **Edge behavior:** raises `StateError` on production misconfig — when `!isLocal` and `SUPABASE_URL` is still the default `http://127.0.0.1:54321` (supabase_config.dart:55-58)
- **Accessors:** `client` [SUPA-005], `currentUser` [SUPA-006], `currentSession` [SUPA-007]
- `normalizeStorageUrl(rawUrl)` [SUPA-008] — rewrites Supabase storage URLs to the current `effectiveUrl`. Accepts URLs from any previous Supabase instance (local IP, old host) and normalizes the origin while preserving the storage path; **returns `''` for `null`/empty input** (supabase_config.dart:75). Used by `ProfileNotifier.fetchProfile()`, and upstream in `SocialFeedNotifier` and `LeaderboardNotifier` before calling the respective `.fromJson()` methods.

### Location Permission Service (`lib/shared/services/location_permission_service.dart`)
Abstract static class wrapping `Geolocator` permission checks and requests with `SharedPreferences`-persisted "was prompted" flags:
- `currentPermission` — returns current `LocationPermission` status
- `wasForegroundPrompted` / `wasBackgroundPrompted` — checks if user has been asked before
- `ensureForegroundPermission()` — requests foreground location (When In Use), persists prompted flag, prevents re-prompting if user already declined
- `ensureBackgroundPermission()` — requests background location (Always), persists prompted flag. **Split flow (S-CQ-012):** assumes foreground already granted, makes a single upgrade request gated by the pure `shouldRequestBackground()` helper — never re-requests foreground in the background path. Android 11+ `ACCESS_BACKGROUND_LOCATION` requires a system-settings redirect.
- `resetForegroundPrompted()` / `resetBackgroundPrompted()` — for testing/dev resets
- Used by `MapScreen._handleStartTracking()`, `PrivacyZonesScreen._addZone()`, `PlannedRouteEditorScreen` (planned_route_editor_screen.dart:101), and all features that need location

### iOS Native Location Service (`lib/shared/services/ios_location_service.dart`)
MethodChannel bridge (`com.qallariy.juega/location`) to the native Swift `LocationService` (in `AppDelegate.swift`):
- `start()` — initiates native `CLLocationManager` with `kCLLocationAccuracyBestForNavigation`, background updates, `fitness` activity type. **Also clears the native position buffer**: `LocationService.start()` calls `positions.removeAll()` + `saveToFileUnsafe()` (AppDelegate.swift:55-56), so crash-recovered points must be drained via `getRecoveryPositions()` first
- `stop()` — stops the native location manager
- `getPositions()` → `List<IosLocationPoint>` — drains buffered positions from the native side (JSON file on disk, flushed **every batch**; wrapped in a 5s timeout — S-TRK-004)
- `getRecoveryPositions()` [TRACK-030] — loads persisted positions **without clearing** (crash-recovery hydration)
- `stopAndGetPositions()` [TRACK-030] — **atomic single-call round-trip**: stops the manager, drains + clears the buffer, persists synchronously (S-TRK-014)
- `clear()` — **no-op stub (dead API)**: the native handler is `case "clear": result(nil)` (SceneDelegate.swift:34-35) — it does nothing — and `IosLocationService.clear()` (ios_location_service.dart:53-55) has zero callers in `lib/`. Buffer clearing happens implicitly via `start()` and `stopAndGetPositions()`
- `isSupported` — `Platform.isIOS` gate (ios_location_service.dart:7)
- Only active when `Platform.isIOS`. The native `LocationService` runs as a singleton in `AppDelegate.swift`.
- **IosLocationPoint** — lat, lng, speed, accuracy, altitude, timestampMs (data class with `fromMap` factory for MethodChannel deserialization)

### Tracking Secure Store (`lib/shared/services/tracking_secure_store.dart` [TRACK-030])
Crash-recovery session state on an injectable secure backend — default `_FlutterSecureStorageAdapter` over `flutter_secure_storage` (Android EncryptedSharedPreferences / iOS Keychain), replacing plaintext SharedPreferences (S-APP-008):
- **`SecureStorage` interface** — abstract `read`/`write`/`delete` by key (tracking_secure_store.dart:11-15); `InMemorySecureStorage` is the in-memory test double (17-32); `setStorage(SecureStorage)` is the injection point (38)
- `markInProgress()` / `clearInProgress()` / `hasInProgress()` — the tracking-in-progress flag (42-53)
- `markPaused()` / `markResumed()` / `wasPaused()` — pause-state flag (55-66)
- `saveStartedAt(String iso)` / `readStartedAt()` — session start timestamp (68-74)
- `clearAll()` — deletes all three session keys (76-80)
- `TrackingPointStore` — file-based JSON write-ahead log for the GPS point buffer (`savePoints`/`loadPoints`/`clearPoints`/`hasPoints`; persisted on every emit; rehydrated via `_hydrateFromRecovery()` before the native iOS clear)

### Retry Vector Tile Provider (`lib/shared/services/retry_vector_tile_provider.dart`)
Wraps any `VectorTileProvider` (typically `NetworkVectorTileProvider`) with automatic retry logic: 3 retries at 1s intervals per tile, then a 5min cooldown before the tile is attempted again. Tracks per-tile attempt counts and cooldown expiry in memory. Used by `MapScreen`, `PlannedRouteEditorScreen`, and `RideRoutePreview` to replace raw `NetworkVectorTileProvider`.

### Reverse Geocode Service (`lib/shared/services/reverse_geocode_service.dart`)
Performs offline reverse geocoding by decoding Protomaps vector tiles (`places` layer) from the self-hosted tile server. Used by `RideSummaryScreen` to generate auto-ride titles (e.g. "Ruta larga de tarde en Arequipa").
- `getPlace(lat, lng)` → `Future<String?>` — fetches tiles at zoom levels 12 (locality/borough), 7 (region), 3 (country), returns nearest place name in descending admin level priority, or `null` if none found
- Returns `null` on failure; caller (`RideSummaryScreen`) falls back to `l10n.placeEarth` ("la Tierra")
- Tiles fetched via HTTP from `https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt`
- Circuit-breaks silently on network/tile errors (returns `null`)

### Legal Text Screen (`lib/features/settings/screens/legal_text_screen.dart`)
Reusable `StatefulWidget` for displaying static legal documents. Accepts constructor parameters: `title`, `assetPath`, `errorMessage`. Loads text via `rootBundle.loadString()`, renders in a themed scrollable `Scaffold` with AppBar and loading spinner. Used by `EulaScreen` and `PrivacyPolicyScreen` (thin `StatelessWidget` wrappers).

### Main Shell (`lib/shared/widgets/main_shell.dart`)
- Wraps ShellRoute children
- `MainShell.build` derives the selected tab index from `GoRouterState.matchedLocation` and applies a 150ms reduced-motion-aware fade to the body
- The `friendsGroupsProvider` watch lives in **`_FloatingNavBar.build`** (`ref.watch(friendsGroupsProvider)`, main_shell.dart:73) — NOT `MainShell.build` — and triggers auto-load via the notifier's `build()` method
- `static double navBarInset(BuildContext)` — returns `MediaQuery.padding.bottom + 20` for scrollable content to avoid clipping behind the floating nav bar. Used by `FeedScreen`, `FriendsTab`, `GroupsTab`, `GroupDetailScreen`, `LeaderboardScreen`, and `ProfileScreen`
- `_FloatingNavBar`: PremiumCard with blur, 5 tabs (Map, Feed, Leaderboard, Profile, Settings), animated selection indicator, 150ms fade cross-fade of the body. **Overrides PremiumCard defaults with `blur: 20`, `opacity: 0.1`** (main_shell.dart:94-95)
- **Badges:** The Feed tab icon shows a red badge counting pending received friend requests + group invites when the user is on a different tab

### Premium Card (`lib/shared/widgets/premium_card.dart`)
Reusable glassmorphism container: `ClipRRect` → `BackdropFilter` (Gaussian blur) → `Container` with semi-transparent surface, 1px border at 20% opacity, optional custom gradient/shadow/padding. Defaults: `blur=10`, `opacity=0.05`, `borderRadius=20`.

### Action Button (`lib/shared/widgets/action_button.dart`)
`JuegaActionButton`: Primary (filled) or secondary (outlined), optional icon, loading state with `CircularProgressIndicator`, `flutter_animate` shimmer effect.

### Data Models (`lib/shared/models/`)
Freezed models (JSON via `fromJson` factory or json_serializable where noted). Defaults are `@Default` values unless noted as fromJson fallbacks:

- **Profile** (`profile.dart:9-27`): `id` (required), `displayName`, `avatarUrl`, `activityType` = `'bike'`, `nationId`, `teamId`, `prismaShards` = 0, `themePreference` = `'auto'`, `timeObfuscationMinutes` = 30, `isPublicByDefault` = `'ask_every_time'`, `onboardingComplete` = false, `createdAt` (nullable)
- **RideItem** (`ride_item.dart:9-31`): `id` (required), `userId`, `name`, `description`, `distanceM` = 0.0, `durationS` = 0, `avgSpeedKmh` = 0.0, `maxSpeedKmh` = 0.0, `elevationGainM` = 0.0, `isPublic` = false, `isCompetition` = false, `status` = `'casual'`, `beastModeTriggered` = false, `startedAt`/`expiresAt`/`createdAt` (nullable)
- **RideSummary** (`ride_summary.dart:13-23`) [TRACK-003]: `rideId` = `''`, `distanceMeters`, `durationSeconds`, `avgSpeedKmh`, `maxSpeedKmh`, `elevationGainM`, `beastModeTriggered`, `startedAt`, `endedAt` (required), `points` (`List<TrackPoint>`)
- **PitStop** (`pit_stop.dart:14-23`) [MAPD-002]: `id` (required), `location` (`LatLng?` via `parseGeography`), `name` (fromJson fallback `'Pit Stop'` — pit_stop.dart:29), `type` (fromJson fallback `'casual'` — pit_stop.dart:30), `challengeDescription` (nullable), `radiusM` (fallback `AppConstants.pitStopCheckInRadiusMeters` = 50.0 — app_constants.dart:48)
- **PrismaItem** (`prisma_item.dart:13-22`) [MAPD-003]: `id` (required), `location` (`LatLng?` via `parseGeography`), `rarity` (fromJson fallback `'bronce'` — prisma_item.dart:28), `shape` (nullable), `shardValue` = 0, `respawnHours` = 1. **Note:** the 1h default only applies to malformed rows — the generator emits 6/12/24 (prisma_generator.dart:71,75,79)
- **PublicTrailSegment** (`public_trail_segment.dart:13-22`) [MAPD-005]: `id`, `rideId` (required), `point` (`LatLng?` via `parseGeography`), `speedKmh` = 0.0, `slopePct` = 0.0, `intensity` = 0.0
- **PrismaCooldown** (`prisma_cooldown.dart:10-25`) [MAPD-004]: `prismaId`, `collectedAt`, `respawnHours` (all required); computed getters `availableAt` (21), `isExpired` (23), `remaining` (25)
- **LeaderboardEntry** (`leaderboard_entry.dart:9-35`): `userId` (required), `displayName`, `avatarUrl`, `maxSpeedKmh` = 0.0, `totalDistanceM` = 0.0, `totalElevationM` = 0.0, `prismaCount` = 0, `shardTotal` = 0, `rank` = 0, `beastModeUnlocked` = false; `score` getter (weighted ranking formula — leaderboard_entry.dart:27-33); `withRank(int)` helper (35)
- **FriendRequest** (`friend_request.dart:10-24`) [SOC-001]: `type`, `friendshipId`, `userId`, `createdAt` (required); `username`, `avatarUrl` (nullable); `isReceived` getter (`type == 'received'` — friend_request.dart:24)
- **RoutePoint** (`planned_route.dart:38-43`): `latitude`, `longitude` (required), `label` = `'waypoint'` (planned_route.dart:42); `PlannedRoute` also exposes `calculateTotalDistanceKm(List<RoutePoint>)` (22-34)

### Shared Widgets (`lib/shared/widgets/` [OPT-011])
Reusable themed UI primitives shared across features:

- **JuegaAlertDialog** (`juega_alert_dialog.dart`): static `show(BuildContext, {title, message, content, cancelText, confirmText, isDestructive, barrierDismissible, onConfirmAction, constraints, insetPadding})` → `Future<bool?>` (35-67) — confirms with `true`, cancels with `false`/`null`; `onConfirmAction` fires after `Navigator.pop(ctx, true)`
- **JuegaBottomSheet** (`juega_bottom_sheet.dart`): static `show<T>(BuildContext, {child, maxHeight})` → `Future<T?>` (17-35) — themed modal sheet with drag-handle bar and rounded top; default `maxHeight` = **85% of screen height** (44)
- **JuegaErrorBanner** (`juega_error_banner.dart`): inline warning banner with `message`, optional `onRetry` button, `isDismissible` (default false). **Caveat:** when `isDismissible=true` it renders a close `IconButton` whose `onPressed` is an **empty closure (58-65) — a no-op dismiss**; nothing is actually dismissed
- **JuegaErrorView** (`juega_error_view.dart`): full-screen error state with `message`, optional `errorCode` (rendered as `Error: $errorCode`), optional `onRetry` button
- **JuegaLoadingOverlay** (`juega_loading_overlay.dart`): `isLoading` + optional `message`; renders nothing when `isLoading == false`, otherwise a dimmed scrim with a PremiumCard-wrapped `CircularProgressIndicator`

## State Management Architecture

All state is managed via **Riverpod** using `AsyncNotifier` pattern.

### Provider Categories

**Global Singletons:**
- `routerProvider` — `Provider<GoRouter>`
- `authProvider` — `AsyncNotifierProvider<AuthNotifier, AuthState>`
- `themeProvider` — `AsyncNotifierProvider<ThemeNotifier, ThemeState>`
- `activeThemeDataProvider` — `Provider<ThemeData>`
- `trackingProvider` — `AsyncNotifierProvider<TrackingNotifier, TrackingState>`
- `pendingRecoveryRideIdProvider` — `NotifierProvider<RecoveryRideIdNotifier, String?>` (Riverpod 3) holds ride ID for crash recovery (checked by `MapScreen._checkRecovery()`)
- `profileProvider` — `AsyncNotifierProvider<ProfileNotifier, ProfileScreenData>`
- `mapDataProvider` — `AsyncNotifierProvider<MapDataNotifier, MapDataState>`
- `socialFeedProvider` — `AsyncNotifierProvider<SocialFeedNotifier, SocialFeedState>`
- `leaderboardProvider` — `AsyncNotifierProvider<LeaderboardNotifier, LeaderboardState>`
- `privacyZoneProvider` — `AsyncNotifierProvider<PrivacyZoneNotifier, List<PrivacyZone>>`
- `plannedRouteProvider` — `AsyncNotifierProvider<PlannedRouteNotifier, List<PlannedRoute>>`
- `friendsGroupsProvider` — `AsyncNotifierProvider<FriendsGroupsNotifier, FriendsGroupsState>`
- `currentUserProvider` — `Provider<User?>` (selects from `authProvider`)
- `dailySeedProvider` — `FutureProvider<String?>` (deterministic seed for day)

### Dependency Rules
- Notifiers accept `Ref` to read other providers
- Screens are `ConsumerWidget` or `ConsumerStatefulWidget`; they `watch` providers and `read` notifiers
- No provider circular dependencies exist
