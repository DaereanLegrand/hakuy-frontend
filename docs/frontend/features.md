# Hakuy — Feature Layers

> **Last Updated:** 2026-08-09 (full codebase audit — 2026-07/08 security fixes applied)

## Authentication (`features/auth/`)

**Config:** OTP cooldown durations and rate-limit thresholds are in `lib/core/config/app_config.dart` (`AppConfig`).

### AuthNotifier (`auth_provider.dart` [AUTH-*])
- **AuthState** [AUTH-001] — `user` and `isAuthenticated` getter. `loading` and `error` states come from the `AsyncValue` wrapper provided by `AsyncNotifier`.
- **AuthNotifier** [AUTH-002] — no constructor; `build()` loads `SupabaseConfig.currentUser` (try/catch → null) and installs the `onAuthStateChange` listener (once, guarded by `_listenerSetup`, cancelled in `ref.onDispose` — S-CQ-003)
- **Tx-counter statics (S-CQ-001):** `shouldApplyState(capturedTxId, currentTxId)` — pure last-writer-wins check (only the current tx may mutate state after an await); `isAuthTxInFlight(currentTxId, settledTxId)` — pure listener gate, true while an auth op is in flight (gotrue emits `signedIn` synchronously inside `verifyOTP`). Both counters are monotonic and every op settles in a `finally`, so the gate can never stick.
- **State actions (11 total):**
  - `signInWithEmail(email, password)` [AUTH-003] — email/password sign-in
  - `sendOtp(email)` [AUTH-004] — sends 6-digit OTP via `signInWithOtp(shouldCreateUser: true)`; creates auth user if new (triggers `handle_new_user`), does NOT create session
  - `verifyOtp(email, token, password)` [AUTH-004b] — verifies OTP via `verifyOTP(type: OtpType.email)` → creates session → `updateUser(password)` to set password → updates auth state
  - `resendOtp(email)` [AUTH-004c] — re-sends OTP via `signInWithOtp(shouldCreateUser: false)` for the same email
  - `signOut()` [AUTH-007] — clears session
  - `routeAfterAuth()` (static) — queries `profiles.onboarding_complete` and returns the correct route (`/onboarding` or `/map`)
  - `isExpiredOtpError(error)` (static) — checks if an `AuthException` has code `otp_expired`
  - `isRateLimitError(error)` (static) — checks for rate-limit auth exception codes
  - `isInvalidCredentialsError(error)` (static) — checks for `invalid_credentials`
  - `resetPasswordForEmail(email)` [AUTH-010] — sends password reset email via Supabase `auth.resetPasswordForEmail()` (used by `ForgotPasswordScreen`)
  - `updatePassword(newPassword)` [AUTH-011] — updates user password via `auth.updateUser()` after reset link (used by `ResetPasswordScreen`)
- **Providers:** `authProvider` [AUTH-008], `currentUserProvider` [AUTH-009] selects `User?` from auth state

### Screens
- **SplashScreen** — 2200ms branded animation (`_DiamondPainter`), then navigation logic (no user → `/login`, user + onboarding_complete → `/map`, else → `/onboarding`). **Fallback path:** a profile-query failure or the 10s `.timeout()` (splash_screen.dart:92) also navigates to `/onboarding` — distinct from the normal `onboarding_complete=false` path (no error UI, just the fallback route).
- **LoginScreen** — Email + Password form with validators. On signup the form adds a password CONFIRMATION field (`_passConfirmationCtrl` with the `passwordsDoNotMatch` validator — login_screen.dart:135-145). On signup: calls `sendOtp(email)` then pushes `OtpVerificationScreen` via `Navigator.push(MaterialPageRoute(...))` with email+password as constructor parameters (not a GoRouter route). Has a "¿Olvidaste tu contraseña?" link that navigates to `/forgot-password`.
- **OtpVerificationScreen** (`verify_email_screen.dart`) — 6-digit OTP entry; auto-submit is gated by the public static `shouldAutoVerify(prevLength, newLength, loading, blocked)` [S-CQ-005] — only true when the field crosses INTO 6 digits (backspace from 7→6 does not re-verify) and no verify is in flight and the user is not rate-limit blocked. Below the "código enviado a <email>" message it shows the `otpExpiresIn` hint text (verify_email_screen.dart:350-354). Pushed via `Navigator.push` from LoginScreen (not a GoRouter route). Uses `AnimationController` for a 120s resend cooldown — `_startCooldown()` runs in `initState`, so it measures time since the SCREEN mounted, not since the OTP was sent. Calls `verifyOtp(email, token, password)` which verifies the code, sets the password, and creates the session. Cooldown/block messages are dynamic (rendered by build with live countdown, auto-disappear). Error messages via `_error` (red) only for non-cooldown errors — all failed OTP verifications show "El codigo es erróneo." "Reenviar codigo" button: pressed during 120s cooldown → reveals `_hasPressedResend` countdown message (no API call); pressed after cooldown → `resendOtp()` + cooldown reset (button disabled while a resend is in flight). Client-side rate-limit: 5 wrong OTPs → 5min block (Timer-based, persistent via **SHA-256-hashed email** SharedPreferences keys — S-APP-004, live countdown). "Volver al inicio de sesion" signs out. On success → navigates to onboarding or map.
- **ForgotPasswordScreen** (`forgot_password_screen.dart`) — Email form to request a password reset link. Calls `AuthNotifier.resetPasswordForEmail()` → Supabase sends recovery email via Purelymail SMTP. On success shows check icon + "Link enviado" message with snackbar feedback. Error handled via inline error text. "Volver al inicio de sesion" button pops back. Wired as a public GoRouter route at `/forgot-password`.
- **ResetPasswordScreen** (`reset_password_screen.dart`) — New password + confirm password form (min 6 chars). Called after user clicks recovery link from email. Calls `AuthNotifier.updatePassword()` → Supabase updates password. On success shows check icon + "Continuar" button navigating to `/map`. Wired as a public GoRouter route at `/reset-password`.
- **OnboardingScreen** — 4-step PageView: activity type, theme preference, default visibility (`only_me | friends | public`), time obfuscation. On finish → `updateProfile({onboarding_complete: true})` → `/map`

## Profile (`features/profile/`)

### ProfileNotifier (`profile_provider.dart` [PROF-*])
- **RideStats** [PROF-001] — aggregated ride statistics (totalRides, totalDistanceM)
- **ProfileScreenData** [PROF-002] — profile, rideStats, rides fields (loading/error come from `AsyncValue` wrapper)
- **ProfileNotifier** [PROF-003]
 - `_fetchProfile()` (private) [PROF-004] — `SELECT * FROM profiles WHERE id = user.id`
- `applyShardTotal(total)` [PROF-005] — [S-CQ-009] applies the authoritative `new_total` returned by the `collect_prisma` RPC with max-convergence (monotonic, never decreases). Queues the total while loading/error and replays it exactly once on the next successful build, avoiding a full DB re-fetch.
- `updateProfile(updates)` [PROF-006] — `UPDATE profiles ...` then merges locally. Returns `Future<bool>` and performs the DB write even when the provider state is still loading, preventing silent no-ops.
- `fetchRideStats()` [PROF-007] — aggregates `rides` for the current user (count, distance) and fetches recent ride list (20 max). Both `build()` and this method share the private helper `_fetchRidesAndStats(userId)` (profile_provider.dart:106-128).
- `deleteRide(rideId)` [PROF-008] — deletes ride and its feed entry, refreshes list
- `updateRideMetadata(rideId, name, desc)` [PROF-009] — updates ride name/description
- `uploadAvatar(fileName, bytes)` [PROF-010] — upload to `avatars` bucket, update `profiles.avatar_url`. Appends `?t=<timestamp>` cache-busting parameter to avatar URLs so `CachedNetworkImageProvider` re-downloads after changes. Replaced `AsyncValue.guard` with try/catch/rethrow for proper error visibility. Validates via `UploadValidator` (magic bytes) + `ImageProcessor` (isolate-first), HEIC → JPEG for >7MB, exponential-backoff retry ([1s,2s,4s] max 8s).
- **profileProvider** [PROF-011] — `AsyncNotifierProvider<ProfileNotifier, ProfileScreenData>`

### Planned Routes (`providers/planned_route_provider.dart`)
- **RoutePoint** — lat/lng pair for a single route waypoint (`label` defaults to `'waypoint'`, planned_route.dart:42)
- **PlannedRoute** — id, name, description, points (List<RoutePoint>), createdAt, updatedAt (userId is in the DB row but not on the model). Includes `PlannedRoute.calculateTotalDistanceKm(points)` static helper using Haversine via Geolocator.
- **PlannedRouteNotifier**:
  - `build()` — loads user's planned routes via private `_fetchRoutes()`
  - `createRoute(name, description, points)` — inserts new planned route
  - `updateRoute(id, name, description, points)` — updates existing route
  - `deleteRoute(id)` — deletes route by id
- **plannedRouteProvider** — `AsyncNotifierProvider<PlannedRouteNotifier, List<PlannedRoute>>`

### Screens
- **ProfileScreen** — SliverAppBar with expanding header, Hero-tagged avatar (tap to pick via `file_picker`), editable display name, stats row (km/mes, shards, carreras), "Rutas creadas" section with planned route list or empty state prompt, "+" button to create new route, prisma gallery (placeholder), recent activity (placeholder)
- **PlannedRouteEditorScreen** (`screens/planned_route_editor_screen.dart`) — Full-screen map-based route editor. Uses `flutter_map` with self-hosted Protomaps vector tiles wrapped in `RetryVectorTileProvider` (3 retries, 5min cooldown), custom markers, polylines, and PremiumCard top/bottom control bars. Supports both create and edit modes (via optional `routeId` query parameter). Navigated from ProfileScreen "+" button or tapping a planned route.
  - **Waypoints:** Tap map to add points — first tap creates Start (green "S"), subsequent taps insert numbered waypoints before an existing End marker (red "E") so the end marker is never duplicated. Undo last point and set end point via bottom controls bar.
  - **Save dialog:** Custom full-width `Dialog` (92% screen width, clamped 340–520px) replacing the previous `HakuyAlertDialog`. Shows route distance (`PlannedRoute.calculateTotalDistanceKm`), estimated time based on selected speed, and a horizontal `PageView` speed picker (1–80 km/h, default 15). The speed selector uses an opacity ladder (selected bold 1.0, adjacent 0.8, further 0.6, rest 0.3) with font size cascade (24→19→17→15) and a red glow `Shadow` effect on the selected item.
  - **Create mode:** map centers on the user's cached/GPS position via a one-shot `Geolocator.getCurrentPosition()` call (`_initUserPosition()`, planned_route_editor_screen.dart:104) + cached position (`_loadCachedPosition()`). There is NO live position stream — the map does not follow the user.
  - **Edit mode:** map centers on the route's first waypoint (`_loadExisting()`), ignoring GPS/cached position movements. A floating `my_location` button in the bottom-left corner allows recentering on the user's GPS position at any time (visible in both modes when `_userPosition` is available).

### Widgets
- **RideDetailSheet** (`lib/features/profile/widgets/ride_detail_sheet.dart`) — modal dialog showing ride details (route info, photos, stats, embedded `RideRoutePreview` mini-map). Supports owner edit/delete actions via `showRideDetail(context, ref, rideId, isOwner:)`. Photos open a full-screen paged viewer (`_showFullScreenImage`, dark `Dialog` + `PageView` + `InteractiveViewer` for pinch-zoom, ride_detail_sheet.dart:314-340).
- **RideRoutePreview** (`lib/features/social/widgets/ride_route_preview.dart`) — reusable `FlutterMap` widget that renders a ride's route geometry: `route` (plaintext PostGIS) for public rides, or `route_ct` decrypted via `E2eeService.decryptRide` for the owner/accepted friends. In the feed it renders only for `public` items; a `friends`/`only_me` item shows the non-geographic "route hidden" card (`feedPrivateRoute`).
- **RideStatsDisplay** (`ride_detail_sheet.dart`) — reusable stats grid showing distance, duration, avg/max speed, elevation, beast mode
- **RideListTile** (`lib/features/profile/widgets/ride_list_tile.dart`) — list tile for a ride in the user's ride history
- **PlannedRouteListTile** (`lib/features/profile/widgets/planned_route_list_tile.dart`) — styled list tile showing planned route summary (name, point count, distance in km via `PlannedRoute.calculateTotalDistanceKm`, date) with delete icon and chevron. Fade-in animation. Used in ProfileScreen's "Rutas creadas" section.

## Tracking (`features/tracking/`)

See `docs/architecture/flows.md` for detailed flow diagrams.

### Data Models
- **TrackPoint** (`lib/shared/models/track_point.dart` [TRACK-001]) — Immutable GPS point with latitude, longitude, altitude, speedKmh, slopePct, intensity, timestamp. Has `toJson()`/`fromJson()` for Supabase serialization.

### Tracking Engine (`engine/tracking_engine.dart` [TRACK-*])
- **Internal models:** `SpeedEntry` [TRACK-002] (timestamped speed for 5s rolling window, public model in `lib/shared/models/speed_entry.dart`), `RideSummary` [TRACK-003] (completed ride in-memory model), `TrackingStatus` enum [TRACK-004] (idle/active/paused)
- **TrackingState** [TRACK-005] — `status` (idle/active/paused), `points`, `currentSpeedKmh`, `currentSlopePct`, `currentIntensity`, `distanceMeters`, `currentAltitude`, `elapsed`, `beastModeActive`, `lastRide`. Implements `==`/`hashCode` (scalars by value, `points`/`lastRide` by identity — S-CQ-010) so redundant GPS-tick emissions don't rebuild consumers. `isMoving` getter (speed ≥ `minMovingSpeedKmh`) is **unused/legacy — zero callers** (tracking_engine.dart:64).
- **TrackingNotifier** [TRACK-006] methods:
  - [TRACK-007] — retired (previously a tracking state property, no longer in use)
  - `startTracking()` [TRACK-008] — Permissions → GPS stream via `Geolocator` (Android) or native `IosLocationService` (iOS) + barometer stream → 1s elapsed timer. Writes session state to `TrackingSecureStore` (flutter_secure_storage), starts the `FlutterBackgroundService` foreground service, and persists `_pointBuffer` to disk (write-ahead log, [TRACK-030]).
  - `_onPosition` [TRACK-009] — Callback invoked on each GPS position update; feeds data through the Kalman filter pipeline and updates tracking state (speed, altitude, slope, intensity).
  - `_processRawPosition(latitude, longitude, speedMs, accuracy, timestamp)` — Central processing method (5 params, no separate altitude arg — altitude is read from `_currentAltitude` instance field updated by barometer). **Guarded:** positions while `status != active` are dropped (pause no longer accumulates distance — S-TRK-002). Pipeline: 4-state constant-velocity Kalman (Q=3, R=10 — S-TRK-005), speed smoothing (5s rolling window; negative/implausible GPS speed falls back to delta-distance/delta-time — S-TRK-003), slope from barometer, intensity score, Beast Mode detection, Haversine distance accumulation. **TrackPoint stores RAW GPS (pre-filter); Kalman output is live-display only.** Both geolocator and native iOS positions feed into this method.
  - `_processNativePositions()` [TRACK-028] — Periodically polls `IosLocationService.getPositions()` (5s timeout — S-TRK-004) and delegates each to `_processRawPosition()`, processed in **chunks of 15 with `Future.delayed(Duration.zero)` yields** (S-TRK-011). Drains the complete native buffer on tracking stop via the atomic `stopAndGetPositions()` call.
  - `_emitState` / `_startEmitTimer` [OPT-012] — point-buffer snapshot mechanism: GPS ticks append O(1) to `_pointBuffer`; `_emitState()` snapshots it into `state.points` on a **5s periodic timer** (`_emitInterval`, tracking_engine.dart:204), every **50 points** (`_emitThreshold`, :205), on pause, and on stop. Each snapshot also persists the full buffer to `TrackingPointStore` (write-ahead log — TRACK-030). Consumers only rebuild on snapshot boundaries, never per GPS tick.
  - `pauseTracking()` / `resumeTracking()` [TRACK-010] — Status toggling with accumulated elapsed tracking; **pause also cancels GPS/barometer/timer streams** (S-TRK-010), restarted on resume
  - `stopTracking()` [TRACK-011] — Cancel streams, drain iOS buffer, compute RideSummary, clear prefs. Also clears `TrackingPointStore` + `TrackingSecureStore`.
  - `_hydrateFromRecovery()` [TRACK-030] — on start, loads the persisted point file (before the iOS native clear) and rebuilds distance/max-speed/elevation/Kalman state from it
  - `_insertAllSegments(rideId, points)` [TRACK-012] — **single bulk insert** of trail_segments (WKT encoding), pre-simplified by `LineSimplifier` (Douglas-Peucker, 3m tolerance — S-TRK-012; ~93% point reduction on real rides)
  - `makeRidePublic(...)` [TRACK-013] — Insert ride + trail_segments + social feed entry + photos. **`force: false` default** — the engine checks `profiles.default_visibility` and downgrades to a private (E2EE) save when it is `only_me` (S-APP-009); explicit "Publish" passes `force: true` + `override_privacy_default: true`.
  - `saveRidePrivate(...)` [TRACK-014] — E2EE save: `visibility` is `only_me` (default) or `friends`, route stored as `route_ct` with a wrapped content key, no public feed entry
  - `discardRide()` [TRACK-015] — Clear lastRide without saving
  - `_uploadRidePhotos(...)` [TRACK-016] — `UploadValidator` magic-byte check → `ImageProcessor` (pure-Dart decode/resize/encode in `Isolate.run`, Flutter-codec fallback for HEIC — S-TRK-008), resize to 1920px max dimension, upload to ride_photos bucket. **Exponential-backoff retry** (3 attempts, [1s,2s,4s] max 8s, 4xx not retried — S-TRK-009).
  - `_cleanupRide(rideId, photoPaths)` [TRACK-017] — rollback helper on publish/save failure (also explicitly deletes orphaned trail_segments — S-TRK-012)
  - `hasActiveRide()` [TRACK-018] — Static check if a tracking session was in progress (used for crash recovery across app restarts)
  - `updateBeastThresholds(speedKmh, slopePct)` [TRACK-019] — Dynamically adjusts Beast Mode activation thresholds (future integration with leaderboard)
  - `_pressureToAltitude(pressureHpa)` [TRACK-020] — converts barometric pressure (hPa) to altitude via barometric formula; **baro offset calibrated against the first valid GPS altitude** (S-TRK-006)
  - `formatDistance(meters)` / `formatDuration(duration)` [TRACK-021] — Static formatters: distance (≥1000m → X.XX km, else X m), duration (H:MM:SS or MM:SS)
- **Elevation accuracy** (S-TRK-007): barometric altitude passes through a 5-sample moving average; `ElevationAccumulator` applies a 2m hysteresis deadband and rejects climb rates > 5 m/s — phantom elevation gain from sensor noise is eliminated (tests: `test/shared/utils/elevation_accumulator_test.dart`).

### Screens
- **TrackingScreen** (`screens/tracking_screen.dart` [TRACK-023]) — Full-screen HUD: altitude + elapsed top bar, speedometer with `flutter_animate` shimmer, cockpit card (distance, slope, intensity meter), error banner with retry, stop button ("FINALIZAR RUTA"). Auto-start guard prevents restart on back-nav.
  - `_stop()` [TRACK-025] — stops tracking, navigates to `/ride-summary` (if lastRide exists) or pops to map
  - `_retrySave()` [TRACK-026] — retries stopTracking after a previous error
- **RideSummaryScreen** (`screens/ride_summary_screen.dart` [TRACK-027]) — Post-ride summary with name/description fields, photo picker, stats grid, error banner, three actions (Publicar, Guardar para mí, Descartar). **Auto-save flow** (S-CQ-004): `_initAutoSave` awaits `profileProvider.future` so the ride is never dropped while the profile is loading; `_publish`/`_savePrivate` share the same try/catch parity (S-CQ-014). **Dedicated auto-save-error screen:** if `_initAutoSave` fails, `build()` renders a full-screen error scaffold ("¡Carrera completada!" + error icon + `HakuyErrorBanner`) with Publish / Save-for-me / Discard retry actions (ride_summary_screen.dart:310-344) — the ride is never silently dropped. **Auto-title generator:** `_generateSimpleTitle()` combines `_distancePrefix` (<5 km / ≤20 km / >20 km — `rideTitleShort/Medium/Long`) with `_timePhrase` hour buckets (midnight <1h, early-morning <6h, morning <12h, noon <14h, afternoon <17h, evening <19h, night — ride_summary_screen.dart:163-179).

### Providers
- `trackingProvider` [TRACK-022] — `AsyncNotifierProvider<TrackingNotifier, TrackingState>`
- `pendingRecoveryRideIdProvider` [TRACK-024] — `NotifierProvider<RecoveryRideIdNotifier, String?>` (Riverpod 3) holds a ride ID if the previous session crashed mid-ride. On mount, `MapScreen._checkRecovery()` [MAPS-022] shows a dialog offering to continue or discard. `SplashScreen` sets `'recovery'` vs `'recovery_paused'` from `TrackingSecureStore.wasPaused()` (S-TRK-013).

## Map (`features/map/`)

### Map Data Provider (`map_data_provider.dart` [MAPD-*])
- **Shared utilities:** `parseGeography(raw)` [MAPD-001] — decodes PostGIS geography columns from GeoJSON or EWKB hex; **returns `LatLng?` — every failure path yields `null`** (never `LatLng(0,0)` — S-CQ-007). `parseLineStringGeography(raw)` [MAPD-001B] — decodes PostGIS LINESTRING columns from both GeoJSON (`{"type":"LineString","coordinates":[[lng,lat],...]}`) and EWKB hex strings (`0101000020E6100000...`), with safety guards for null, empty, odd-length hex, coordinate bounds, NaN/Inf, and a **10,000-point cap** (S-SOC-009). Both live in `lib/shared/utils/geography_parser.dart`.
- **Shared models:** `PitStop` [MAPD-002], `PrismaItem` [MAPD-003], `PrismaCooldown` [MAPD-004], `PublicTrailSegment` [MAPD-005], `MapDataState` [MAPD-006]
  - `MapDataState.copyWith()` [MAPD-007]
  - `MapDataState.isPrismaOnCooldown(prismaId)` [MAPD-008] — true if prisma has active (non-expired) cooldown
  - `MapDataState.getPrismaCooldown(prismaId)` [MAPD-009] — returns cooldown entry or null
  - `PrismaCooldown.availableAt` — `collectedAt + respawnHours`; `PrismaCooldown.remaining` — duration until `availableAt` (prisma_cooldown.dart:21,25). Both power the "Available in Xh Ym" countdown shown in the prisma sheet.
- **MapDataNotifier** [MAPD-010]:
  - `build()` [MAPD-011] — loads pit stops eagerly; prismas and trails deferred to GPS stream
  - `_fetchPitStops()` [MAPD-012] — queries active pit stops from Supabase
  - `refreshPrismasIfNeeded(pos, seed)` [MAPD-013B] — regenerates prismas locally via `PrismaGenerator` when user moves >=RADIUS/2 from last position
  - `refreshPublicTrailsIfNeeded()` [MAPD-013C] — loads public trails once on first GPS fix
  - `_fetchPrismaCooldowns()` [MAPD-014] — loads user's collection history from `user_prisma_collections`
  - `fetchCooldowns()` — public wrapper for `_fetchPrismaCooldowns`
  - `_fetchPublicTrails()` [MAPD-015] — loads public trail segments from `public_trails` view
   - `collectPrisma(prismaId, shardValue, respawnHours, {rarity = 'bronce'})` [MAPD-016] — optimistic cooldown → **single atomic `collect_prisma` RPC** (server-side cooldown enforcement + shard increment; returns authoritative `new_total` applied via `ProfileNotifier.applyShardTotal`) → revert optimistic cooldown on failure. (The old 2-step upsert + `increment_prisma_shards` flow is retired — S-DB-002.)
  - **`_pendingPrismas` stash-and-replay** — if `refreshPrismasIfNeeded` produces prismas while the provider state is still loading, they are stashed in `_pendingPrismas` (map_data_provider.dart:95,166-169) and replayed into the first successful `build()` (:76-80) — generated prismas are never lost between rebuilds.
- **mapDataProvider** [MAPD-017] — `AsyncNotifierProvider<MapDataNotifier, MapDataState>`

### Daily Seed (`providers/seed_provider.dart` [S-CQ-017])
- `seedDateString(DateTime utcNow)` — **public** helper returning the game-day string `YYYY-MM-DD` from a UTC instant (seed_provider.dart:16-20). Game day = UTC day (approved product decision): the DB runs with TimeZone = UTC so `CURRENT_DATE` is the UTC date; the old Peru UTC−5 hardcode queried a different day between 23:00–23:59 local time.
- `dailySeedProvider` — `FutureProvider<String?>` querying `daily_prisma_seeds` by `created_at = seedDateString(now.toUtc())`; returns `null` on failure (map falls back to generated-by-seed only when a seed exists).

### Prisma Generator (`utils/prisma_generator.dart` [S-CQ-013])
- Deterministic client-side prisma generation: every per-prisma random value derives from the seed hashed with `fnv1a32` (SDK-/platform-independent canonical FNV-1a — never `String.hashCode`), so the same seed yields the same positions/ids/rarities/shapes/shard values on every client.
- `_shapes` list — `['cube', 'sphere', 'diamond', 'star', 'crown', 'pyramid', 'hexagon']` (prisma_generator.dart:25-27), selected per-prisma via `prng.nextInt`.
- **Rarity probability thresholds** (prisma_generator.dart:68-80): `r < 0.50` → `bronce` (shards 40–60, respawn 6h); `r < 0.85` → `plata` (shards 100–120, respawn 12h); else → `oro` (shards 180–200, respawn 24h) — i.e. **50% bronce / 35% plata / 15% oro**.
- **Note (model inconsistency):** `PrismaItem.respawnHours` defaults to `@Default(1)` (prisma_item.dart:21,31) but the generator emits 6/12/24 — the default is only a `fromJson` fallback for rows missing the column; generated/server values always win.

### Map Screen (`map_screen.dart` [MAPS-*])
- **MapScreen** [MAPS-001], `_MapScreenState` [MAPS-002]. On mount, a post-frame callback refreshes prisma cooldowns, **invalidates `profileProvider`** (map_screen.dart:74-76), and runs `_checkRecovery()`.
- **Radar circles (around the user):** outer **50m** `CircleLayer` = prisma collection range (`prismaCollectRadiusMeters`, map_screen.dart:662-675); inner **30m** `CircleLayer` = pit-stop proximity range (:676-689). Both use `useRadiusInMeter: true`.
- **Follow mode:** `_followUser` recentering only fires when `Geolocator.distanceBetween(_lastMovedToPosition, current) >= 5.0m` (map_screen.dart:557-574) — avoids registering post-frame callbacks on every rebuild.
- **Beast Mode edge glow:** while Beast Mode is active, a 4px `Border.all(HakuyColors.beastEdge)` overlay fills the screen with a repeating reverse `boxShadow` pulse (map_screen.dart:770-785, `IgnorePointer` so it never blocks map interaction).
- **Recovery dialog (`_checkRecovery` [MAPS-022]):** the Discard action also clears `TrackingPointStore` (in addition to `TrackingSecureStore`) so no stale persisted points survive (map_screen.dart:143).
- **Basemap:** Self-hosted vector tiles via `VectorTileLayer` (`vector_map_tiles`) using `RetryVectorTileProvider` wrapping `NetworkVectorTileProvider` pointed at `https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt`. The retry provider adds 3 retries at 1s intervals per tile, then a 5min cooldown before attempting the tile again. Uses `ProtomapsThemes.darkV4()` / `lightV4()` for styling. Theme keyed to `ref.watch(themeProvider)` via `ValueKey` so tiles re-render on dark/light toggle. Max zoom 15 (data limit) with `maximumZoom: 19` for on-device scaling.
- **Core methods:**
  - `_initializeLocation()` [MAPS-003B] — serialized location initialization: loads cached position first, then requests GPS permission and gets a fix, finally calls `_generatePrismasIfReady()` as a catch-all to guarantee prismas appear once both a position and the daily seed are available.
  - `_generatePrismasIfReady()` [MAPS-003C] — awaits the daily seed (if still loading) and calls `refreshPrismasIfNeeded` with the current `_gpsPosition`. Designed as the reliable final path so prismas appear regardless of the order in which position and seed become ready.
  - `_initLocation()` [MAPS-003] — requests GPS permission via `LocationPermissionService.ensureForegroundPermission()`, gets a one-shot GPS fix, and starts the position stream.
  - `_handleStartTracking()` [MAPS-004] — gates navigation to `/tracking` behind background location permission. Checks current permission level, upgrades to "Always" if needed, shows dialogs with "Go to Settings" if denied (`_showLocationDeniedDialog`, `_showBackgroundUpgradeDialog`).
  - `_getCurrentPosition()` [MAPS-005] — seeds initial map position
  - `_startPositionStream()` [MAPS-006] — GPS subscription, triggers radius-based prisma refresh + proximity checks
  - `_checkProximity(LatLng)` [MAPS-007] — iterates visible prismas within `prismaCollectRadiusMeters` (50m) [CONST-006C]
   - `_triggerPrismaCollect(id, shardValue, respawnHours)` [MAPS-008] — persists collection via `collect_prisma` RPC, plays coin-flip animation, applies shard total
  - `_prismaDisplayName(rarity)` [MAPS-009] — maps rarity to Spanish display name
  - `_showPrismaSheet(prisma)` [MAPS-010] — bottom sheet with prisma details and cooldown
  - `_onMapEvent(mapEvent)` [MAPS-011] — disables follow-user mode on manual pan
  - `_showPitStopSheet(pitStop)` [MAPS-012] — pit-stop details in bottom sheet
  - `_buildPublicTrailPolylines()` [MAPS-013] — groups trail segments by ride_id
  - `_checkRecovery()` [MAPS-022] — on mount, offers to continue/discard crashed session
- **Key inline widgets:** `_ShardCounter` [MAPS-014] — the diamond icon turns `HakuyColors.prismaLegendary` while the bounce animation runs (map_screen.dart:893). `_MapControlPill` [MAPS-015] — theme toggle + layers button; the layers button is **currently a no-op** (`onPressed: () {}`, map_screen.dart:937-941). `_FloatingMapButton` [MAPS-016], `_StartStopButton` [MAPS-017], `_UserDot` [MAPS-018], `_PitStopMarker` [MAPS-019], `_PrismaMarker` [MAPS-020] — per-rarity pulse duration: bronce **3s** / plata **2s** / oro **1s** (map_screen.dart:1139-1146). `_TrailLayer` [MAPS-021]

### Trail styles (`tail/trail_style.dart`, `tail/tail_painter.dart`)
`TailStyle` is `fire|saber|pulse` (UI labels Ember/Saber/Pulse); the retired Thanos pixel-dissolve painter is gone.
- `TailMath` is pure geometry, unit-tested (`test/tail/trail_style_test.dart`, 31 cases): a shared speed-driven tail length (100–800 m, monotonic in speed) and a per-style sample.
- `fire` — hot head cooling white-yellow → orange → red with a deterministic ember scatter; hotter intensity burns brighter at the same age.
- `saber` — near-constant width, fully opaque until the final 15%, then a taper; never jitters.
- `pulse` — one hue, bounded size, opacity breathing sinusoidally with the animation clock.
- `TailPainter` projects samples to pixels and draws; only `pulse` reads the animation clock.

## Social Feed & Community (`features/social/`)

The social feature encompasses three tabs: **Feed** (activity stream), **Amigos** (friends management), and **Equipos** (groups). The `FeedScreen` now uses a `TabBar` with a `TabBarView` hosting these three panes.

### SocialFeedNotifier (`social_feed_provider.dart` [FEED-*])
- **FeedItem** model [FEED-001] — `id`, `userId`, `displayName`, `avatarUrl`, `type`, `payload`, `isPublic`, `createdAt`. Derived: `buildActionText(AppLocalizations l10n)` — a **method**, not a getter (Spanish action text per type, feed_item.dart:38-49), plus `emoji` and `accentColor` getters. `payload` uses a safe `_parsePayload` handler (any JSONB → `Map<String, dynamic>`, never crashes — S-SOC-003).
- **SocialFeedState** [FEED-002] — items list, hasMore (loading/error states come from the `AsyncValue` wrapper; no client-clock fields remain — S-SOC-005)
- **SocialFeedNotifier** [FEED-003]:
   - `build()` — initial fetch via `_fetchPage()` on notifier creation; queries the **`social_feed_safe` view** (blocklist anti-join, per-viewer `visibility` filtering inside the view), ordered by `created_at DESC`, paginated (20 per page). [FEED-004]
   - `loadMore()` [FEED-005] — compound cursor pagination (server `created_at` UTC + id)
   - `refresh()` — **server-anchored pull-to-refresh only** (S-SOC-005): cursor from the newest server item via `feedRefreshCursor(state)`; `mergeFeedItems` id-dedups; refresh is unbounded (never truncated). No 15s throttle, no `DateTime.now()` in the query path.
   - `insertRideFeedEvent()` [FEED-006] — writes `ride_complete` type with `ride_id`, `distance_m`, `duration_s`; pre-validated by `SocialFeedValidator.validatePayload()` (S-SOC-003)
   - `insertPrismaFeedEvent()` [FEED-010] — writes `prisma_earned` with `{rarity}` only; called from `MapDataNotifier.collectPrisma` after the RPC commits, wrapped so a feed failure never fails the collection. Also pre-validated (S-SOC-003)
- (FEED-007 retired, do not reuse)
- **socialFeedProvider** [FEED-008] — `AsyncNotifierProvider<SocialFeedNotifier, SocialFeedState>`
- **FeedScreen (ConsumerStatefulWidget)** — Contains a `TabController` with 3 tabs:
  - **Feed tab** (`_FeedContent`): `CustomScrollView` with `SliverList` of `_FeedCard` widgets (same feed logic as before)
  - **Amigos tab** (`FriendsTab`): friends list, requests, search, blocked users
  - **Equipos tab** (`GroupsTab`): groups list, creation flow, invites
  - `_formatTimeAgo(timestamp)` [FEED-009] — renders relative time ("hace X min", "hace X h")
  - `ride_complete` cards are tappable → opens `RideDetailSheet` for the ride
  - **Non-functional feed actions:** the like/comment buttons are static "0" placeholders — feed interactions are not wired yet (feed_screen.dart)
  - The embedded `RideRoutePreview` mini-map renders only for `ride_complete` cards with a non-empty `ride_id`; `prisma_earned` cards (which carry no ride) skip it ([FEED-010])
  - On init (`initState` post-frame callback) `FeedScreen` invalidates `friendsGroupsProvider` so the tab badges refresh (feed_screen.dart:45-47)
  - **Badges:** The Amigos tab shows a red badge counting pending received friend requests + group invites. The `MainShell` nav bar also shows a badge on the Feed icon when the user is on a different tab and has pending requests/invites.
  - The `accentColor` getter maps `ride_complete` → `HakuyColors.lightAccent`, `prisma_earned` → rarity-based colors (`feedAccentCommon`, `feedAccentRare`, `feedAccentEpic`, `prismaLegendary`).

### Social Models (`lib/shared/models/` [SOC-001])
- `FriendshipStatus` enum: `pending`, `accepted`, `blocked`
- `GroupRole` enum: `member`, `group_admin`, `co_admin`
- `Friend` — friendshipId, userId, username, avatarUrl, status
- `Friendship` — id, requesterId, addresseeId, status, createdAt
- `VGroup` — id, name, description, coverUrl, createdByUserId, myRole, createdAt, updatedAt
- `GroupMember` — id, groupId, userId, role, status, username, avatarUrl, joinedAt
- `UserSearchResult` — id, username, avatarUrl, friendshipStatus, friendshipRequesterId (for user discovery)
- `FriendRequest` — type (received/sent), friendshipId, userId, username, avatarUrl, createdAt; `isReceived` getter (`type == 'received'`, friend_request.dart:24)
- `GroupInvite` — membershipId, groupId, role, groupName

### Friends & Groups Provider (`providers/friends_groups_provider.dart` [SOC-PRV-*])
- **FriendsGroupsState** [SOC-PRV-001] — friends list, friendRequests, groupInvites, myGroups, blockedUsers, lastFetchedAt, **warnings** (partial-load notices, e.g. `'friend_requests_partial'` when rows were dropped — S-SOC-004). `loading`/`error` states come from `AsyncValue` wrapper.
- **FriendsGroupsNotifier** [SOC-PRV-002]:
  - `build()` — eagerly loads friends, requests, groups, blocked users, and group invites on first access
  - `refreshAll()` — **unused/legacy — never invoked anywhere** (friends_groups_provider.dart:86-88; it only calls `ref.invalidateSelf()`)
  - `refresh()` — full refresh with a **15s throttle** via `lastFetchedAt` (friends_groups_provider.dart:90-97)
  - `refreshFriends()` — same 15s throttle; also invalidates `friendProfileProvider` so friend names/avatars refresh (S-CQ-006, :102-110)
  - `refreshGroups()` — same 15s throttle (:112-119)
  - `isProcessing(id)` — true while a friend-request/group-invite action for that id is in flight (drives spinners in RequestsScreen, :60)
  - `sendFriendRequest(userId)`, `acceptFriendRequest(id)`, `declineFriendRequest(id)`, `cancelFriendRequest(id)`
  - `removeFriend(id)`, `blockUser(userId)`, `unblockUser(userId)`
  - `createGroup(name, description?)` — calls `create_group_atomic()` RPC which atomically creates the group + inserts creator as `group_admin`
  - `leaveGroup(groupId)` — calls `leave_group()` SECURITY DEFINER RPC; auto-transfers admin if leaver is admin, auto-deletes group if empty
  - **Note:** The Dart methods are named `createTeam()` and `leaveTeam()` in code, though they still call the `create_group_atomic()` and `leave_group()` RPCs respectively. The same naming applies in `SocialService`.
  - `acceptGroupInvite(id)`, `declineGroupInvite(id)`
  - `kickMember(groupId, userId)` — calls `kick_member()` SECURITY DEFINER RPC
  - `transferAdmin(groupId, newAdminId)` — calls `transfer_admin()` SECURITY DEFINER RPC
- **friendsGroupsProvider** [SOC-PRV-003] — `AsyncNotifierProvider<FriendsGroupsNotifier, FriendsGroupsState>`

### Social Service (`services/social_service.dart`)
Data-access layer abstracting Supabase queries for friendships, groups, and user search:
- `uid` getter — current user id (`SupabaseConfig.currentUser!.id`, social_service.dart:63)
- **Safe row parsing (S-SOC-004):** public statics `cleanRow`/`cleanMap` (never throw; plain `Map` → `cast<String, dynamic>()`, else `null`) and `parseTimestamp` (`DateTime.tryParse`, null on missing/malformed — **no fabricated fallbacks**). All row/join casts in the file route through these helpers; `getFriendRequests()` returns `FriendRequestsResult{requests, dropped}` and dropped rows are warn-logged.
- `searchUsers(query)` — calls the **rate-limited `search_users` RPC** (30 calls / 10 min server-side — S-SOC-007) which reads `user_search_view` (received-block filter applied in the view before LIMIT — S-SOC-008), returns `UserSearchResult` list with friendship status
- `getFriends()` — lists accepted friendships for current user
- `getFriendRequests()` — both received and sent pending requests with profile joins
- `getFriendshipStatus(userId)`, `getFriendshipIdForUser(userId)` — helper queries (single AND-of-OR `bothDirectionsFilter` — S-SOC-012)
- `getBlockedUsers()`, `getBlockStatus(userId)`, `blockUser(userId)`, `unblockUser(userId)` — `blockUser` calls the **atomic `block_user` RPC** (S-SOC-001)
- `createTeam(name, description?, coverUrl?)` — calls `create_group_atomic()` RPC which atomically inserts `groups` row + `group_members` row; **returns server `{id, created_at, updated_at}`** (S-SOC-015)
- `getGroup(groupId)`, `getMyGroups()`, `updateGroup(groupId, patch)`
- `getGroupMembers(groupId)` — calls `get_group_members()` SECURITY DEFINER RPC (with profile join, ordered by role then join date)
- `getGroupInvites()` — queries `group_members` with status `invited` and `groups` join for group name
- `acceptGroupInvite(membershipId)` — sets `group_members.status` to `active` (social_service.dart:483-488)
- `declineGroupInvite(membershipId)` — deletes the membership row (:490-492)
- `inviteMember(groupId, userId)` — calls `invite_member()` SECURITY DEFINER RPC
- `kickMember(groupId, userId)` — calls `kick_member()` SECURITY DEFINER RPC
- `leaveTeam(groupId)` — calls `leave_group()` SECURITY DEFINER RPC
- `transferAdmin(groupId, newAdminId)` — calls `transfer_admin()` SECURITY DEFINER RPC
- `setMemberRole(groupId, userId, role)` — calls `set_member_role()` SECURITY DEFINER RPC
- `joinGroup(groupId)` — inserts caller as `member` into `group_members`. **Unused/legacy — zero callers** (social_service.dart:494-500)
- `getUserGroupCount()` — returns count of groups where caller is `group_admin`. **Unused/legacy — zero callers** (:449-461)
- `getUserProfile(userId)` — reads display_name + avatar_url from profiles
- `getFriendshipDetail(userId)` — returns full Friendship object for a given user
- `sendFriendRequest(userId)` — calls the **atomic `send_friend_request` RPC** (mutual requests auto-accept; returns status `'sent'/'accepted'/'already_friends'/...` — S-SOC-002)
- `acceptFriendRequest(friendshipId)` — updates friendship status to `accepted`
- `declineFriendRequest(friendshipId)` — deletes the friendship row
- `removeFriend(friendshipId)` — deletes the friendship row (used by FriendsTab, PublicProfileScreen)

### Social Screens
- **FriendsTab** (`screens/friends_tab.dart`) — friends list with 3 action tiles (Buscar, Solicitudes with badge count, Bloqueados) navigating to `SearchScreen`, `RequestsScreen`, `BlockedUsersScreen`. There is **NO search TextField** — "Buscar" is a tile that pushes `SearchScreen` (friends_tab.dart:63-74). Also shows the `PartialDataBanner` when `warnings` are set (S-SOC-004, :49-55). Each friend tile has a remove-friend overflow `PopupMenuButton` (:280-288). Pull-to-refresh calls `refreshFriends()`.
- **GroupsTab** (`screens/groups_tab.dart`) — groups list with group cards; there is **NO FloatingActionButton** — creation is an inline CTA banner at the top of the list (groups_tab.dart:93-121) plus an empty-state button when no groups exist (:57-74), both pushing `CreateGroupScreen`. Group cards show a role badge (Admin/Co-Admin/Miembro, :166-170,213-220). Pull-to-refresh calls `refreshGroups()`. Group invites are managed from the RequestsScreen (navigated via FriendsTab → Solicitudes).
- **GroupDetailScreen** (`screens/group_detail_screen.dart`) — group info, member list with role badges ("Admin", "Co-Admin", "Invitado"), admin controls (invite, kick, promote/demote, transfer admin, leave group). Shows member count at top. Uses `InviteScreen` for member invitations
- **CreateGroupScreen** (`screens/create_group_screen.dart`) — Scaffold with name and description TextField form, create button. Navigates back on success.
- **InviteScreen** (`screens/invite_screen.dart`) — user search with 300ms debounce, multi-select checkboxes, "Invita (N)" button. Filters out existing members. Calls `invite_member()` SECURITY DEFINER RPC per user with **per-user success/failure tracking and a summary SnackBar** ("Invited N, M failed" — S-CQ-016)
- **SearchScreen** (`screens/search_screen.dart`) — user search with 300ms debounce, `TextField`, results as `_SearchResultTile` with add friend / pending / friends / blocked state buttons; mutual-request auto-accept shows a dialog (S-SOC-002)
- **RequestsScreen** (`screens/requests_screen.dart`) — 3-tab layout: "Recibidas" (received friend requests with accept/decline), "Enviadas" (sent friend requests with cancel), "Invitaciones" (group invites with accept/decline). Recibidas and Invitaciones tabs show a badge counter when items exist. On init (`initState` post-frame callback) it calls `ref.invalidate(friendsGroupsProvider)` (requests_screen.dart:31-33) — note `FriendsGroupsNotifier.refreshAll()` is unused/legacy, never invoked anywhere. Accept/decline/cancel buttons show `isProcessing(id)` spinners while their action is in flight (:214-247,305-320,371-403). Shows a non-blocking `PartialDataBanner` when `warnings.friend_requests_partial` is set (S-SOC-004).
- **BlockedUsersScreen** (`screens/blocked_users_screen.dart`) — list of blocked users with unblock button
- **PublicProfileScreen** (`screens/public_profile_screen.dart`) — public view of another user's profile (display name, avatar, friend action button). AppBar overflow menu offers block/unblock (or remove-friend when already friends), wired to `friendsGroupsProvider` (public_profile_screen.dart:70-97).

## Leaderboard (`features/leaderboard/`)

### LeaderboardNotifier (`leaderboard_provider.dart` [LEAD-*])
- **Models:** `LeaderboardEntry` [LEAD-001] with `double` `score` getter, `beastModeUnlocked` field (leaderboard_entry.dart:20) and `withRank(int)` helper (:35); `LeaderboardState` [LEAD-002] (includes `selectedCategory`) with `copyWith()` (:32-39); `LeaderboardNotifier` [LEAD-003]; `LeaderboardCategory` enum (`speed`, `distance`, `score`). Public `leaderboardCategoryLabel(LeaderboardCategory)` maps to "Velocidad"/"Distancia"/"Puntaje" (leaderboard_provider.dart:10-19).
- **Scoring formula:** `(maxSpeedKmh * 0.25) + (totalDistanceM / 1000 * 0.25) + (totalElevationM * 0.20) + (prismaCount * 10 * 0.15) + (shardTotal * 0.15)` — distance normalized to km before weighting.
- `_fetchEntries()` (private) [LEAD-004] — calls `get_monthly_leaderboard(currentYearMonth)` RPC which aggregates live from `rides` + `user_prisma_collections`. Sorts by selected category.
- `setCategory(category)` — re-sorts entries by `maxSpeedKmh` (Velocidad), `totalDistanceM` (Distancia), or `score` (Puntaje), re-assigns ranks
- **leaderboardProvider** [LEAD-005] — `AsyncNotifierProvider<LeaderboardNotifier, LeaderboardState>`

### LeaderboardScreen
- Header ("Rankings" + month/year), `TabBar` toggling between **Velocidad**, **Distancia**, and **Puntaje**. Podium (top 3 vertical columns), ListView (remaining entries as `_LeaderboardRow`). Podium and rows display values based on the active category. Puntaje uses the composite score formula.
- **Podium edge layouts:** 1-entry → single golden column; 2-entry → silver + golden pair (leaderboard_screen.dart:164-179); 3+ → bronce/silver/golden standard.
- **Row subtitle composition:** each `_LeaderboardRow` composes its subtitle and trailing values per active category — e.g. in Velocidad rows the subtitle shows distance • prisma count while the trailing column shows speed + shards; in Distancia/Puntaje the roles swap (leaderboard_screen.dart:315-342).

## Settings (`features/settings/`)

### SettingsScreen
- **Visual Section:** Theme toggle (cycles auto/light/dark — Beast Mode is activated only by the tracking engine)
- **Privacy Section:** Route default visibility (cycles `only_me`/`friends`/`public`, persists to DB), **time obfuscation (fully wired)** — cycles 15/30/60 min and persists `time_obfuscation_minutes` via `updateProfile`. At **display time** `TimeObfuscation` is applied using the **ride/post author's** `timeObfuscationMinutes` setting: `ride_detail_sheet.dart` (non-owner view only) obfuscates the ride start time (ride_detail_sheet.dart:204-216) and `feed_screen.dart` obfuscates each item's `createdAt` (feed_screen.dart:266-276) — both with a deterministic per-ride/item seed (FNV-1a `stabilitySeed`). The author's profile is loaded via `friendProfileProvider`; when it cannot be loaded (or the user is viewing their own ride), the app falls back to `AppConstants.defaultTimeObfuscationMinutes` (30) / exact timestamps respectively (S-APP-002). Privacy zones (`PrivacyZonesScreen`)
- **Account Section:** Team assignment (placeholder), Sign Out → `/login`
- **Legal Section:** "Términos de uso" → pushes `EulaScreen`, "Política de privacidad" → pushes `PrivacyPolicyScreen`
- **Depuración Section:** Link to `DebugLogScreen` — reads `hakuy_debug.log`, supports copy-to-clipboard and clearing
- **Version Footer:** localized in `versionFooter` l10n key

### Legal Text Screen (`legal_text_screen.dart`)
Reusable widget for displaying static legal documents from assets. Accepts `title`, `assetPath`, and `errorMessage` parameters. Loads text via `rootBundle.loadString()`, displays in a themed scrollable `Scaffold` with AppBar and spinner during loading. Handles file read errors gracefully.

### EulaScreen (`eula_screen.dart`)
Thin `StatelessWidget` wrapper around `LegalTextScreen` with title "Términos de Uso", loading `assets/legal/eula.txt`. Platform-agnostic EULA covering Apple App Store and Google Play terms.

### PrivacyPolicyScreen (`privacy_policy_screen.dart`)
Thin `StatelessWidget` wrapper around `LegalTextScreen` with title "Política de Privacidad", loading `assets/legal/privacy_policy.txt`. Full Spanish privacy policy covering data collected, usage, storage, user rights, and contact info.

### Privacy Zones Screen (`privacy_zones_screen.dart` [PRIV-*])
- **PrivacyZonesScreen** [PRIV-008] — list of user-defined privacy zones (geofenced areas where trail data is redacted from public view)
- Each zone displayed as a card (`_PrivacyZoneCard` [PRIV-009]) with name, radius, and coordinates
- Swipe-to-refresh and pull-to-refresh support
- Empty state with explanation when no zones exist
- **Add Zone (screen `_addZone`):** `LocationPermissionService.ensureForegroundPermission()` → gets current location → dialog for name/radius → calls `privacyZoneProvider.notifier.addZone(name: name, latitude: lat, longitude: lng, radiusM: radius)`. **Radius is clamped to 1–5000 m** client-side and enforced by a DB CHECK (S-APP-005).
- **Delete Zone:** Delete icon per card → confirmation dialog → removes via `privacyZoneProvider`
- Uses `LocationPermissionService` (persistent "was prompted" flags) instead of inline permission checks

### Privacy Zone Provider (`providers/privacy_zone_provider.dart` [PRIV-*])
- **PrivacyZone** model — id, name, latitude, longitude, radiusM, isActive (separate `double` fields, no LatLng type). Annotations `[PRIV-001]` and `[PRIV-002]` are in the provider file (`privacy_zone_provider.dart`), not on the model.
- **PrivacyZoneState** — not a separate class; `AsyncNotifier<List<PrivacyZone>>` uses `AsyncValue` for loading/error/data
- **PrivacyZoneNotifier** [PRIV-003]:
  - `fetchZones()` [PRIV-004] — loads user's zones from `privacy_zones` table (filtered by `user_id`)
   - `addZone({required name, required latitude, required longitude, radiusM = 100.0})` [PRIV-005] — inserts a new zone with WKT point format
   - `deleteZone(String id)` [PRIV-006] — deletes a zone by id (with user_id guard)
- **privacyZoneProvider** [PRIV-007] — `AsyncNotifierProvider<PrivacyZoneNotifier, List<PrivacyZone>>`

## Minigames (`features/minigames/`)

Removed. The minigames feature has been deprecated.
