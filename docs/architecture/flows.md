# Juega! — Data Flows

## Authentication Flow

```
User → SplashScreen (2200ms) → CurrentUser? → No → LoginScreen → AuthNotifier.signIn/signUp → Supabase Auth
                                                      Yes → Query profiles.onboarding_complete
                                                              → false → OnboardingScreen (4-step wizard) → UPDATE profiles
                                                              → true → MapScreen (Main Shell)
```

### Deep Link Handling (Apple Sign-In)
- Redirect URI: `com.juega://login-callback`
- Supabase Auth captures OAuth callback, exchanges code for session
- `AuthNotifier` listens to `onAuthStateChange` and updates state automatically

## Tracking Flow

```
User taps Start → MapScreen pushes /tracking
  → TrackingScreen.initState → if status != active → trackingProvider.notifier.startTracking()
    → TrackingNotifier:
        1. Permissions (Geolocator.checkPermission)
        2. GPS stream (bestForNavigation, distanceFilter: 5m)
        3. Barometer stream (barometerEventStream, non-fatal if unavailable)
        4. Timer (1s tick for elapsed)

    Per position (_onPosition):
        1. Kalman filter (lat/lng, Q=3, R=10)
        2. Speed smoothing (5s rolling window average)
        3. Slope from barometer (dh/dx * 100)
        4. Intensity = speedNorm*0.6 + slopeNorm*0.4
        5. Beast Mode detection → ThemeNotifier.setBeastMode()
        6. Haversine distance accumulation
        7. Append TrackPoint, emit new TrackingState

    Pause: status → paused, accumulate elapsed
    Resume: status → active
    Stop: cancel streams, compute RideSummary, clear prefs
```

### State Propagation
1. Geolocator emits `Position` objects at ≥5m movement intervals
2. Barometer emits `BarometerEvent` with pressure values
3. TrackingNotifier processes each position synchronously
4. TrackingScreen rebuilds speedometer, distance, slope, intensity
5. ThemeNotifier may toggle Beast Mode (global theme rebuild)
6. MapScreen watches same trackingProvider for user dot + trail
7. ThanosaTrailPainter receives new points via CustomPainter repaint

## Map Rendering Flow

```
MapScreen (ConsumerStatefulWidget)
  → FlutterMap
    ├─ TileLayer (CartoDB light/dark)
    ├─ _TrailLayer (CustomPaint → ThanosaTrailPainter)
    └─ MarkerLayer → _UserDot (pulse animation)
```

### Follow Mode
- `_followUser` tracks whether map auto-centers on user
- Manual pan disables follow mode
- Recenter button restores follow mode

### Trail Rendering (ThanosaTrailPainter)
Per-point algorithm: dynamic buffer (speed×15, 100-800m) → age ratio → culling → pixel size lerp → quadratic opacity → color lerp by intensity → jitter scatter → offscreen culling → Beast glow via MaskFilter.blur → RRect draw

## Prisma Collection & Cooldown Flow

*(Source refs: [MAPD-016], [MAPS-007], [MAPS-008], [PROF-005], [MAPS-020], [MAPS-014])*

```
User approaches prisma (< 50m)
  → MapScreen._checkProximity(LatLng) [MAPS-007]
    → for each prisma:
        ├─ isPrismaOnCooldown? → skip [MAPD-008]
        ├─ in _collectingPrismaIds? → skip
        └─ dist ≤ 50m → _triggerPrismaCollect [MAPS-008]

  → _triggerPrismaCollect(prismaId, shardValue, respawnHours):
      1. Guard: reject if on cooldown or already collecting
      2. setState → _collectingPrismaIds.add(prismaId)
      3. Persist immediately:
         a. MapDataNotifier.collectPrisma(...) [MAPD-016]
            → Optimistic cooldown → DB upsert → shard inc
         b. ProfileNotifier.incrementLocalShards() [PROF-005]
            → Only on DB success
      4. _PrismaMarker coin-flip animation (1.2s) [MAPS-020]
      5. Animation ends → remove from _collectingPrismaIds

  → MapDataNotifier.collectPrisma(id, shardValue, respawnHours):
      1. Optimistic: sets PrismaCooldown immediately
      2. DB upsert → user_prisma_collections
      3. DB update → profiles.prisma_shards += shardValue
      4. social_feed insert (non-critical, isolated try/catch)
      5. On failure → revert optimistic cooldown
```

### Cooldown Lifecycle
1. App load: `_fetchPrismaCooldowns()` [MAPD-014] queries `user_prisma_collections` joined with `prismas.respawn_hours`
2. `PrismaCooldown.isExpired` [MAPD-004] checks `DateTime.now().toUtc().isAfter(availableAt)`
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
1. `FilePicker.platform.pickFiles(type: FileType.image, withData: true)`
2. Validate bytes
3. `storage.from('avatars').uploadBinary('${user.id}/avatar.jpg', bytes, upsert: true)`
4. Retrieve public URL
5. `UPDATE profiles SET avatar_url = ... WHERE id = user.id`
6. Local state updated

## Social Feed Flow

```
FeedScreen (ConsumerWidget)
  → CustomScrollView → RefreshIndicator → SliverList → _FeedCard
    → SocialFeedNotifier.fetchFeed() → Supabase query (social_feed + profiles join)
    → Real data with pagination (20 per page), pull-to-refresh, loadMore cursor
    → Card types: ride_complete, prisma_earned, minigame_won
```

**Current:** Feed queries `social_feed` joined with `profiles`, ordered by `created_at DESC`, paginated with compound cursor (timestamp + id).

**Future:** Realtime subscription to INSERT events.

## Leaderboard Flow

```
LeaderboardScreen (ConsumerWidget)
  → Column → Header (month/year) → _Podium (top 3) → ListView (rest)
```

**Current:** Query `monthly_leaderboard` for current `year_month` joined with `profiles`, sorted by computed score (speed×25% + distance×25% + elevation×20% + prisma_count×15% + shards×15%) DESC, then ranks assigned dynamically in Dart. Top 3 → `_Podium`, remainder → `_LeaderboardRow`.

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
    → Remove from local state immediately
```

### Fog of War Effect
When the `public_trails` view is queried for the public map:
1. Admin zones (`user_id IS NULL`) block ALL trail segments within their radius
2. User zones block ONLY segments belonging to that user's rides
3. Both types are evaluated via `ST_DWithin` in the `public_trails` view
