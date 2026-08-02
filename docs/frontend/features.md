# Juega! — Feature Layers

> **Last Updated:** 2026-07-15 (6 commits: error explanations, tile retry, route editor redesign, avatar cache-busting, EWKB parsing)

## Authentication (`features/auth/`)

**Config:** OTP cooldown durations and rate-limit thresholds are in `lib/core/config/app_config.dart` (`AppConfig`).

### AuthNotifier (`auth_provider.dart` [AUTH-*])
- **AuthState** [AUTH-001] — `user` and `isAuthenticated` getter. `loading` and `error` states come from the `AsyncValue` wrapper provided by `AsyncNotifier`.
- **AuthNotifier** [AUTH-002] — constructor loads `SupabaseConfig.currentUser`, listens to `onAuthStateChange`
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
- **SplashScreen** — 2200ms branded animation (`_DiamondPainter`), then navigation logic (no user → `/login`, user + onboarding_complete → `/map`, else → `/onboarding`)
- **LoginScreen** — Email + Password form with validators. On signup: calls `sendOtp(email)` then pushes `OtpVerificationScreen` via `Navigator.push(MaterialPageRoute(...))` with email+password as constructor parameters (not a GoRouter route). Has a "¿Olvidaste tu contraseña?" link that navigates to `/forgot-password`.
- **OtpVerificationScreen** (`verify_email_screen.dart`) — 6-digit OTP entry with auto-submit on 6 digits. Pushed via `Navigator.push` from LoginScreen (not a GoRouter route). Uses `AnimationController` for a 120s resend cooldown (starts on screen init, tracks real time since OTP was sent). Calls `verifyOtp(email, token, password)` which verifies the code, sets the password, and creates the session. Cooldown/block messages are dynamic (rendered by build with live countdown, auto-disappear). Error messages via `_error` (red) only for non-cooldown errors — all failed OTP verifications show "El codigo es erróneo." "Reenviar codigo" button: pressed during 120s cooldown → reveals `_hasPressedResend` countdown message (no API call); pressed after cooldown → `resendOtp()` + cooldown reset. Client-side rate-limit: 5 wrong OTPs → 5min block (Timer-based, persistent via SharedPreferences, live countdown). "Volver al inicio de sesion" signs out. On success → navigates to onboarding or map.
- **ForgotPasswordScreen** (`forgot_password_screen.dart`) — Email form to request a password reset link. Calls `AuthNotifier.resetPasswordForEmail()` → Supabase sends recovery email via Purelymail SMTP. On success shows check icon + "Link enviado" message with snackbar feedback. Error handled via inline error text. "Volver al inicio de sesion" button pops back. Wired as a public GoRouter route at `/forgot-password`.
- **ResetPasswordScreen** (`reset_password_screen.dart`) — New password + confirm password form (min 6 chars). Called after user clicks recovery link from email. Calls `AuthNotifier.updatePassword()` → Supabase updates password. On success shows check icon + "Continuar" button navigating to `/map`. Wired as a public GoRouter route at `/reset-password`.
- **OnboardingScreen** — 4-step PageView: activity type, theme preference, privacy default (`['always_private', 'ask_every_time', 'public']` — 3 distinct values, not boolean), time obfuscation. On finish → `updateProfile({onboarding_complete: true})` → `/map`

## Profile (`features/profile/`)

### ProfileNotifier (`profile_provider.dart` [PROF-*])
- **RideStats** [PROF-001] — aggregated ride statistics (totalRides, totalDistanceM)
- **ProfileScreenData** [PROF-002] — profile, rideStats, rides fields (loading/error come from `AsyncValue` wrapper)
- **ProfileNotifier** [PROF-003]
 - `_fetchProfile()` (private) [PROF-004] — `SELECT * FROM profiles WHERE id = user.id`
- `applyShardTotal(total)` [PROF-005] — [S-CQ-009] applies the authoritative `new_total` returned by the `collect_prisma` RPC with max-convergence (monotonic, never decreases). Queues the total while loading/error and replays it exactly once on the next successful build, avoiding a full DB re-fetch.
- `updateProfile(updates)` [PROF-006] — `UPDATE profiles ...` then merges locally. Returns `Future<bool>` and performs the DB write even when the provider state is still loading, preventing silent no-ops.
- `fetchRideStats()` [PROF-007] — aggregates `rides` for the current user (count, distance) and fetches recent ride list (20 max)
- `deleteRide(rideId)` [PROF-008] — deletes ride and its feed entry, refreshes list
- `updateRideMetadata(rideId, name, desc)` [PROF-009] — updates ride name/description
- `uploadAvatar(fileName, bytes)` [PROF-010] — upload to `avatars` bucket, update `profiles.avatar_url`. Appends `?t=<timestamp>` cache-busting parameter to avatar URLs so `CachedNetworkImageProvider` re-downloads after changes. Replaced `AsyncValue.guard` with try/catch/rethrow for proper error visibility.
- **profileProvider** [PROF-011] — `AsyncNotifierProvider<ProfileNotifier, ProfileScreenData>`

### Planned Routes (`providers/planned_route_provider.dart`)
- **RoutePoint** — lat/lng pair for a single route waypoint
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
  - **Save dialog:** Custom full-width `Dialog` (92% screen width, clamped 340–520px) replacing the previous `JuegaAlertDialog`. Shows route distance (`PlannedRoute.calculateTotalDistanceKm`), estimated time based on selected speed, and a horizontal `PageView` speed picker (1–80 km/h, default 15). The speed selector uses an opacity ladder (selected bold 1.0, adjacent 0.8, further 0.6, rest 0.3) with font size cascade (24→19→17→15) and a red glow `Shadow` effect on the selected item.
  - **Create mode:** map centers on the user's cached/GPS position, then follows live GPS updates.
  - **Edit mode:** map centers on the route's first waypoint (`_loadExisting()`), ignoring GPS/cached position movements. A floating `my_location` button in the bottom-left corner allows recentering on the user's GPS position at any time (visible in both modes when `_userPosition` is available).

### Widgets
- **RideDetailSheet** (`lib/features/profile/widgets/ride_detail_sheet.dart`) — modal dialog showing ride details (route info, photos, stats, embedded `RideRoutePreview` mini-map). Supports owner edit/delete actions via `showRideDetail(context, ref, rideId, isOwner:)`.
- **RideRoutePreview** (`lib/features/social/widgets/ride_route_preview.dart`) — reusable `FlutterMap` widget that renders a ride's route geometry from the `rides` table (`route` column, parsed via `parseLineStringGeography`). Used in both `RideDetailSheet` and `FeedScreen` cards.
- **RideStatsDisplay** (`ride_detail_sheet.dart`) — reusable stats grid showing distance, duration, avg/max speed, elevation, beast mode
- **RideListTile** (`lib/features/profile/widgets/ride_list_tile.dart`) — list tile for a ride in the user's ride history
- **PlannedRouteListTile** (`lib/features/profile/widgets/planned_route_list_tile.dart`) — styled list tile showing planned route summary (name, point count, distance in km via `PlannedRoute.calculateTotalDistanceKm`, date) with delete icon and chevron. Fade-in animation. Used in ProfileScreen's "Rutas creadas" section.

## Tracking (`features/tracking/`)

See `docs/architecture/flows.md` for detailed flow diagrams.

### Data Models
- **TrackPoint** (`lib/shared/models/track_point.dart` [TRACK-001]) — Immutable GPS point with latitude, longitude, altitude, speedKmh, slopePct, intensity, timestamp. Has `toJson()`/`fromJson()` for Supabase serialization.

### Tracking Engine (`engine/tracking_engine.dart` [TRACK-*])
- **Internal models:** `SpeedEntry` [TRACK-002] (timestamped speed for 5s rolling window, public model in `lib/shared/models/speed_entry.dart`), `RideSummary` [TRACK-003] (completed ride in-memory model), `TrackingStatus` enum [TRACK-004] (idle/active/paused)
- **TrackingState** [TRACK-005] — `status` (idle/active/paused), `points`, `currentSpeedKmh`, `currentSlopePct`, `currentIntensity`, `distanceMeters`, `currentAltitude`, `elapsed`, `beastModeActive`, `lastRide`
- **TrackingNotifier** [TRACK-006] methods:
  - [TRACK-007] — retired (previously a tracking state property, no longer in use)
  - `startTracking()` [TRACK-008] — Permissions → GPS stream via `Geolocator` (Android) or native `IosLocationService` (iOS) + barometer stream → 1s elapsed timer. On iOS, `IosLocationService.start()` initiates native CLLocationManager; a periodic poller (`_processNativePositions()`) drains buffered positions and feeds them through the same Kalman pipeline.
  - `_onPosition` [TRACK-009] — Callback invoked on each GPS position update; feeds data through the Kalman filter pipeline and updates tracking state (speed, altitude, slope, intensity).
  - `_processRawPosition(latitude, longitude, speedMs, accuracy, timestamp)` — Central processing method (5 params, no separate altitude arg — altitude is read from `_currentAltitude` instance field updated by barometer). Kalman filter (lat/lng), 5-second speed smoothing, slope from barometer, intensity score, Beast Mode detection, Haversine distance accumulation. Both geolocator and native iOS positions feed into this method.
  - `_processNativePositions()` [TRACK-028] — Periodically polls `IosLocationService.getPositions()` and delegates each to `_processRawPosition()`. Drains the complete native buffer on tracking stop.
  - `pauseTracking()` / `resumeTracking()` [TRACK-010] — Status toggling with accumulated elapsed tracking
  - `stopTracking()` [TRACK-011] — Cancel streams, compute RideSummary, clear prefs
  - `_insertAllSegments(rideId, points)` [TRACK-012] — batch inserts trail_segments in groups of 20 with WKT encoding
  - `makeRidePublic(...)` [TRACK-013] — Insert ride + trail_segments + social feed entry + photos
  - `saveRidePrivate(...)` [TRACK-014] — Same as publish but `is_public = false`
  - `discardRide()` [TRACK-015] — Clear lastRide without saving
  - `_uploadRidePhotos(...)` [TRACK-016] — HEIC conversion via `image` package, resize to 1920px max dimension, upload to ride_photos bucket
  - `_cleanupRide(rideId, photoPaths)` [TRACK-017] — rollback helper on publish/save failure
  - `hasActiveRide()` [TRACK-018] — Static check if a tracking session was in progress (used for crash recovery across app restarts)
  - `updateBeastThresholds(speedKmh, slopePct)` [TRACK-019] — Dynamically adjusts Beast Mode activation thresholds (future integration with leaderboard)
  - `_pressureToAltitude(pressureHpa)` [TRACK-020] — converts barometric pressure (hPa) to altitude via barometric formula
  - `formatDistance(meters)` / `formatDuration(duration)` [TRACK-021] — Static formatters: distance (≥1000m → X.XX km, else X m), duration (H:MM:SS or MM:SS)

### Screens
- **TrackingScreen** (`screens/tracking_screen.dart` [TRACK-023]) — Full-screen HUD: altitude + elapsed top bar, speedometer with `flutter_animate` shimmer, cockpit card (distance, slope, intensity meter), error banner with retry, stop button ("FINALIZAR RUTA"). Auto-start guard prevents restart on back-nav.
  - `_stop()` [TRACK-025] — stops tracking, navigates to `/ride-summary` (if lastRide exists) or pops to map
  - `_retrySave()` [TRACK-026] — retries stopTracking after a previous error
- **RideSummaryScreen** (`screens/ride_summary_screen.dart` [TRACK-027]) — Post-ride summary with name/description fields, photo picker, stats grid, error banner, three actions (Publicar, Guardar para mí, Descartar)

### Providers
- `trackingProvider` [TRACK-022] — `AsyncNotifierProvider<TrackingNotifier, TrackingState>`
- `pendingRecoveryRideIdProvider` [TRACK-024] — `StateProvider<String?>` holds a ride ID if the previous session crashed mid-ride. On mount, `MapScreen._checkRecovery()` [MAPS-022] shows a dialog offering to continue or discard.

## Map (`features/map/`)

### Map Data Provider (`map_data_provider.dart` [MAPD-*])
- **Shared utilities:** `parseGeography(raw)` [MAPD-001] — decodes PostGIS geography columns from GeoJSON or EWKB hex. `parseLineStringGeography(raw)` [MAPD-001B] — decodes PostGIS LINESTRING columns from both GeoJSON (`{"type":"LineString","coordinates":[[lng,lat],...]}`) and EWKB hex strings (`0101000020E6100000...`), with safety guards for null, empty, odd-length hex, and suspicious point counts (>100k).
- **Shared models:** `PitStop` [MAPD-002], `PrismaItem` [MAPD-003], `PrismaCooldown` [MAPD-004], `PublicTrailSegment` [MAPD-005], `MapDataState` [MAPD-006]
  - `MapDataState.copyWith()` [MAPD-007]
  - `MapDataState.isPrismaOnCooldown(prismaId)` [MAPD-008] — true if prisma has active (non-expired) cooldown
  - `MapDataState.getPrismaCooldown(prismaId)` [MAPD-009] — returns cooldown entry or null
- **MapDataNotifier** [MAPD-010]:
  - `build()` [MAPD-011] — loads pit stops eagerly; prismas and trails deferred to GPS stream
  - `_fetchPitStops()` [MAPD-012] — queries active pit stops from Supabase
  - `refreshPrismasIfNeeded(pos, seed)` [MAPD-013B] — regenerates prismas locally via `PrismaGenerator` when user moves >=RADIUS/2 from last position
  - `refreshPublicTrailsIfNeeded()` [MAPD-013C] — loads public trails once on first GPS fix
  - `_fetchPrismaCooldowns()` [MAPD-014] — loads user's collection history from `user_prisma_collections`
  - `fetchCooldowns()` — public wrapper for `_fetchPrismaCooldowns`
  - `_fetchPublicTrails()` [MAPD-015] — loads public trail segments from `public_trails` view
   - `collectPrisma(prismaId, shardValue, respawnHours, {rarity = 'bronce'})` [MAPD-016] — optimistic UI → upsert `user_prisma_collections` → RPC increment → revert on failure
- **mapDataProvider** [MAPD-017] — `AsyncNotifierProvider<MapDataNotifier, MapDataState>`

### Map Screen (`map_screen.dart` [MAPS-*])
- **MapScreen** [MAPS-001], `_MapScreenState` [MAPS-002]
- **Basemap:** Self-hosted vector tiles via `VectorTileLayer` (`vector_map_tiles`) using `RetryVectorTileProvider` wrapping `NetworkVectorTileProvider` pointed at `https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt`. The retry provider adds 3 retries at 1s intervals per tile, then a 5min cooldown before attempting the tile again. Uses `ProtomapsThemes.darkV4()` / `lightV4()` for styling. Theme keyed to `ref.watch(themeProvider)` via `ValueKey` so tiles re-render on dark/light toggle. Max zoom 15 (data limit) with `maximumZoom: 19` for on-device scaling.
- **Core methods:**
  - `_initializeLocation()` [MAPS-003B] — serialized location initialization: loads cached position first, then requests GPS permission and gets a fix, finally calls `_generatePrismasIfReady()` as a catch-all to guarantee prismas appear once both a position and the daily seed are available.
  - `_generatePrismasIfReady()` [MAPS-003C] — awaits the daily seed (if still loading) and calls `refreshPrismasIfNeeded` with the current `_gpsPosition`. Designed as the reliable final path so prismas appear regardless of the order in which position and seed become ready.
  - `_initLocation()` [MAPS-003] — requests GPS permission via `LocationPermissionService.ensureForegroundPermission()`, gets a one-shot GPS fix, and starts the position stream.
  - `_handleStartTracking()` [MAPS-004] — gates navigation to `/tracking` behind background location permission. Checks current permission level, upgrades to "Always" if needed, shows dialogs with "Go to Settings" if denied (`_showLocationDeniedDialog`, `_showBackgroundUpgradeDialog`).
  - `_getCurrentPosition()` [MAPS-005] — seeds initial map position
  - `_startPositionStream()` [MAPS-006] — GPS subscription, triggers radius-based prisma refresh + proximity checks
  - `_checkProximity(LatLng)` [MAPS-007] — iterates visible prismas within `prismaCollectRadiusMeters` (50m) [CONST-006C]
  - `_triggerPrismaCollect(id, shardValue, respawnHours)` [MAPS-008] — persists collection, plays coin-flip animation
  - `_prismaDisplayName(rarity)` [MAPS-009] — maps rarity to Spanish display name
  - `_showPrismaSheet(prisma)` [MAPS-010] — bottom sheet with prisma details and cooldown
  - `_onMapEvent(mapEvent)` [MAPS-011] — disables follow-user mode on manual pan
  - `_showPitStopSheet(pitStop)` [MAPS-012] — pit-stop details in bottom sheet
  - `_buildPublicTrailPolylines()` [MAPS-013] — groups trail segments by ride_id
  - `_checkRecovery()` [MAPS-022] — on mount, offers to continue/discard crashed session
- **Key inline widgets:** `_ShardCounter` [MAPS-014], `_MapControlPill` [MAPS-015], `_FloatingMapButton` [MAPS-016], `_StartStopButton` [MAPS-017], `_UserDot` [MAPS-018], `_PitStopMarker` [MAPS-019], `_PrismaMarker` [MAPS-020], `_TrailLayer` [MAPS-021]

### Trail Painter (`painters/trail_painter.dart`)
`ThanosaTrailPainter` extends `CustomPainter`:
- Dynamic buffer (speed × 15.0, clamped 100–800m)
- Age ratio computed per point → pixel size lerp(14px→2px), quadratic opacity dropoff, color lerp by intensity, jitter scatter, offscreen culling, Beast glow via `MaskFilter.blur`
- Draws rounded squares with 15% corner radius

## Social Feed & Community (`features/social/`)

The social feature encompasses three tabs: **Feed** (activity stream), **Amigos** (friends management), and **Equipos** (groups). The `FeedScreen` now uses a `TabBar` with a `TabBarView` hosting these three panes.

### SocialFeedNotifier (`social_feed_provider.dart` [FEED-*])
- **FeedItem** model [FEED-001] — `id`, `userId`, `displayName`, `avatarUrl`, `type`, `payload`, `isPublic`, `createdAt`. Derived: `actionText`, `emoji`, `accentColor`.
- **SocialFeedState** [FEED-002] — items list, hasMore, lastFetchedAt (loading/error states come from the `AsyncValue` wrapper)
- **SocialFeedNotifier** [FEED-003]:
   - `build()` — initial fetch via `_fetchPage()` on notifier creation; queries `social_feed` joined with `profiles`, ordered by `created_at DESC`, paginated (20 per page), filtered to `is_public = true`. [FEED-004]
   - `loadMore()` [FEED-005] — compound cursor pagination (timestamp + id)
   - `refresh()` — re-fetches the first page (used by pull-to-refresh)
   - `insertRideFeedEvent()` [FEED-006] — writes `ride_complete` type with `ride_id`, `distance_m`, `duration_s`
- (FEED-007 retired, do not reuse)
- **socialFeedProvider** [FEED-008] — `AsyncNotifierProvider<SocialFeedNotifier, SocialFeedState>`
- **FeedScreen (ConsumerStatefulWidget)** — Contains a `TabController` with 3 tabs:
  - **Feed tab** (`_FeedContent`): `CustomScrollView` with `SliverList` of `_FeedCard` widgets (same feed logic as before)
  - **Amigos tab** (`FriendsTab`): friends list, requests, search, blocked users
  - **Equipos tab** (`GroupsTab`): groups list, creation flow, invites
  - `_formatTimeAgo(timestamp)` [FEED-009] — renders relative time ("hace X min", "hace X h")
  - `ride_complete` cards are tappable → opens `RideDetailSheet` for the ride
  - **Badges:** The Amigos tab shows a red badge counting pending received friend requests + group invites. The `MainShell` nav bar also shows a badge on the Feed icon when the user is on a different tab and has pending requests/invites.
  - The `accentColor` getter maps `ride_complete` → `JuegaColors.lightAccent`, `prisma_earned` → rarity-based colors (`feedAccentCommon`, `feedAccentRare`, `feedAccentEpic`, `prismaLegendary`).

### Social Models (`lib/shared/models/` [SOC-001])
- `FriendshipStatus` enum: `pending`, `accepted`, `blocked`
- `GroupRole` enum: `member`, `group_admin`, `co_admin`
- `Friend` — friendshipId, userId, username, avatarUrl, status
- `Friendship` — id, requesterId, addresseeId, status, createdAt
- `VGroup` — id, name, description, coverUrl, createdByUserId, myRole, createdAt, updatedAt
- `GroupMember` — id, groupId, userId, role, status, username, avatarUrl, joinedAt
- `UserSearchResult` — id, username, avatarUrl, friendshipStatus, friendshipRequesterId (for user discovery)
- `FriendRequest` — type (received/sent), friendshipId, userId, username, avatarUrl, createdAt
- `GroupInvite` — membershipId, groupId, role, groupName

### Friends & Groups Provider (`providers/friends_groups_provider.dart` [SOC-PRV-*])
- **FriendsGroupsState** [SOC-PRV-001] — friends list, friendRequests, groupInvites, myGroups, blockedUsers, lastFetchedAt. `loading`/`error` states come from `AsyncValue` wrapper.
- **FriendsGroupsNotifier** [SOC-PRV-002]:
  - `build()` — eagerly loads friends, requests, groups, blocked users, and group invites on first access
  - `refreshAll()` — full refresh of all data including blocked users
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
- `searchUsers(query)` — queries `user_search_view` with `ilike`, returns `UserSearchResult` list with friendship status
- `getFriends()` — lists accepted friendships for current user
- `getFriendRequests()` — both received and sent pending requests with profile joins
- `getFriendshipStatus(userId)`, `getFriendshipIdForUser(userId)` — helper queries
- `getBlockedUsers()`, `getBlockStatus(userId)`, `blockUser(userId)`, `unblockUser(userId)`
- `createTeam(name, description?, coverUrl?)` — calls `create_group_atomic()` RPC which atomically inserts `groups` row + `group_members` row
- `getGroup(groupId)`, `getMyGroups()`, `updateGroup(groupId, patch)`
- `getGroupMembers(groupId)` — calls `get_group_members()` SECURITY DEFINER RPC (with profile join, ordered by role then join date)
- `getGroupInvites()` — queries `group_members` with status `invited` and `groups` join for group name
- `inviteMember(groupId, userId)` — calls `invite_member()` SECURITY DEFINER RPC
- `kickMember(groupId, userId)` — calls `kick_member()` SECURITY DEFINER RPC
- `leaveTeam(groupId)` — calls `leave_group()` SECURITY DEFINER RPC
- `transferAdmin(groupId, newAdminId)` — calls `transfer_admin()` SECURITY DEFINER RPC
- `setMemberRole(groupId, userId, role)` — calls `set_member_role()` SECURITY DEFINER RPC
- `joinGroup(groupId)` — inserts caller as `member` into `group_members` (used for direct join flows)
- `getUserGroupCount()` — returns count of groups where caller is `group_admin`
- `getUserProfile(userId)` — reads display_name + avatar_url from profiles
- `getFriendshipDetail(userId)` — returns full Friendship object for a given user
- `sendFriendRequest(userId)` — inserts pending friendship row
- `acceptFriendRequest(friendshipId)` — updates friendship status to `accepted`
- `declineFriendRequest(friendshipId)` — deletes the friendship row
- `removeFriend(friendshipId)` — deletes the friendship row (used by FriendsTab, PublicProfileScreen)

### Social Screens
- **FriendsTab** (`screens/friends_tab.dart`) — friends list with friend requests badge, search bar, and 3 action tiles (Buscar, Solicitudes with badge count, Bloqueados) navigating to `SearchScreen`, `RequestsScreen`, `BlockedUsersScreen`
- **GroupsTab** (`screens/groups_tab.dart`) — groups list with group cards and create group FAB. Empty state when no groups. Group invites are managed from the RequestsScreen (navigated via FriendsTab → Solicitudes).
- **GroupDetailScreen** (`screens/group_detail_screen.dart`) — group info, member list with role badges ("Admin", "Co-Admin", "Invitado"), admin controls (invite, kick, promote/demote, transfer admin, leave group). Shows member count at top. Uses `InviteScreen` for member invitations
- **CreateGroupScreen** (`screens/create_group_screen.dart`) — Scaffold with name and description TextField form, create button. Navigates back on success.
- **InviteScreen** (`screens/invite_screen.dart`) — user search with 300ms debounce, multi-select checkboxes, "Invita (N)" button. Filters out existing members. Calls `invite_member()` SECURITY DEFINER RPC for each selected user
- **SearchScreen** (`screens/search_screen.dart`) — user search with 300ms debounce, `TextField`, results as `_SearchResultTile` with add friend / pending / friends / blocked state buttons
- **RequestsScreen** (`screens/requests_screen.dart`) — 3-tab layout: "Recibidas" (received friend requests with accept/decline), "Enviadas" (sent friend requests with cancel), "Invitaciones" (group invites with accept/decline). Recibidas and Invitaciones tabs show a badge counter when items exist. Calls `refreshAll()` on init to ensure up-to-date data
- **BlockedUsersScreen** (`screens/blocked_users_screen.dart`) — list of blocked users with unblock button
- **PublicProfileScreen** (`screens/public_profile_screen.dart`) — public view of another user's profile (display name, avatar, friend action button)

## Leaderboard (`features/leaderboard/`)

### LeaderboardNotifier (`leaderboard_provider.dart` [LEAD-*])
- **Models:** `LeaderboardEntry` [LEAD-001] with `double` `score` getter, `LeaderboardState` [LEAD-002] (includes `selectedCategory`), `LeaderboardNotifier` [LEAD-003], `LeaderboardCategory` enum (`speed`, `distance`, `score`)
- **Scoring formula:** `(maxSpeedKmh * 0.25) + (totalDistanceM / 1000 * 0.25) + (totalElevationM * 0.20) + (prismaCount * 10 * 0.15) + (shardTotal * 0.15)` — distance normalized to km before weighting.
- `_fetchEntries()` (private) [LEAD-004] — calls `get_monthly_leaderboard(currentYearMonth)` RPC which aggregates live from `rides` + `user_prisma_collections`. Sorts by selected category.
- `setCategory(category)` — re-sorts entries by `maxSpeedKmh` (Velocidad), `totalDistanceM` (Distancia), or `score` (Puntaje), re-assigns ranks
- **leaderboardProvider** [LEAD-005] — `AsyncNotifierProvider<LeaderboardNotifier, LeaderboardState>`

### LeaderboardScreen
- Header ("Rankings" + month/year), `TabBar` toggling between **Velocidad**, **Distancia**, and **Puntaje**. Podium (top 3 vertical columns), ListView (remaining entries as `_LeaderboardRow`). Podium and rows display values based on the active category. Puntaje uses the composite score formula.

## Settings (`features/settings/`)

### SettingsScreen
- **Visual Section:** Theme toggle (cycles auto/light/dark — Beast Mode is activated only by the tracking engine)
- **Privacy Section:** Route public default (cycles `always_private`/`ask_every_time`/`public`, persists to DB), time obfuscation (placeholder — no-op `onTap`), privacy zones (`PrivacyZonesScreen`)
- **Account Section:** Team assignment (placeholder), Sign Out → `/login`
- **Legal Section:** "Términos de uso" → pushes `EulaScreen`, "Política de privacidad" → pushes `PrivacyPolicyScreen`
- **Depuración Section:** Link to `DebugLogScreen` — reads `juega_debug.log`, supports copy-to-clipboard and clearing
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
- **Add Zone (screen `_addZone`):** `LocationPermissionService.ensureForegroundPermission()` → gets current location → dialog for name/radius → calls `privacyZoneProvider.notifier.addZone(name: name, latitude: lat, longitude: lng, radiusM: radius)`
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
