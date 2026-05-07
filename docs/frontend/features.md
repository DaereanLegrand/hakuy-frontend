# Juega! — Feature Layers

## Authentication (`features/auth/`)

### AuthNotifier (`auth_provider.dart` [AUTH-*])
- **Methods:** `signInWithEmail`, `signUpWithEmail`, `signInWithGoogle`, `signInWithApple`, `signOut`
- Listens to `SupabaseConfig.client.auth.onAuthStateChange`

### Screens
- **SplashScreen** — 2200ms branded animation (`_DiamondPainter`), then navigation logic (no user → `/login`, user + onboarding_complete → `/map`, else → `/onboarding`)
- **LoginScreen** — Email + Password form with validators, social buttons (Google/Apple)
- **OnboardingScreen** — 4-step PageView: activity type, theme preference, privacy default, time obfuscation. On finish → `updateProfile({onboarding_complete: true})` → `/map`

## Profile (`features/profile/`)

### ProfileNotifier (`profile_provider.dart` [PROF-*])
- `fetchProfile()` — `SELECT * FROM profiles WHERE id = user.id`
- `updateProfile(updates)` — `UPDATE profiles ...` then merges locally
- `fetchRideStats()` — aggregates `rides` for the current user
- `uploadAvatar(fileName, bytes)` — upload to `avatars` bucket, update `profiles.avatar_url`
- `deleteRide(rideId)` — deletes ride, its feed entry, refreshes list
- `updateRideMetadata(rideId, name, desc)` — updates ride name/description

### Screens
- **ProfileScreen** — SliverAppBar with expanding header, Hero-tagged avatar (tap to pick via `file_picker`), editable display name, stats row (km/mes, shards, carreras), prisma gallery (placeholder), recent activity (placeholder)

### Widgets
- **RideDetailSheet** (`lib/features/profile/widgets/ride_detail_sheet.dart`) — bottom sheet showing ride details (route info, photos, stats)
- **RideListTile** (`lib/features/profile/widgets/ride_list_tile.dart`) — list tile for a ride in the user's ride history

## Tracking (`features/tracking/`)

See `docs/architecture/flows.md` for detailed flow diagrams.

### Data Models
- **TrackPoint** (`models/track_point.dart` [TRACK-001]) — Immutable GPS point with latitude, longitude, altitude, speedKmh, slopePct, intensity, timestamp. Has `toJson()`/`fromJson()` for Supabase serialization.

### Tracking Engine (`engine/tracking_engine.dart` [TRACK-*])
- **TrackingState** — `status` (idle/active/paused), `points`, `currentSpeedKmh`, `currentSlopePct`, `currentIntensity`, `distanceMeters`, `currentAltitude`, `elapsed`, `beastModeActive`, `saving`, `lastRide`
- **TrackingNotifier** methods:
  - `startTracking()` [TRACK-008] — Permissions → GPS stream (bestForNavigation, 5m filter) → barometer stream → 1s elapsed timer
  - `_onPosition(pos)` [TRACK-009] — Kalman filter (lat/lng), 5-second speed smoothing, slope from barometer, intensity score, Beast Mode detection, Haversine distance accumulation
  - `pauseTracking()` / `resumeTracking()` [TRACK-010] — Status toggling with accumulated elapsed tracking
  - `stopTracking()` [TRACK-011] — Cancel streams, compute RideSummary, clear prefs
  - `makeRidePublic(...)` [TRACK-013] — Insert ride + trail_segments + social feed entry + photos
  - `saveRidePrivate(...)` [TRACK-014] — Same as publish but `is_public = false`
  - `discardRide()` [TRACK-015] — Clear lastRide without saving
  - `_uploadRidePhotos(...)` [TRACK-016] — HEIC conversion via `image` package, resize to 1920px max dimension, upload to ride_photos bucket

### Screens
- **TrackingScreen** (`screens/tracking_screen.dart` [TRACK-023]) — Full-screen HUD: altitude + elapsed top bar, speedometer with `flutter_animate` shimmer, cockpit card (distance, slope, intensity meter), error banner with retry, stop button ("FINALIZAR RUTA"). Auto-start guard prevents restart on back-nav.
- **RideSummaryScreen** (`screens/ride_summary_screen.dart` [TRACK-027]) — Post-ride summary with name/description fields, photo picker, stats grid, error banner, three actions (Publicar, Guardar para mí, Descartar)

### Providers
- `trackingProvider` — `StateNotifierProvider<TrackingNotifier, TrackingState>`
- `pendingRecoveryRideIdProvider` — `StateProvider<String?>`

## Map (`features/map/`)

### Map Data Provider (`map_data_provider.dart` [MAPD-*])
- **Models:** `PitStop`, `PrismaItem`, `PrismaCooldown`, `PublicTrailSegment`, `MapDataState`
- **MapDataNotifier:** `fetchAll()`, `collectPrisma(prismaId, shardValue, respawnHours)`
  - Optimistic UI → upsert `user_prisma_collections` → increment `profiles.prisma_shards` → insert `social_feed` (non-critical) → revert on failure

### Map Screen (`map_screen.dart` [MAPS-*])
- **Engine:** `FlutterMap` with CartoDB basemaps, follow mode with GPS tracking
- **Layers (z-order):** TileLayer → CircleLayer (50m prisma radius) → CircleLayer (30m pit-stop radius) → PolylineLayer (public trails) → _TrailLayer (user's live trail via ThanosaTrailPainter) → MarkerLayer (pit stops, prismas, user dot)
- **Prisma Collection Flow:** `_checkProximity` [MAPS-007] iterates prismas within 50m → `_triggerPrismaCollect` [MAPS-008] → 1.2s coin-flip animation → persist to DB → marker ghosts until cooldown expires
- **Key widgets:** `_ShardCounter` [MAPS-014], `_MapControlPill`, `_FloatingMapButton`, `_StartStopButton`, `_UserDot` [MAPS-018], `_PitStopMarker` [MAPS-019], `_PrismaMarker` [MAPS-020], `_TrailLayer` [MAPS-021]

### Trail Painter (`painters/trail_painter.dart`)
`ThanosaTrailPainter` extends `CustomPainter`:
- Dynamic buffer (speed × 15.0, clamped 100–800m)
- Age ratio computed per point → pixel size lerp(14px→2px), quadratic opacity dropoff, color lerp by intensity, jitter scatter, offscreen culling, Beast glow via `MaskFilter.blur`
- Draws rounded squares with 15% corner radius

## Social Feed (`features/social/`)

### SocialFeedNotifier (`social_feed_provider.dart` [FEED-*])
- `fetchFeed()` — queries `social_feed` joined with `profiles`, ordered by `created_at DESC`, paginated (20 per page)
- `insertPrismaFeedEvent({required prismaId, required shardValue, required rarity, required isPublic})` — writes `prisma_earned` type
- `insertRideFeedEvent({required rideId, required distanceM, required durationS, required isPublic})` — writes `ride_complete` type

### FeedScreen
- `ConsumerWidget` with `CustomScrollView`, pull-to-refresh via `RefreshIndicator`
- Card types from `FeedItem.type`: `ride_complete` (route info), `prisma_earned` (rarity + shards), `minigame_won` (placeholder)
- Data queried from `social_feed` table joined with `profiles`, ordered by `created_at DESC`, paginated (20 per page) with compound cursor

## Leaderboard (`features/leaderboard/`)

### LeaderboardNotifier (`leaderboard_provider.dart` [LEAD-*])
- `fetchMonthlyLeaderboard()` — queries `monthly_leaderboard` joined with `profiles`, filtered by current `YYYY-MM`, ordered by `rank ASC`

### LeaderboardScreen
- Header ("Rankings" + month/year), Podium (top 3 horizontal bars), ListView (remaining entries as `_LeaderboardRow`)

## Settings (`features/settings/`)

### SettingsScreen
- **Visual Section:** Theme toggle (cycles auto/light/dark)
- **Depuración Section:** Link to `DebugLogScreen` — reads `juega_debug.log`, supports copy-to-clipboard and clearing
- **Privacy Section:** Route public default (placeholder), time obfuscation (placeholder), privacy zones (`PrivacyZonesScreen`)
- **Account Section:** Team assignment (placeholder), Sign Out → `/login`
- **Version Footer:** `Juega! v1.0.0 — Arequipa, Perú`

### Privacy Zones Screen (`privacy_zones_screen.dart` [PRIV-*])
- Shows a list of user-defined privacy zones (geofenced areas where trail data is redacted from public view)
- Each zone displayed as a card with name, radius, and coordinates
- Swipe-to-refresh and pull-to-refresh support
- Empty state with explanation when no zones exist
- **Add Zone:** FAB button → requests GPS permission → gets current location → dialog for name/radius → inserts via `privacyZoneProvider`
- **Delete Zone:** Delete icon per card → confirmation dialog → removes via `privacyZoneProvider`

### Privacy Zone Provider (`providers/privacy_zone_provider.dart` [PRIV-*])
- **PrivacyZone** model [PRIV-001] — id, name, location (LatLng), radiusM, isActive
- **PrivacyZoneState** [PRIV-002] — zones list, loading, error
- **PrivacyZoneNotifier** [PRIV-003]:
  - `fetchZones()` [PRIV-004] — loads user's zones from `privacy_zones` table (filtered by `user_id`)
  - `addZone()` [PRIV-005] — inserts a new zone with WKT point format
  - `deleteZone()` [PRIV-006] — deletes a zone by id (with user_id guard)

## Minigames (`features/minigames/`)

### MinigameLobbyScreen
- Dynamic content based on `gameType` path param: `penalty` (⚽), `cycling_slide` (🚴), default (🏀)
- Lobby UI: emoji hero, title, description, optional betting chips (0/10/50 shards), "Jugar ahora" button (placeholder)
