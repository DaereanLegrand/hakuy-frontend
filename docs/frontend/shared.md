# Juega! — Shared Layer & State Management

## Shared Layer

### Geography Parsing (`lib/features/map/providers/map_data_provider.dart` [MAPD-001])
`parseGeography(dynamic raw)` [MAPD-001] is the shared utility for decoding PostGIS geography columns. Defined in the map feature layer but used across multiple features. It handles two wire formats returned by Supabase:
- **GeoJSON** — `{"type":"Point","coordinates":[lng,lat]}` (preferred)
- **EWKB hex** — Little-endian or big-endian hex strings (`0101000020E6100000...`)

Used by `PrismaItem.fromJson()`, `PitStop.fromJson()`, `PublicTrailSegment.fromJson()`, and `PrivacyZone.fromJson()` to convert DB geography columns into `LatLng` objects. Returns `LatLng(0, 0)` on parse failure.

### Supabase Configuration (`lib/shared/services/supabase_config.dart` [SUPA-*])
`SupabaseConfig` [SUPA-000] is the central initialization and accessor for the Supabase client.
- **Environment:** `LOCAL` dart-define flag [SUPA-001], `SUPABASE_URL` (defaults to `http://127.0.0.1:54321`), `SUPABASE_ANON_KEY` injected via dart-define [SUPA-002]
- **Initialization:** `initialize()` [SUPA-003] — `Supabase.initialize(url, anonKey, authOptions: pkce + autoRefreshToken, realtimeClientOptions: debug logging)`. Runtime check for empty `SUPABASE_ANON_KEY`.
- **`effectiveUrl`** [SUPA-004] — returns appropriate URL based on environment (local vs production)
- **Accessors:** `client` [SUPA-005], `currentUser` [SUPA-006], `currentSession` [SUPA-007]
- `normalizeStorageUrl(rawUrl)` [SUPA-008] — rewrites Supabase storage URLs to the current `effectiveUrl`. Accepts URLs from any previous Supabase instance (local IP, old host) and normalizes the origin while preserving the storage path. Used by `ProfileNotifier.fetchProfile()`, `FeedItem.fromJson()`, and `LeaderboardEntry.fromJson()`.

### Main Shell (`lib/shared/widgets/main_shell.dart`)
- Wraps ShellRoute children
- Determines selected index from `GoRouterState.matchedLocation`
- `_FloatingNavBar`: PremiumCard with blur, 5 tabs (Map, Feed, Leaderboard, Profile, Settings), animated selection indicator, `flutter_animate` page transitions

### Premium Card (`lib/shared/widgets/premium_card.dart`)
Reusable glassmorphism container: `ClipRRect` → `BackdropFilter` (Gaussian blur) → `Container` with semi-transparent surface, 1px border at 20% opacity, optional custom gradient/shadow/padding. Defaults: `blur=10`, `opacity=0.05`, `borderRadius=20`.

### Action Button (`lib/shared/widgets/action_button.dart`)
`JuegaActionButton`: Primary (filled) or secondary (outlined), optional icon, loading state with `CircularProgressIndicator`, `flutter_animate` shimmer effect.

## State Management Architecture

All state is managed via **Riverpod** using `StateNotifier` pattern.

### Provider Categories

**Global Singletons:**
- `routerProvider` — `Provider<GoRouter>`
- `authProvider` — `StateNotifierProvider<AuthNotifier, AuthState>`
- `themeProvider` — `StateNotifierProvider<ThemeNotifier, ThemeState>`
- `activeThemeDataProvider` — `Provider<ThemeData>`
- `trackingProvider` — `StateNotifierProvider<TrackingNotifier, TrackingState>`
- `pendingRecoveryRideIdProvider` — `StateProvider<String?>` holds ride ID for crash recovery (checked by `MapScreen._checkRecovery()`)
- `profileProvider` — `StateNotifierProvider<ProfileNotifier, ProfileState>`
- `mapDataProvider` — `StateNotifierProvider<MapDataNotifier, MapDataState>`
- `socialFeedProvider` — `StateNotifierProvider<SocialFeedNotifier, SocialFeedState>`
- `leaderboardProvider` — `StateNotifierProvider<LeaderboardNotifier, LeaderboardState>`
- `privacyZoneProvider` — `StateNotifierProvider<PrivacyZoneNotifier, PrivacyZoneState>`
- `currentUserProvider` — `Provider<User?>` (selects from `authProvider`)

### Dependency Rules
- Notifiers accept `Ref` to read other providers
- Screens are `ConsumerWidget` or `ConsumerStatefulWidget`; they `watch` providers and `read` notifiers
- No provider circular dependencies exist
