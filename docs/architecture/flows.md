# Hakuy — Data Flows

**Last Updated:** 2026-12-10 (AlleyCat entry/l10n + checkpoint photo URL handling)

## Authentication Flow

```
User → SplashScreen (2200ms) → isUserAuthenticated(SupabaseConfig.currentUser)? [OPT-002]
    → false (null user, OR unconfirmed-email user) → signOut() → LoginScreen (splash_screen.dart:59-75)
    → Sign In    → signOut() (defensive clear) → AuthNotifier.signInWithEmail → Supabase Auth
                    → routeAfterAuth → onboarding? → OnboardingScreen → MapScreen
                    → routeAfterAuth → done → MapScreen (Main Shell)
    → Sign Up    → AuthNotifier.sendOtp(email) → Supabase sends 6-digit OTP via email
                    → OtpVerificationScreen (enter code, auto-submit on 6 digits)
                    → AuthNotifier.verifyOtp(email, token, password) → Supabase verifies OTP
                    → updateUser(password) → session created → onboarding? → OnboardingScreen
    → user exists → onboarding_complete?
                      → false → OnboardingScreen (4-step wizard) → UPDATE profiles → MapScreen
                        → true → check TrackingNotifier.hasActiveRide()
                                 → recovery? → alleycat_active_run probe [ALLC-036]
                                                → open event run → 'recovery_event' (auto-continue)
                                                → closed event run, not all stations → abandon + clear
                                                → else → 'recovery' or 'recovery_paused'
                                                                 → MapScreen (Main Shell)
```

**Note:** The recovery check (`hasActiveRide()`) only runs in `SplashScreen._navigate()`. If a user signs in after a crash (rather than cold-starting the app), recovery is NOT triggered. The `isUserAuthenticated()` utility is defined in `lib/core/utils/auth_check.dart` [OPT-002].

**Note:** The GoRouter redirect guard (`lib/core/utils/auth_check.dart` — `isUserAuthenticated()`) additionally checks `user.emailConfirmedAt != null`. A session with `User` object alone is insufficient — the email must be confirmed (or OTP-verified) to access auth-only routes, **except OAuth users** (Google/Apple): Supabase does not set `emailConfirmedAt` for OAuth providers, so any identity with `provider != 'email'` passes the gate without it (auth_check.dart:8-15).

### OTP Verification Flow (Detailed)

```
Register:
  1. LoginScreen (signup mode) → AuthNotifier.sendOtp(email)
     → calls Supabase.auth.signInWithOtp(email: email, shouldCreateUser: true)
     → creates auth user if new (triggers handle_new_user → INSERT profiles)
     → sends 6-digit OTP via Purelymail SMTP (hakuyverif@qallariy.lat)
     → NO session created yet (user is NOT authenticated)
     → client-side 120s resend cooldown starts (AnimationController)
  2. Push OtpVerificationScreen via `Navigator.push(MaterialPageRoute(...))`
     with email+password as constructor parameters (not a GoRouter route)
     → initState: AnimationController (120s), _loadRateLimit(), _startCooldown()
     → 120s countdown runs silently in background (no UI shown yet)
  3. User enters 6-digit code (auto-submits on 6 digits)
     → AuthNotifier.verifyOtp(email, token, password):
       a. Supabase.auth.verifyOTP(email, token, type: OtpType.email) → creates session
       b. Supabase.auth.updateUser(UserAttributes(password: password)) → sets password
       c. Update auth state with user → user is now authenticated
  4. routeAfterAuth: check profiles.onboarding_complete → /onboarding or /map

Errors during verify:
  - Server rate-limit (429): _blockedUntilEpochMs set, 5min Timer-based cooldown starts
  - Wrong OTP: _registerFailedAttempt() increments counter, at 5 → block (5min)
  - _error is ONLY set for non-cooldown errors: all others show "El codigo es erróneo."
  - Cooldown/block messages are DYNAMIC (rendered by build, tick in real time, auto-disappear)

Resend:
  - Button enabled unless blocked, OR a resend is already in flight
  - If pressed during 120s cooldown → _hasPressedResend = true → build shows
    "Limite de envio alcanzado. Espera MM:SS e intenta de nuevo." (dynamic, live countdown)
  - If pressed after 120s → AuthNotifier.resendOtp(email) → signInWithOtp(...) → resets cooldown
  - Server rate-limit on resend: same 5min block setup (Timer-based, live countdown)

Rate-limit state (client-side, SharedPreferences, keys hashed with SHA-256 of the email — S-APP-004):
  - _maxAttempts = 5 (otpRateLimitMaxAttempts, per email, persistent across screen loads)
  - _cooldownSeconds = 300 (otpRateLimitCooldownSec, — "Demasiados intentos" message)
  - After 5 wrong OTPs → blocked for 5 minutes → build shows
    "Demasiados intentos. Intenta de nuevo en MM:SS." (dynamic, live countdown in orange)
```

### Password Reset Flow

```
LoginScreen "¿Olvidaste tu contraseña?" → /forgot-password
  → ForgotPasswordScreen: email form → AuthNotifier.resetPasswordForEmail(email)
    → Supabase sends recovery email via Purelymail SMTP (hakuyverif@qallariy.lat)
    → Success: check icon + "Link enviado" snackbar
    → Error: inline error text
User clicks recovery link in email → /reset-password (type=recovery, GoTrue auto-handles)
  → ResetPasswordScreen: new password + confirm form (min 6 chars)
    → AuthNotifier.updatePassword(newPassword) → Supabase updates password
    → Success: check icon + "Continuar" button → context.go(Routes.map)
    → Error: inline error text
```

**Note:** The recovery link flow is handled entirely by Supabase GoTrue — the link contains a type=recovery token that sets up a temporary session. `ResetPasswordScreen` only needs to call `updatePassword()`.

### Crash Recovery
If the app is killed mid-ride (native iOS kill, crash, force-close):
1. `TrackingNotifier.startTracking()` writes `tracking_in_progress = true`, `trackingStartedAt`, and `tracking_was_paused` to **`TrackingSecureStore` (flutter_secure_storage)** — encrypted, not plaintext SharedPreferences (S-APP-008, [TRACK-030]). The GPS point buffer is also persisted to a JSON file (`TrackingPointStore`, write-ahead log on every emit).
2. On next launch, `SplashScreen._navigate()` calls `TrackingNotifier.hasActiveRide()` to check the flag
3. If an active ride is found, `SplashScreen._handleEventRide()` calls the `alleycat_active_run()` probe [ALLC-036] (own active run joined to its event window; NULL on any failure, so a flaky network never loses the ride):
   - **Open event run** → sets `'recovery_event'`. An AlleyCat timer must always auto-continue: no prompt, and `MapScreen._autoResumeEventRide()` calls `startTracking()` to hydrate the persisted points while the rider stays on the home map.
   - **Closed event run, not every station reached** (`all_visited = false`) → the run is abandoned via `alleycat_abandon` (visited stations kept) and the local ride is cleared.
   - **Otherwise** → sets `'recovery'` (or `'recovery_paused'` if `TrackingSecureStore.wasPaused()` — S-TRK-013).
4. `MapScreen._checkRecovery()` [MAPS-022] shows the Continue/Discard dialog for `'recovery'`/`'recovery_paused'`; `'recovery_event'` bypasses it. The paused variant shows a different dialog title and message.
5. Continue navigates to `/tracking`; `startTracking()` calls `_hydrateFromRecovery()` to load the persisted points **before** the iOS native buffer clear (S-TRK-001). The event auto-resume path reuses the same hydration without navigating.
6. Discard clears the secure-store flags; `TrackingNotifier.stopTracking()` clears them too. `discardRide()` clears `lastRide` from in-memory state AND calls `TrackingSecureStore.clearAll()` + `TrackingPointStore.clearPoints()` (tracking_engine.dart:948-956). The map's Discard button in the recovery dialog performs the same two clears directly (map_screen.dart:142-143).
7. [ALLC-036] While the rally surface is open, `AlleyCatMapMode._exitAfterEventEnd()` abandons the run when the event closes before every station was reached (visited stations kept; ride discarded) instead of leaving it `active` forever.

**Known gap:** the recovery check only runs on cold start (`SplashScreen._navigate()`). A fresh sign-in after a crash does not trigger recovery.

## Tracking Flow

```
User taps Start → MapScreen._handleStartTracking() → LocationPermissionService.ensureBackgroundPermission()
  → TrackingScreen.initState → if status == idle → trackingProvider.notifier.startTracking()
    → TrackingNotifier:
        1. Permissions (LocationPermissionService)
        2. Platform-specific GPS:
           - Android: Geolocator.getPositionStream(bestForNavigation, distanceFilter: 5m)
           - iOS: IosLocationService.start() → native CLLocationManager (bestForNavigation, background updates)
                   → Periodic poller drains buffered positions via IosLocationService.getPositions()
        3. Barometer stream (barometerEventStream, non-fatal if unavailable)
        4. Timer (1s tick for elapsed)

    Per position (_processRawPosition):
        1. 4-state constant-velocity Kalman filter (lat/lng + velocity, Q=3, R=10) — live display only; TrackPoint stores RAW GPS (S-TRK-005)
        2. Speed smoothing (5s rolling window average; negative/implausible GPS speed → delta-distance/delta-time fallback, S-TRK-003)
        3. Slope from barometer (dh/dx * 100)
        4. Intensity = speedNorm*0.6 + slopeNorm*0.4
        5. Beast Mode detection → ThemeNotifier.setBeastMode()
        6. Haversine distance accumulation
        7. Append TrackPoint, emit new TrackingState
        (Positions while paused are dropped — distance does not accumulate, S-TRK-002)

    Pause: status → paused, accumulate elapsed, CANCEL GPS/barometer/timer streams (S-TRK-010)
    Resume: status → active, restart streams
    Stop: cancel streams, drain remaining native iOS positions via atomic stopAndGetPositions()
          (S-TRK-014), compute RideSummary, clear secure store + point store
```

### State Propagation
1. Geolocator emits `Position` objects at ≥5m movement intervals
2. Barometer emits `BarometerEvent` with pressure values
3. TrackingNotifier processes each position synchronously
4. TrackingScreen rebuilds speedometer, distance, slope, intensity
5. ThemeNotifier may toggle Beast Mode (global theme rebuild)
6. MapScreen watches same trackingProvider for user dot + trail
7. TailPainter receives new points via CustomPainter repaint
8. `TrackingState.isMoving` (currentSpeedKmh ≥ minMovingSpeedKmh, tracking_engine.dart:64) exists but is UNUSED — legacy accessor retained (no consumer).

## Map Rendering Flow

```
MapScreen (ConsumerStatefulWidget)
  → FlutterMap
    ├─ VectorTileLayer (Protomaps darkV4/lightV4, self-hosted MVT)
    ├─ CircleLayer 50m (prisma collection range) + 30m (pit-stop proximity) (map_screen.dart:662-689)
    ├─ _TrailLayer (CustomPaint → TailPainter)
    └─ MarkerLayer → _UserDot (pulse animation)
    + Beast Mode edge-glow border overlay — Positioned.fill, pulsing boxShadow
      (map_screen.dart:770-785)
```

### Follow Mode
- `_followUser` tracks whether map auto-centers on user
- Manual pan disables follow mode
- Recenter button restores follow mode
- Re-center only fires when the user's position moved ≥ 5m from the last centered
  position — avoids registering post-frame callbacks on every rebuild (map_screen.dart:557-574)

### Trail Rendering (`TailPainter`)
Geometry is pure and unit-tested in `TailMath` (`lib/features/map/tail/trail_style.dart`): a shared speed-driven tail length (100–800 m), then a per-style sample (Ember: cooling comet with a deterministic ember scatter; Saber: constant-width blade that tapers only in the last 15%; Pulse: one hue whose brightness breathes sinusoidally). `TailPainter` only projects samples to pixels; the retired Thanos pixel-dissolve painter is gone.

## Prisma Generation (Client-Side, Seed-Based) & Collection Flow

*(Source refs: dailySeedProvider, PrismaGenerator, [MAPD-013B], [MAPD-016], [MAPS-007], [MAPS-008], [PROF-005], [MAPS-020], [MAPS-014])*

### Seed Fetch
```
App startup (post-auth):
  → dailySeedProvider fetches today's seed from daily_prisma_seeds table
    → Failure → caught INSIDE the provider (seed_provider.dart:34-37), warn-logged, returns null
    → Loaded → seed (or null) becomes available for prisma generation
```
**Dead code note:** `dailySeedProvider` wraps the query in a try/catch that swallows ALL
exceptions and returns `null`, so the `FutureProvider<String?>` only ever completes
`AsyncData(null)`. The `AsyncError` branch in MapScreen's `ref.listen`
(map_screen.dart:532-535) and `_showSeedErrorDialog()` (map_screen.dart:105-113,
guarded by `_shownSeedError` at :66) can never fire — flagged as unreachable dead
code (pending decision).

### Client-Side Prisma Generation (Player Position)

**Initialization order (race prevention):**
```
MapScreen.initState:
  → _initializeLocation() [MAPS-003B]:
    1. _loadCachedPosition()     — sets _gpsPosition from cache (if available)
    2. _initLocation() [MAPS-003] — GPS permission + one-shot fix + stream start
    3. _generatePrismasIfReady() [MAPS-003C]
       → awaits dailySeedProvider.future (triggers if not already loading)
       → if _gpsPosition != null and seed != null → refreshPrismasIfNeeded()
     This is the reliable catch-all that guarantees prismas appear once
     BOTH a position (cached or real GPS) and the daily seed are ready,
     regardless of which arrived first.
```

```
Every GPS position update:
  → MapDataNotifier.refreshPrismasIfNeeded(pos, seed) [MAPD-013B]
    → Check: user moved ≥ prismaRefreshThreshold (RADIUS/2) since last generation?
        → YES → PrismaGenerator.generate(seed, center=pos, radiusM=1000)
                  → Converts pos to Web Mercator (EPSG:3857) projected coords
                  → Determines overlapping 500m grid cells
                  → For each cell (cx, cy) and index i in 0..1:
                      combinedSeed = fnv1a32(seed) hashed with cx, cy, i
                      PRNG seeded → deterministic position in cell, rarity, shard, shape, UUID
                      UUID = uuid_v5(namespace, "hakuy:$seed:$cx:$cy:$i") — same on all clients (seed is the actual hex seed value)
                      (FNV-1a 32-bit replaces String.hashCode — stable across SDKs, S-CQ-013)
                  → Filters prismas >1000m from user
                  → Returns List<PrismaItem>
        → NO  → use cached prisma list
    → Filter cached prismas to prismaViewRadius (RADIUS = 1000m default)
    → Update MapDataState.prismas (visible set)

First GPS fix:
  → MapDataNotifier.refreshPublicTrailsIfNeeded() [MAPD-013C]
    → Loads public_trails view once (lazy, never re-fetched)
```

**Per-prisma attributes** (PrismaGenerator, prisma_generator.dart):
  - Shape: drawn from 7 deterministic shapes — `cube`, `sphere`, `diamond`, `star`,
    `crown`, `pyramid`, `hexagon` (:25-27)
  - Rarity: single PRNG roll `r` per prisma (:68-80):
      `r < 0.50` → bronce (50%)
      `r < 0.85` → plata (35%)
      `else`     → oro (15%)
    (respawn hours per rarity: see Cooldown Lifecycle below)

**Race guard:** if `refreshPrismasIfNeeded()` runs while `MapDataState` is still
loading (`state` not yet AsyncData), the generated list is stashed in
`_pendingPrismas` (map_data_provider.dart:166-169) and replayed when `build()`
completes (:76-80) — the prisma set is never lost to the build race.

### Collection Trigger
```
User within prismaCollectRadiusMeters (50m) of a visible prisma [CONST-006C]
  → MapScreen._checkProximity(LatLng) [MAPS-007]
    → for each prisma:
        ├─ isPrismaOnCooldown? → skip [MAPD-008]
        ├─ in _collectingPrismaIds? → skip
        └─ dist ≤ prismaCollectRadiusMeters → _triggerPrismaCollect [MAPS-008]

  → _triggerPrismaCollect(prismaId, shardValue, respawnHours):
      1. Guard: reject if on cooldown or already collecting
      2. setState → _collectingPrismaIds.add(prismaId)
      3. Persist immediately:
         a. MapDataNotifier.collectPrisma(...) [MAPD-016]
            → Optimistic cooldown → SINGLE atomic collect_prisma RPC
              (server-side cooldown enforcement + shard increment; returns new_total)
              [The old 2-step "upsert user_prisma_collections + increment_prisma_shards RPC"
               flow is retired — S-DB-002]
         b. ProfileNotifier.applyShardTotal() [PROF-005]
            → Only on DB success — applies the RPC's authoritative new_total
            (monotonic max-convergence, queues while loading, S-CQ-009)
      4. _PrismaMarker coin-flip animation (1.2s) [MAPS-020]
      5. Animation ends → remove from _collectingPrismaIds

   → MapDataNotifier.collectPrisma(id, shardValue, respawnHours):
       1. Guard: _collecting dedup Set + cooldown check
       2. Optimistic: sets PrismaCooldown immediately (UI ghosts marker)
        3. Single DB call → rpc('collect_prisma', params: {p_prisma_id, p_shard_value, p_respawn_hours})
          (map_data_provider.dart:307-309; migration 20260722000002)
          — prisma_id is a deterministic UUID computed client-side; the RPC performs the
          cooldown-guarded upsert AND the shard increment in one transaction
       4. Applies the returned authoritative new shard total via ProfileNotifier.applyShardTotal
       5. On critical DB failure → revert optimistic cooldown so user can retry
```

### Cooldown Lifecycle
1. App load: `_fetchPrismaCooldowns()` [MAPD-014] queries `user_prisma_collections` and reads `respawn_hours` directly from the `user_prisma_collections` DB row (no PrismaItem lookup)
2. `PrismaCooldown.isExpired` [MAPD-004] checks `DateTime.now().toUtc().isAfter(availableAt)` — `availableAt` = `collectedAt + respawnHours` and `remaining` = `availableAt − now` (prisma_cooldown.dart:21,25). These getters power the locked-marker "Available in Xh Ym" countdown (map_screen.dart:311, 434-436).
3. Cooldown: bronce=6h, plata=12h, oro=24h [CONST-007]
4. After expiry → marker returns to pulsing state

## Profile Update Flow

```
User → ProfileScreen (ConsumerState)
  → _pickAvatar() / _editDisplayName()
    → ProfileNotifier.uploadAvatar() / update()
      → Supabase Storage (avatars) / DB (profiles)
      → Local state merge (optimistic)
```

### Avatar Upload Sequence
1. `FilePicker.pickFiles(type: FileType.image, withData: true)`
2. Validate bytes
3. `storage.from('avatars').uploadBinary('${user.id}/avatar.jpg', bytes, upsert: true)`
4. Retrieve public URL
5. `UPDATE profiles SET avatar_url = ... WHERE id = user.id`
6. Local state updated

## Social Feed Flow

```
FeedScreen (ConsumerStatefulWidget)
  → CustomScrollView → RefreshIndicator → SliverList → _FeedCard
    → SocialFeedNotifier.build() → Supabase query on the social_feed_safe view
      (blocklist anti-join — S-SOC-006)
    → Real data with pagination (20 per page), pull-to-refresh, loadMore cursor
     → Card types: ride_complete (inserted on ride publish),
                   prisma_earned (inserted on a successful collect_prisma RPC)
```

**Current:** Feed queries the **`social_feed_safe` view** (security_barrier + security_invoker, 2-direction blocklist anti-join) ordered by `created_at DESC`, paginated with compound cursor (server timestamp + id; covered by `idx_social_feed_created_at_id`). Both feed types are written: `ride_complete` on publish (`insertRideFeedEvent` [FEED-006]) and `prisma_earned` after `collect_prisma` succeeds (`insertPrismaFeedEvent` [FEED-010], non-critical — a feed failure never undoes the collection; payload is `{rarity}` only, never coordinates). Both go through `SocialFeedValidator.validatePayload` (S-SOC-003). Refresh is strictly **pull-to-refresh, server-anchored** (cursor = newest server item, id-dedup merge, no client clock, no throttle — S-SOC-005).

**Future:** Realtime subscription to INSERT events.

## Leaderboard Flow

```
LeaderboardScreen (ConsumerStatefulWidget)
  → DefaultTabController → Column → Header (month/year)
    → TabBar [Velocidad / Distancia / Puntaje]
      → LeaderboardNotifier.setCategory(category) → re-sorts entries
  → _Podium (top 3) → ListView (rest)
```

**Current:** LeaderboardNotifier calls `get_monthly_leaderboard(currentYearMonth, p_limit: 10)` RPC which aggregates live from `rides` and `user_prisma_collections`. Results are sorted by the selected category: **Velocidad** (max speed descending), **Distancia** (total distance descending), or **Puntaje** (composite score descending). Ranks assigned dynamically in Dart.

**Scoring formula:** `score = (maxSpeedKmh * 0.25) + (totalDistanceM / 1000 * 0.25) + (totalElevationM * 0.20) + (prismaCount * 10 * 0.15) + (shardTotal * 0.15)`. Distance normalized to km before weighting. Top 3 → `_Podium`, remainder → `_LeaderboardRow`.

Three categories:
- **Velocidad:** Entries sorted by `maxSpeedKmh` descending. Podium/rows display speed in km/h.
- **Distancia:** Entries sorted by `totalDistanceM` descending. Podium/rows display distance in km.
- **Puntaje:** Entries sorted by composite `score` descending. Podium/rows display score in pts.

## Privacy Zone Flow

```
User taps "Zonas de privacidad" in Settings
  → PrivacyZonesScreen.initState → privacyZoneProvider.notifier.fetchZones()
    → SELECT * FROM privacy_zones WHERE user_id = auth.uid()

Tap "Agregar zona" (FAB)
  → Geolocator.getCurrentPosition()
  → Dialog: name (default "Mi zona"), radius (default 100m)
  → privacyZoneProvider.notifier.addZone(name, lat, lng, radius)
    → INSERT INTO privacy_zones (user_id, name, location, radius_m, is_active)
    → refresh zones list

Tap delete icon on a zone
  → Confirm dialog → privacyZoneProvider.notifier.deleteZone(id)
    → DELETE FROM privacy_zones WHERE id = ? AND user_id = auth.uid()
    → ref.invalidateSelf() triggers UI refresh from DB
```

### Fog of War Effect (on device)
`public_trails` returns plaintext public-route points only (no server-side zone
filter, since `20261123000003`). On the client:
1. `PrivacyZoneEvaluator` takes the active zones and the fetched points
2. Admin zones (`user_id IS NULL`) hide every point within their radius
3. A user zone (`user_id` set) hides that user's points within its radius
4. The map draws only the surviving points; the server never sees the zones

## Friends & Groups Flow

```
MainShell.build() → ref.watch(friendsGroupsProvider) (triggers eager load via build() for nav badge)
FeedScreen (ConsumerStatefulWidget)
  → TabBar: Feed | Amigos | Equipos
    → Feed tab: existing social feed (ride_complete cards)
    → FriendsTab:
        → friendsGroupsProvider (auto-loads via build())
          → SocialService.getFriends() → friendships table (status=accepted)
          → SocialService.getFriendRequests() → friendships table (pending)
          → SocialService.getMyGroups() → groups + group_members join (status=active)
    → GroupsTab:
        → friendsGroupsProvider (auto-loads via build())

FriendsTab UI:
  ├─ 3 action tiles: Buscar (search), Solicitudes (badge count), Bloqueados (blocked)
  ├─ Friend list → each user tappable → PublicProfileScreen
  └─ MainShell nav bar shows pending badge on Feed icon when on other tabs

SearchScreen:
  → onSearchChanged (300ms debounce)
    → SocialService.searchUsers(query) → search_users RPC
      (rate-limited 30 calls / 10 min — S-SOC-007; reads user_search_view with the
       received-block filter applied in-view before LIMIT — S-SOC-008)
    → Each result shows Add Friend / Pending / Amigos / Bloqueados button
    → Send request → send_friend_request RPC (mutual requests auto-accept with dialog — S-SOC-002)
    → Tap user → PublicProfileScreen

RequestsScreen:
  → 3-tab layout: "Recibidas" (received), "Enviadas" (sent), "Invitaciones" (group invites)
  → Friend requests (received + sent) with accept/decline/cancel actions
  → Group invites with accept/decline
  → Badge counters: "Recibidas" and "Invitaciones" tabs show a count badge when items exist; "Enviadas" has NO badge (requests_screen.dart:105-152)
  → Init calls ref.invalidate(friendsGroupsProvider) to ensure up-to-date data (requests_screen.dart:31-33; refreshAll() exists but is unused — legacy)

PublicProfileScreen:
  → SocialService.getUserProfile(userId)
  → Shows display_name, avatar_url
  → Action button (based on FriendshipStatus): Add Friend / Pendiente (disabled label — NO cancel action) / Remove Friend / Unblock (public_profile_screen.dart:153-224)

Group Creation:
  → GroupsTab inline CTA banner (top of list) or empty-state "Crear equipo" button
    → CreateGroupScreen via Navigator.push(MaterialPageRoute(...)) — no FAB (groups_tab.dart:57-121)
    → Form: name, optional description
    → FriendsGroupsNotifier.createTeam(name, desc)
      → `create_group_atomic()` RPC → INSERT into groups + group_members (role=group_admin) atomically
    → Pop back → refresh groups list

Group Detail:
  → GroupsTab tap group → GroupDetailScreen (push)
    → SocialService.getGroup(groupId)
    → SocialService.getGroupMembers(groupId) → `get_group_members()` SECURITY DEFINER RPC
    → Admin controls visible for group_admin/co_admin:
      → Invite member → push InviteScreen(groupId, existingMemberIds)
        → User search with 300ms debounce, multi-select checkboxes, "Invita (N)" button
        → For each selected user: SocialService.inviteMember(groupId, userId) → `invite_member()` SECURITY DEFINER RPC
        → Per-user success/failure tracked; summary SnackBar ("Invited N, M failed" — S-CQ-016)
      → Kick member → SocialService.kickMember(groupId, userId) → `kick_member()` SECURITY DEFINER RPC
        (co-admin cannot kick admin/co-admin; promotion happens via the after_admin_removal trigger)
      → Transfer admin → SocialService.transferAdmin(groupId, newAdminId) → `transfer_admin()` SECURITY DEFINER RPC
    → Regular controls:
      → Leave group → SocialService.leaveTeam(groupId) → `leave_group()` SECURITY DEFINER RPC (auto-transfers admin if leaver is admin, auto-deletes if last member)
```

## Location Permission Flow

```
Files involved: lib/shared/services/location_permission_service.dart, map_screen.dart, privacy_zones_screen.dart, planned_route_editor_screen.dart

App startup → MapScreen._initLocation()
  → LocationPermissionService.ensureForegroundPermission()
    → Geolocator.checkPermission()
      → Denied → wasForegroundPrompted?
        → Yes → don't re-prompt (respects user's prior decision)
        → No → Geolocator.requestPermission() → persist wasForegroundPrompted=true

MapScreen._handleStartTracking() → "Start" button tapped
  → Geolocator.checkPermission()
    → Denied → _showLocationDeniedDialog (Go to Settings) — no `wasForegroundPrompted` check here
    → WhenInUse → LocationPermissionService.ensureBackgroundPermission()
      → checks permission → if already prompted returns false → then show _showBackgroundUpgradeDialog
      → if not prompted: sets wasBackgroundPrompted=true, calls Geolocator.requestPermission()
      → upgraded == true → navigate to /tracking
      → upgraded == false → _showBackgroundUpgradeDialog
    → Always → navigate to /tracking

PrivacyZonesScreen._addZone() → FAB
  → Checks `LocationPermissionService.wasForegroundPrompted` → if prompted, uses `Geolocator.checkPermission()` directly (no re-prompt); otherwise calls `LocationPermissionService.ensureForegroundPermission()`
```

### GPS Position Caching
Both `MapScreen` and `PlannedRouteEditorScreen` cache the last GPS position in `SharedPreferences` under `cached_lat`/`cached_lng` for instant map centering on subsequent launches.

**PlannedRouteEditorScreen edit mode:** the map centers on the route's first waypoint via `_loadExisting()` instead. The cached and GPS positions are still loaded into `_userPosition` and `_saveCachedPosition()` still saves live GPS fixes, but `_mapController.move()` is skipped when `_isEditing == true`. A floating `my_location` button in the bottom-left corner allows explicit recentering on the user's GPS position.

```
App startup (MapScreen/PlannedRouteEditorScreen initState)
  → _loadCachedPosition()
    → SharedPreferences.getDouble('cached_lat'), getDouble('cached_lng')
    → If found → setState
    → If NOT editing (_isEditing == false) → _mapController.move() to cached position
    → If editing → skip map movement (wait for _loadExisting route data)

GPS fix arrives (async, may be delayed)
  → _getCurrentPosition() / Geolocator.getPositionStream()
    → _saveCachedPosition(latLng)
      → SharedPreferences.setDouble('cached_lat'), setDouble('cached_lng')
    → If NOT editing → _mapController.move() to real position
    → If editing → skip map movement (user can recenter via floating button)

First launch (no cache):
  → Falls back to AppConstants.defaultLatitude/Longitude (Plaza de Armas)
  → GPS resolves → moves map and re-caches
```

## Planned Routes Flow

```
Files involved: planned_route_provider.dart, planned_route_editor_screen.dart,
               planned_route_list_tile.dart, profile_screen.dart, app_router.dart

Database: public.planned_routes (id, user_id, name, description, points JSONB, created_at, updated_at)

ProfileScreen → "Rutas creadas" section
  → build() → plannedRouteProvider.notifier.build() → private _fetchRoutes()
    → SELECT * FROM planned_routes WHERE user_id = auth.uid()
    → Populates list of PlannedRouteListTiles (shows name, point count, distance in km, date)

Common waypoint logic (both modes):
  → Tap map to add a waypoint:
      If no points → First tap creates Start (green "S")
      If last point is End → Insert new waypoint before End (never duplicates End)
      Otherwise → Append as numbered waypoint
  → Undo last point → removes last waypoint
  → Set End point → marks last waypoint as End (red "E")
  → Polyline (accent-colored, 4px stroke) connects all points in order
  → Map tiles: RetryVectorTileProvider wrapping NetworkVectorTileProvider (3 retries, 5min cooldown)

Save dialog (create and edit):
  → Custom full-width Dialog (92% screen, 340–520px clamped)
  → Name text field (pre-filled in edit mode) + description text field
  → Shows route distance via PlannedRoute.calculateTotalDistanceKm() (Haversine)
  → Shows estimated time = distance / selectedSpeed × 60 min
  → Horizontal PageView speed picker (1–80 km/h, default 15):
      Selected item: bold 24px, opacity 1.0, red glow Shadow effect
      Adjacent (±1): 19px, opacity 0.8
      Further (±2): 17px, opacity 0.6
      Rest: 15px, opacity 0.3
  → Save → calls createRoute or updateRoute depending on mode

Create Route:
  → ProfileScreen "+" button → context.push(Routes.plannedRouteEditor)
    → PlannedRouteEditorScreen (create mode, no routeId)
      → Map centers on cached/GPS position; GPS updates move map automatically
      → Floating my_location button bottom-left to recenter on GPS position
      → PremiumCard top bar: "Crear ruta" title, "Guardar" button
      → Save → PlannedRouteNotifier.createRoute(name, desc, points)
        → INSERT INTO planned_routes (user_id, name, description, points)
        → Pop back to ProfileScreen → fetchRoutes() refreshes list

Edit Route:
  → ProfileScreen tap existing PlannedRouteListTile → context.push('${Routes.plannedRouteEditor}?routeId=${r.id}')
    → PlannedRouteEditorScreen (edit mode)
      → fetchRoutes() → find route by id → pre-populate map with existing waypoints
      → Map centers on the route's first waypoint, not user's GPS position
        (_loadCachedPosition and _initUserPosition skip _mapController.move)
      → Same editing UX as create with all controls
      → Save → PlannedRouteNotifier.updateRoute(id, name, desc, points)
        → UPDATE planned_routes SET ... WHERE id = ?

Delete Route:
  → ProfileScreen tap delete icon on tile → confirmation dialog
    → PlannedRouteNotifier.deleteRoute(id)
      → DELETE FROM planned_routes WHERE id = ? AND user_id = auth.uid()
      → Remove from local state immediately, refresh list
```

## AlleyCat Roles & QR Check-in

In-app role hierarchy `root → admin → staff → user`. Routes are role-gated in
the Flutter app, but the database is the authority: a client can never
self-authorize a privileged write.

```
RBAC (authoritative server-side):
  public.user_roles (user_id, role, granted_by, granted_at) is the ONLY authority.
    → revocation is immediate; a JWT claim, if ever added, is a UX hint only.
    → root is operator-only (SQL/Studio); no in-app surface.
  private.has_app_role(text[])  [SECURITY DEFINER, search_path='', stable, auth.uid()]
    → reused by every admin RPC and by RLS helper logic.
  private.is_event_staff(event_id, checkpoint_id)
    → admin bypass, OR a matching alleycat_event_staff row:
        scope='all'  → any checkpoint in the event
        scope='checkpoint' → only the assigned checkpoint_id
  profiles.is_admin was migrated into user_roles('admin') and dropped.

Entry & surface (home map, [ALLC-024]):
  Map cat button → openEventShell (alleycat_entry.dart:39)
    → active run in the cached event list → enter mode + go(/map)
    → exactly one event, non-admin/non-staff → enter that event directly,
      the same end-state as tapping its card (no hub detour)
    → otherwise → event hub (/alleycat) with a fresh fetch
  decision inputs load lazily: alleycatEventsProvider is keep-alive;
  userRolesProvider/myStaffEventsProvider are autoDispose. MapScreen warms all
  three when it opens; a cold tap awaits them behind a blocking loading overlay
  instead of opening the hub. Admin/staff always keep the hub (their entry
  points live there).
  l10n: AlleyCat strings are added to app_en.arb + app_es.arb; the other 16
  locales fall back to the English template (l10n.yaml template = app_en.arb),
  never to Spanish.

Checkpoint photos (storage):
  The seed stores hostless `/storage/v1/object/public/alleycat_checkpoints/
  <slug>.jpg` paths in `alleycat_checkpoints.image_url`. Rendering (rally
  carousel + admin checkpoint rows) normalizes the origin to the active backend
  and appends the publishable anon key as `?apikey=` — Kong key-auth guards
  `/storage/v1/` even for public buckets and `CachedNetworkImage` sends no
  headers. Implemented by `SupabaseConfig.publicImageUrl`.

Participant GPS arrival:
  Map screen live fix → alleycat_arrive(run, checkpoint, lat, lng, acc)
    → server verifies status='live', the activation window, accuracy ≤ 100 m,
      ST_DWithin(location, submitted, radius_m), ≥10 s gap and ≤90 km/h.
    → writes alleycat_arrivals (run_id, checkpoint_id) — arrival ALONE does NOT confirm.
    → non-QR checkpoints also keep the legacy auto-confirmed alleycat_visits row.

Activation window (config-driven, [ALLC-CFG-002]):
  app_config.qr.activation_minutes_before (seeded '30') → private.alleycat_activation_minutes()
    → every participation RPC (get/scan/start/arrive/check_in/finish) accepts from
      starts_at − activation_minutes until ends_at.
  app_config.code.window_seconds (seeded '10') → private.alleycat_window_seconds()
    → the rotating-code window (fallback 30 if missing/non-numeric/<5).
  The Flutter side reads the same key via alleycatActivationMinutesProvider and
  gate-opens events with AlleyCatEvent.isOpenAt(nowUtc, activationMinutes:).

Rotating QR (event-wide code resolution design, GPS-gated per checkpoint):
  Participant opens the QR sheet → alleycat_get_checkpoint_code(run, checkpoint)
    → requires an existing arrival; lazily mints a 32-byte secret in
      alleycat_qr_keys (FORCE RLS, no policies, RPC-only).
    → returns code = left(hex(hmac_sha256(
         "hakuy.alleycat.v1:<checkpoint>:<counter>", secret)), 24), the config
      window, plus windowStart/windowEnd/serverNowMs.
    → code is derived LOCALLY from the returned secret and rotated on a
      server-anchored monotonic frame clock (`Ticker`) (device skew cannot move
      it off the server's lattice). While open the sheet re-polls ~3 s and on
      app resume, so a scan flips it to the terminal check-mark live.

Staff scan — single confirmation:
  Staff scanner (/alleycat/scan/:eventId) → alleycat_scan_checkpoint(
      checkpoint, code, lat, lng, acc, phase)
    → private.is_event_staff(checkpoint, ...) gate; recomputes the code for the
      current config-window counter ±1 (clock-skew tolerance).
    → writes ONE confirmed alleycat_visits row with confirmed_by_user_id AND
      confirmed_at = server clock_timestamp() (upgrades the GPS/legacy row for
      the start/non-QR case; duplicates return already_confirmed).
    → the scanner normalizes the payload (trim + lowercase of the 24-hex code)
      before the RPC, so a valid scan no longer reports "invalid QR".
    → returns confirmed | already_confirmed | not_arrived | invalid_code |
      not_staff | event_closed.

Start & finish both require a scan:
  Start: after GPS arrival at the start line, the participant shows the start QR;
    the staff scan confirms the start visit AND anchors alleycat_runs.started_at
    to that scan instant, so the whole run clock is scan-anchored.
  Finish: once every non-start checkpoint is confirmed and the rider is back in
    the start radius, the start QR re-opens; the staff scan auto-finishes the
    run. The old p_phase='finish' bypass is gone — a finish ALWAYS requires all
    non-start checkpoints.
  alleycat_finish (legacy GPS path) refuses qr_enabled events with reason
    'qr_required'; alleycat_check_in likewise refuses them — the QR gate cannot
    be bypassed. QR secrets are purged by the
    alleycat_qr_key_purge_on_finish trigger the moment the run finishes.

Admin stats read model ([ALLC-STATS]):
  Admin event detail screen → alleycat_event_stats(event_id)
    → SECURITY DEFINER, search_path='', gated by private.is_event_staff.
    → one JSON with event meta; checkpoints (+ imageUrl); staff; registered
      players; standings.
    → standings = finished runs only (total_seconds IS NOT NULL) with is_flagged
      excluded, ranked by total_seconds ASC. Non-finishers stay status='active';
      an explicit abandon flips a run to status='abandoned' (never ranked).
```

### Standings / abandon semantics

`alleycat_runs.status ∈ {active, finished, abandoned}` (constraint recreated in
`20260912201915`; the `abandoned` value was briefly removed in
`20260911000002`). A participant who never completes all checkpoints stays
`active` ("registered / in progress") and is omitted from standings. An explicit
`alleycat_abandon` marks the run `abandoned`, deletes the recorded ride and
keeps every completed visit/arrival; the rider shows as `ABANDON` in the admin
console. Ranks come only from server-side scan timestamps (`started_at` anchor,
per-visit `confirmed_at`, `finished_at` / `total_seconds`), and `is_flagged`
runs are excluded.

