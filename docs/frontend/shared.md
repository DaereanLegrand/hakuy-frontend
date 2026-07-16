# Juega! — Shared Layer & State Management

> **Last Updated:** 2026-06-11 (full codebase audit)

## Shared Layer

### Geography Parsing (`lib/shared/utils/geography_parser.dart` [MAPD-001])
`parseGeography(dynamic raw)` [MAPD-001] is the shared utility for decoding PostGIS geography columns. Defined in `lib/shared/utils/geography_parser.dart` and used across all features. It handles two wire formats returned by Supabase:
- **GeoJSON** — `{"type":"Point","coordinates":[lng,lat]}` (preferred)
- **EWKB hex** — Little-endian or big-endian hex strings (`0101000020E6100000...`)

Used by `PrismaItem.fromJson()`, `PitStop.fromJson()`, `PublicTrailSegment.fromJson()`, and `PrivacyZoneNotifier._fetchZones()` to convert DB geography columns into `LatLng` objects. Returns `LatLng(0, 0)` on parse failure. Note: `PrivacyZone.fromJson()` does NOT use `parseGeography` — it reads plain `double` fields (`latitude`, `longitude`) rather than a geography column. A companion `parseLineStringGeography()` [MAPD-001B] handles LINESTRING values (GeoJSON and EWKB) and is used by `RideRoutePreview._fetchRoute()`.

### Supabase Configuration (`lib/shared/services/supabase_config.dart` [SUPA-*])
`SupabaseConfig` [SUPA-000] is the central initialization and accessor for the Supabase client.
- **Environment:** `LOCAL` dart-define flag [SUPA-001], `SUPABASE_URL` (defaults to `http://127.0.0.1:54321`), `SUPABASE_ANON_KEY` injected via dart-define [SUPA-002]
- **Initialization:** `initialize()` [SUPA-003] — `Supabase.initialize(url, anonKey, authOptions: pkce + autoRefreshToken, realtimeClientOptions: RealtimeLogLevel.info)`. Runtime check for empty `SUPABASE_ANON_KEY`.
- **`effectiveUrl`** [SUPA-004] — returns appropriate URL based on environment (local vs production)
- **Accessors:** `client` [SUPA-005], `currentUser` [SUPA-006], `currentSession` [SUPA-007]
- `normalizeStorageUrl(rawUrl)` [SUPA-008] — rewrites Supabase storage URLs to the current `effectiveUrl`. Accepts URLs from any previous Supabase instance (local IP, old host) and normalizes the origin while preserving the storage path. Used by `ProfileNotifier.fetchProfile()`, and upstream in `SocialFeedNotifier` and `LeaderboardNotifier` before calling the respective `.fromJson()` methods.

### Location Permission Service (`lib/shared/services/location_permission_service.dart`)
Abstract static class wrapping `Geolocator` permission checks and requests with `SharedPreferences`-persisted "was prompted" flags:
- `currentPermission` — returns current `LocationPermission` status
- `wasForegroundPrompted` / `wasBackgroundPrompted` — checks if user has been asked before
- `ensureForegroundPermission()` — requests foreground location (When In Use), persists prompted flag, prevents re-prompting if user already declined
- `ensureBackgroundPermission()` — requests background location (Always), persists prompted flag
- `resetForegroundPrompted()` / `resetBackgroundPrompted()` — for testing/dev resets
- Used by `MapScreen._handleStartTracking()`, `PrivacyZonesScreen._addZone()`, and all features that need location

### iOS Native Location Service (`lib/shared/services/ios_location_service.dart`)
MethodChannel bridge (`com.qallariy.juega/location`) to the native Swift `LocationService` (in `AppDelegate.swift`):
- `start()` — initiates native `CLLocationManager` with `kCLLocationAccuracyBestForNavigation`, background updates, `fitness` activity type
- `stop()` — stops the native location manager
- `getPositions()` → `List<IosLocationPoint>` — drains buffered positions from the native side (JSON file on disk, flushed every 10 points)
- `clear()` — clears the native position buffer
- Only active when `Platform.isIOS`. The native `LocationService` runs as a singleton in `AppDelegate.swift`.
- **IosLocationPoint** — lat, lng, speed, accuracy, altitude, timestampMs (data class with `fromMap` factory for MethodChannel deserialization)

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
- On build, watches `friendsGroupsProvider` via `ref.watch()` which triggers auto-load via the notifier's `build()` method
- Determines selected index from `GoRouterState.matchedLocation`
- `static double navBarInset(BuildContext)` — returns `MediaQuery.padding.bottom + 20` for scrollable content to avoid clipping behind the floating nav bar. Used by `FeedScreen`, `FriendsTab`, `GroupsTab`, `GroupDetailScreen`, `LeaderboardScreen`, and `ProfileScreen`
- `_FloatingNavBar`: PremiumCard with blur, 5 tabs (Map, Feed, Leaderboard, Profile, Settings), animated selection indicator, `flutter_animate` page transitions
- **Badges:** The Feed tab icon shows a red badge counting pending received friend requests + group invites when the user is on a different tab

### Premium Card (`lib/shared/widgets/premium_card.dart`)
Reusable glassmorphism container: `ClipRRect` → `BackdropFilter` (Gaussian blur) → `Container` with semi-transparent surface, 1px border at 20% opacity, optional custom gradient/shadow/padding. Defaults: `blur=10`, `opacity=0.05`, `borderRadius=20`.

### Action Button (`lib/shared/widgets/action_button.dart`)
`JuegaActionButton`: Primary (filled) or secondary (outlined), optional icon, loading state with `CircularProgressIndicator`, `flutter_animate` shimmer effect.

## State Management Architecture

All state is managed via **Riverpod** using `AsyncNotifier` pattern.

### Provider Categories

**Global Singletons:**
- `routerProvider` — `Provider<GoRouter>`
- `authProvider` — `AsyncNotifierProvider<AuthNotifier, AuthState>`
- `themeProvider` — `AsyncNotifierProvider<ThemeNotifier, ThemeState>`
- `activeThemeDataProvider` — `Provider<ThemeData>`
- `trackingProvider` — `AsyncNotifierProvider<TrackingNotifier, TrackingState>`
- `pendingRecoveryRideIdProvider` — `StateProvider<String?>` holds ride ID for crash recovery (checked by `MapScreen._checkRecovery()`)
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
