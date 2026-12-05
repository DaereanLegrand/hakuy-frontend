# Hakuy — Architecture Reference

**Last Updated:** 2026-08-10 (full codebase audit)

## Data Flow Summary Table

| Feature | Source of Truth | Frontend State | Backend Table | Realtime? |
|---------|-----------------|----------------|---------------|-----------|
| Auth | Supabase Auth | `AuthState` | `auth.users` | Implicit (onAuthStateChange) |
| Current User | Supabase Auth | `User?` — `currentUserProvider` selects from `authProvider` (`lib/features/auth/providers/auth_provider.dart:296`) | — | No (implicit via auth listener) |
| Friend Profile | Supabase DB | `Profile?` — `friendProfileProvider` (`FutureProvider.autoDispose.family`, `lib/features/social/providers/friend_profile_provider.dart:10`) | `profiles` | No |
| Profile | Supabase DB | `ProfileScreenData` | `profiles` | No |
| Tracking | Device Sensors | `TrackingState` | `rides`, `trail_segments` | No (local only) |
| Pending Ride Recovery | In-memory (Riverpod) | `String?` — `pendingRecoveryRideIdProvider` (`NotifierProvider`, `lib/features/tracking/providers/recovery_provider.dart:11`) | — | No (local only) |
| Map Data | Client-side from daily seed | `MapDataState` | `daily_prisma_seeds`, `pit_stops`, `user_prisma_collections` | No |
| Map Trails | Supabase DB + Sensors | `TrackingState.points` | `public_trails` view | No |
| Prisma Cooldowns | Supabase DB | `MapDataState.prismaCooldowns` | `user_prisma_collections` | No |
| Prisma Seed | Supabase DB | `dailySeedProvider` | `daily_prisma_seeds` | No |
| Social Feed | Supabase DB | `List<FeedItem>` | `social_feed_safe` view (reads) / `social_feed` (writes) | No |
| Friends & Groups | Supabase DB | `FriendsGroupsState` | `friendships`, `groups`, `group_members` + SECURITY DEFINER RPCs (`create_group_atomic`, `get_group_members`, `invite_member`, `kick_member`, `transfer_admin`, `set_member_role`, `leave_group`, `promote_next_admin`, `block_user`, `send_friend_request`) | No |
| User Search | Supabase DB | (inline in SearchScreen) | `search_users` RPC → `user_search_view` (rate-limited 30/10min) | No |
| Leaderboard | Supabase DB (RPC) | `List<LeaderboardEntry>` | `get_monthly_leaderboard()` RPC (aggregation from rides + user_prisma_collections). Note: `monthly_leaderboard` table exists but is unused — RPC aggregates live. | No |
| Avatar | Supabase Storage | `ProfileScreenData.profile.avatarUrl` | `storage.objects` | No |
| Theme | Local Prefs | `ThemeState` | — | No |
| Map Tiles | Self-hosted server | `VectorTileLayer` via `RetryVectorTileProvider` (3 retries, 5min cooldown) | `https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt` | No |
| Privacy Zones | Supabase DB | `List<PrivacyZone>` | `privacy_zones` | No |
| Planned Routes | Supabase DB | `List<PlannedRoute>` | `planned_routes` | No |
| GPS Position Cache | SharedPreferences | `_gpsPosition` / `_userPosition` | — | No (local only) |

**Security note — Leaderboard RPC:** `get_monthly_leaderboard(p_year_month text, p_limit INT DEFAULT 10)` was created `SECURITY DEFINER` in the lockdown migration (`20260607000001_rls_security_lockdown.sql`), and the final overloaded version that survives in migration 20260607000003 also includes `SECURITY DEFINER SET search_path = ''` — RLS is bypassed, so the RPC handles cross-user data correctly. (The old single-param overload was dropped in `20260608000000`.)

## Security Flow

```
Flutter Request
  → HTTPS + apikey + Authorization: Bearer <JWT>
    → Supabase API (Kong/GoTrue) → Verify JWT signature & expiry → Extract user UID
      → PostgreSQL (PostgREST) → Apply RLS policies (USING / WITH CHECK)
        → Allowed → Return rows
        → Denied → 403/404
```

### RLS Enforcement Points
- **Select:** `USING` clause filters rows before returning
- **Insert:** `WITH CHECK` ensures new rows satisfy conditions
- **Update/Delete:** Implemented for `rides` (UPDATE, DELETE), `social_feed` (DELETE), `user_prisma_collections` (UPDATE)
- **FORCE RLS:** Applied to 15 of the 16 tables — enforcement cannot be bypassed by table owner or any role (locked down in `20260607000001`). **Exception:** `rate_limits` (created `20260809000002`) has RLS but is **not** FORCE'd — it has no policies, privileges `REVOKE`d from `anon`/`authenticated` (migration header comment), and is reachable only via the `check_rate_limit` SECURITY DEFINER function.

### Privacy-zone fog of war (on device)
The `public_trails` view is strictly "public, non-expired" — it has **no**
spatial filter any more (`20261123000003`). The client fetches plaintext public
points and hides anything inside one of the viewer's active zones
(`PrivacyZoneEvaluator`, `lib/features/map/utils/privacy_zone_evaluator.dart`).
The server never learns a zone's location or radius.

## Error Handling & Resilience

| Layer | Strategy |
|-------|----------|
| **AppLogger** | Centralized logging to console + file (`hakuy_debug.log`). In release, DEBUG/INFO are compiled out — only WARN/ERROR/EMERGENCY are enqueued and flushed every 2s. `emergency()` flushes immediately; `flushSync()` force-drains. Crash recovery: `markCrash()` writes a `.marker` file (`hakuy_crash.marker`) at crash time; on next launch, `_checkCrashMarker()` recovers it into `hakuy_crash.log`. |
| **Global Error Handlers** | `FlutterError.onError` and `PlatformDispatcher.instance.onError` catch all unhandled errors, log to file, present visible error UI. |
| **GPS** | Permission denial gracefully stops tracking. Stream errors caught in `onError` handler. |
| **Barometer** | If unavailable, inner try-catch prevents crash; altitude stays 0, slope stays 0. Requires `NSMotionUsageDescription` in iOS `Info.plist`. |
| **Error Mapping** | `ObjectX.toAppError()` (`lib/core/extensions/error_mapper.dart:10`) — extension on `Object` mapping `AuthException` (code-driven, gotrue 2.26.0 catalog) and `PostgrestException` (`PGRST301`→Unauthorized, `23503`/`23505`→Validation, `42501`→Permission, `28*`→Network, `42*`→Server), plus `FormatException`→Validation and `SocketException`/`HttpException`→Network; unknown codes fall through to `ServerError`. |
| **Network** | No general HTTP/storage auto-retry: `StorageClientOptions.retryAttempts` defaults to `0` (supabase-2.14.0, `supabase_client_options.dart:34`) and the app's `Supabase.initialize` (`lib/shared/services/supabase_config.dart:36`) sets no retry options. Only the auth layer is resilient: `autoRefreshToken: true` (supabase_config.dart:41) with GoTrue's internal retry of token refresh on `AuthRetryableFetchException` (gotrue-2.26.0 `gotrue_client.dart:1293`). 
| **DB Reads** | `try/catch` in notifiers; error string stored in state. |
| **Avatar Upload** | Magic-byte validation (`UploadValidator`), isolate-first processing (`ImageProcessor`), exponential-backoff retry, cache-busted URLs; backend bucket has 5MB limit. |
| **Theme Prefs** | If `SharedPreferences` fails, falls back to `auto`. |
| **Tracking Session** | Session flags in `flutter_secure_storage` (`TrackingSecureStore`); point buffer in a file WAL (`TrackingPointStore`); rehydrated on crash recovery. |
