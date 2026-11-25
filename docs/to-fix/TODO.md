# Hakuy Security & Quality Audit — TODO

**Generated**: 2026-07-23
**Branch**: `fixes`
**Last Updated**: 2026-11-22 — Waves 1 and 2 complete (all S-* findings fixed). Two
post-audit follow-ups landed: `create_group_atomic` grant hygiene + the feed
keyset index (S-DB-011 / S-SOC-011, migration `20261122000001`). Remaining open
work is ALLC-SEC-001's attestation/telemetry half (below).

## Legend

| Icon | Meaning |
|------|---------|
| 🔴 **CRITICAL** | Actively exploitable / causes data loss — fix immediately |
| 🟠 **HIGH** | Privacy violation or data corruption — fix this sprint |
| 🟡 **MEDIUM** | Defense-in-depth gap or non-critical bug — backfill |
| 🔵 **LOW** | Edge case or code quality — nice to have |
| ✅ **DONE** | Fix verified and committed |

---

## Supabase / Database Security

### S-DB-001 🔴 `update_daily_prisma_seed()` Callable by Any User
- **Status**: ✅ DONE (migration `20260722000001`)
- **Fix**: SECURITY DEFINER + SET search_path = '' + REVOKE from PUBLIC/anon/authenticated

### S-DB-002 🔴 Prisma Shard Duplication (Cooldown Bypass)
- **Status**: ✅ DONE (commit `e6d2844`)
- **Fix**: Single atomic `collect_prisma()` RPC + Dart client updated
- **Migration**: `20260722000002_collect_prisma.sql`
- **Test**: `test/opt-016-collect-prisma.sh`

### S-DB-003 🔴 `group_members` Self-Promotion to Admin (No WITH CHECK)
- **Status**: ✅ DONE (migration `20260723000001`)
- **Fix**: BEFORE UPDATE trigger + session variable gating blocks direct role/identity column changes. `group_members_insert_self` and `group_members_insert_admin` now require `role = 'member'::group_role`. SECURITY DEFINER RPCs (`set_member_role`, `transfer_admin`, `promote_next_admin`) set `app.allow_role_change` before modifying roles.
- **Migration**: `20260723000001_fix_group_members_self_promotion.sql`
- **Test**: `test/opt-017-group-members-rls.sh`

### S-DB-004 🔴 `friendships` UPDATE No WITH CHECK (Force-Accept Friend Request)
- **Status**: ✅ DONE (migration `20260724000001`)
- **Fix**: Split `friendships_update_own` into two policies (`friendships_update_addressee_accept` + `friendships_update_block`) with WITH CHECK. BEFORE UPDATE trigger prevents identity column changes. CHECK constraint prevents self-friending. UNIQUE INDEX on LEAST/GREATEST prevents direction-agnostic duplicates.
- **Migration**: `20260724000001_fix_friendships_force_accept.sql`
- **Test**: `test/opt-018-friendships-force-accept.sh`

### S-DB-005 🔴 `promote_next_admin()` No Auth Check + Double Promotion Bug
- **Status**: ✅ DONE (migration `20260725000001`)
- **Fix**: Added auth.uid() check (co_admin can only exclude self). Replaced RANDOM() with joined_at ASC (deterministic). Removed explicit calls from kick_member/leave_group — rely solely on trigger. Fixed handle_admin_deletion() with cascade-delete guard. Fixed group_members_delete_admin RLS (co_admin cannot delete group_admin). Added REVOKE/GRANT for kick_member, leave_group, promote_next_admin (S-DB-011 partial).
- **Migration**: `20260725000001_fix_promote_next_admin.sql`
- **Test**: `test/opt-019-group-promote-rls.sh` (42 tests, all passed)
- **Regression**: opt-017 (16/16) + opt-018 (15/15) — all passed

### S-DB-006 🔴 `setMemberRole` Co-Admin Can Promote Self to Admin
- **Status**: ✅ DONE (migration `20260726000001`)
- **Fix**: Full role hierarchy with FOR UPDATE (TOCTOU prevention). group_admin can set any role except self-demotion. co-admin limited to setting `member` on regular members only. Self-targeting blocked. Proper REVOKE/GRANT.
- **Migration**: `20260726000001_fix_set_member_role_hierarchy.sql`
- **Test**: `test/opt-020-set-member-role-rls.sh` (40 tests, all passed)
- **Regression**: opt-017 (16/16) + opt-019 (42/42) — all passed

### S-DB-007 🔴 Anonymous User Enumeration (user_search_view)
- **Status**: ✅ DONE (migration `20260727000001`)
- **Fix**: `REVOKE ALL ON public.user_search_view FROM anon;` — anon no longer can query user profiles. Dart SocialService.searchUsers() always requires auth token.
- **Migration**: `20260727000001_revoke_anon_user_search_view.sql`
- **Test**: `test/opt-013-social-nplus1.sh` (15/15 passed, TEST 4 verifies anon rejection)

### S-DB-008 🟠 `businesses` Table Exposes PII
- **Status**: ✅ DONE (migration `20260728000001`)
- **Fix**: Create `businesses_public` security_barrier view; REVOKE SELECT on table from anon/authenticated.
- **Migration**: `20260728000001_fix_businesses_pii.sql`
- **Test**: opt-001-rls-security.sh (tests A2-A4)

### S-DB-009 🟠 `groups` UPDATE Policy No WITH CHECK
- **Status**: ✅ DONE (migration `20260729000001`)
- **Fix**: BEFORE UPDATE trigger (`prevent_groups_column_change()`) with `pg_trigger_depth() = 0` guard blocks changes to `id` and `created_by_user_id`. Policy `groups_update_admin` recreated WITH CHECK for defense-in-depth — re-verifies admin/co-admin status on the new row values. Identity columns immutability enforced by trigger (only mechanism that can reference old row values).
- **Migration**: `20260729000001_fix_groups_update_policy.sql`
- **Test**: `test/opt-021-groups-update-rls.sh` (15 tests, all passed)
- **Regression**: opt-017 (16/16) + opt-019 (42/42) + opt-020 (40/40) — all passed

### S-DB-010 🟡 Deprecated `auth.role()` in Storage Policies
- **Status**: ✅ DONE (migration `20260730000001`)
- **Fix**: Storage INSERT policies: `auth.role() = 'authenticated'` → `TO authenticated` + path ownership check. Avatars: `(storage.foldername(name))[1] = auth.uid()::text`. Ride photos: EXISTS check against `rides` table. UPDATE/DELETE: changed from `owner` (always NULL) to `owner_id` (set by Storage API). All three buckety policies updated for both `avatars` and `ride_photos`.
- **Migration**: `20260730000001_fix_storage_policies_auth_role.sql`
- **Test**: `test/opt-022-storage-policies-rls.sh` (16 tests, all passed)
- **Regression**: opt-001 (39/39) — all passed

### S-DB-011 🟡 SECURITY DEFINER Functions Executable by PUBLIC
- **Status**: ✅ DONE (migration `20260805000001` + commit `7363030`)
- **Fix**: All 8 SECURITY DEFINER functions now have REVOKE ALL FROM PUBLIC/anon + GRANT EXECUTE TO authenticated:
  - `20260725000001` (S-DB-005): promote_next_admin, kick_member, leave_group, handle_admin_deletion (trigger fn — no grant)
  - `20260726000001` (S-DB-006): set_member_role
  - `20260805000001`: get_group_members, invite_member, transfer_admin (the remaining 3)
- **Test**: `test/opt-024-sec-definer-public.sh`

### S-DB-012 🟡 Unrestricted Upload Paths (Storage Buckets)
- **Status**: ✅ DONE (covered by S-DB-010 migration `20260730000001`)
- **Fix**: Enforced `(storage.foldername(name))[1] = auth.uid()::text` in avatars INSERT policy and ride ownership EXISTS check in ride_photos INSERT policy — both applied in S-DB-010. Dart client uploads already follow `{user.id}/{filename}` convention.

### S-DB-013 🟡 No Self-Friendship or Duplicate Protection
- **Status**: ✅ DONE (covered by S-DB-004 migration `20260724000001`)
- **Fix**: CHECK (requester_id <> addressee_id) + UNIQUE INDEX on LEAST/GREATEST.

### S-DB-014 🔵 `public_trails` View Without `security_invoker`
- **Status**: ✅ DONE (migration `20260731000001`)
- **Fix**: Added `WITH (security_invoker = true)` to both `public_trails` and `user_search_view`. `user_search_view` keeps its existing `security_barrier = true`. Defense-in-depth: ensures caller RLS is respected on underlying tables.
- **Migration**: `20260731000001_fix_views_security_invoker.sql`
- **Test**: opt-001 (39/39) + opt-013 (15/15) — all passed

### S-DB-015 🔵 `handle_admin_deletion()` Trigger Function Directly Callable
- **Status**: ✅ DONE (migration `20260801000001`)
- **Fix**: `REVOKE ALL ON FUNCTION public.handle_admin_deletion() FROM PUBLIC, anon, authenticated;` — defense-in-depth (function references OLD, already safe outside trigger context).
- **Migration**: `20260801000001_fix_revoke_handle_admin_deletion.sql`
- **Regression**: opt-017 (16/16) + opt-019 (42/42) — all passed

### S-DB-017 🔵 No Data Integrity Constraints on `rides`
- **Status**: ✅ DONE (migration `20260802000001`)
- **Fix**: Added 7 CHECK constraints with IS NULL guard for in-progress rides: `ended_at > started_at`, `distance_m >= 0`, `duration_s >= 0`, `avg_speed_kmh >= 0`, `max_speed_kmh >= 0`, `elevation_gain_m >= 0`, `status IN ('casual', 'active', 'completed')`.
- **Migration**: `20260802000001_fix_rides_data_integrity_constraints.sql`
- **Regression**: opt-001 (39/39) — all passed

---

## Flutter App Security

### S-APP-001 🔴 PII Leak via debugPrint in Release Mode
- **Status**: ✅ DONE
- **Fix**: Added `foundation.kReleaseMode` guard to existing `foundation.debugPrint` override in `main.dart:156` — suppresses all `[SplashDebug]` prefixed messages in release mode. Catches all 43 debugPrint calls across `main.dart`, `app_router.dart`, `splash_screen.dart`, and `auth_provider.dart` with a single change point.

### S-APP-002 🔴 Time Obfuscation Advertised but Not Implemented
- **Status**: ✅ DONE (bundled in commit `9dafb14` — S-APP-007; setting wiring completed 2026-08-10)
- **Fix**: Apply at DISPLAY time (not storage): exact timestamps for owner, obfuscated ±N min for external viewers.
  - `TimeObfuscation.obfuscate()` — FNV-1a seeded via the shared `fnv1a32` util (S-CQ-013 fix; `lib/shared/utils/time_obfuscation.dart`)
  - `ride_detail_sheet.dart:204-216` — `!isOwner` gates `TimeObfuscation.obfuscate()` with ride_id seed; window = the **ride author's** `timeObfuscationMinutes` (loaded via `friendProfileProvider`, fallback `AppConstants.defaultTimeObfuscationMinutes` = 30)
  - `feed_screen.dart:266-276` — `TimeObfuscation.obfuscate()` on feed item `createdAt` with item.id seed; window = the **post author's** `timeObfuscationMinutes` (same provider + fallback)
  - `SocialService.getUserProfile` selects `time_obfuscation_minutes` so the author's setting is available at both display sites
  - Owner profile view (`isOwner: true`) retains exact timestamps
  - Duration/aggregate calculations unaffected (use `duration_s` from DB)

### S-APP-003 🟠 No Server-Side GPS Validation for Ride Data
- **Status**: ✅ DONE (migration `20260803000001`)
- **Fix**: Added 9 CHECK constraints on `rides` + `trail_segments` with IS NULL guard:
  - `rides`: distance_m ≤ 600 km, duration_s ≤ 86 400 s, avg_speed_kmh ≤ 70, max_speed_kmh ≤ 120, elevation_gain_m ≤ 10 000 m, max_speed_kmh ≥ avg_speed_kmh
  - `trail_segments`: speed_kmh [0, 120], slope_pct [-45, 45], intensity [0, 100]
- **Migration**: `20260803000001_fix_gps_validation_limits.sql`
- **Test**: `test/opt-023-gps-validation-limits.sh` (17 tests, all passed)
- **Regression**: opt-001 (39/39) — all passed, flutter unit tests (222/222) — 1 pre-existing env failure unchanged

### S-APP-004 🟠 OTP Rate Limiting Is Client-Side Only
- **Status**: ✅ DONE
- **Fix**: Hash email with SHA-256 for SharedPreferences key (`_hashedEmail` getter using `sha256.convert(utf8.encode(email))`). Primary defense is Supabase's built-in server-side OTP limits (30 OTPs/hr project-wide, 60s per-user cooldown, 360 verify/hr per IP — all confirmed via official docs). `crypto` package added to `pubspec.yaml`.

### S-APP-005 🟠 Privacy Zone Radius Has No Upper Bound
- **Status**: ✅ DONE
- **Fix**: Client-side clamp to 5000m in `privacy_zones_screen.dart` (dialog input) + `privacy_zone_provider.dart` (provider insert). DB CHECK constraint (`radius_m > 0 AND radius_m <= 5000.0`) from migration `20260721000001`. `AppConstants.maxPrivacyZoneRadiusMeters = 5000.0` constant defined and used as single source of truth.

### S-APP-006 🟠 User Input Stored Without Sanitization
- **Status**: ✅ DONE
- **Fix**: `InputSanitizer` utility with NFKC normalization (`unorm_dart`), control char stripping, and length clamping. Applied at all 5 trust boundaries (profile_provider, planned_route_provider, privacy_zone_provider, friends_groups_provider, tracking_engine). DB CHECK constraints (`20260804000001`) as authoritative backstop on profiles.display_name, rides.name/description, planned_routes.name/description, groups.name/description, privacy_zones.name.

### S-APP-007 🟡 File Uploads Lack Magic Byte Validation
- **Status**: ✅ DONE
- **Fix**: `UploadValidator` utility checks magic bytes for JPEG/PNG/WebP/HEIC before processing. Applied in `tracking_engine.dart` (ride photos) and `profile_provider.dart` (avatar upload). Dangerous fallback path ("upload as-is" on decode failure) removed — invalid images are rejected with ValidationError instead.

### S-APP-008 🟡 Session Recovery Stores Activity State in Plaintext
- **Status**: ✅ DONE
- **Fix**: `TrackingSecureStore` created with `flutter_secure_storage` backend (Android EncryptedSharedPreferences / iOS Keychain). Three keys migrated from SharedPreferences: `tracking_in_progress`, `tracking_was_paused`, `tracking_started_at`. `tracking_engine.dart` uses `TrackingSecureStore` for all reads/writes. `pendingRecoveryRideId` is in-memory via Riverpod StateProvider (no persistence needed). Dead `pendingRecoveryRideId` constant removed from `SharedPrefsKeys`.
- **Note (low priority):** `SharedPrefsKeys.onboardingComplete` (`shared_prefs_keys.dart:16`) is **still dead** — never read or written anywhere in `lib/` (onboarding state lives in the DB column `profiles.onboarding_complete`); it is only referenced by `test/constants/shared_prefs_keys_test.dart` for key-naming validation. Candidate for removal alongside the dead `pendingRecoveryRideId` constant.

### S-APP-009 🟡 Ride Privacy Default Not Enforced at Save Time
- **Status**: ✅ DONE
- **Fix**: Three-layer enforcement: (1) `makeRidePublic(force: false)` checks profile default in Dart engine — downgrades to private save if `always_private`. (2) DB trigger `enforce_ride_privacy_default()` (`20260721000002`) reads `is_public_by_default` and forces `is_public=false` if `always_private` and no override. (3) Explicit "Publish" button in `RideSummaryScreen` passes `force=true` with `override_privacy_default=true`.

### S-APP-010 🔵 Any Auth Error Redirects to Login (Transient Error Logs Out)
- **Status**: ✅ DONE
- **Fix**: Router redirect error handler now checks error type via `e.toAppError()`. Only `UnauthorizedError` (session expired, invalid JWT) triggers redirect to `/login`. `NetworkError`, `ServerError`, `RateLimitError`, and other transient errors return `null` — user stays on current screen. Uses existing `AppError` hierarchy and `ObjectX.toAppError()` mapper.

---

## Tracking Engine

### S-TRK-001 🔴 Complete GPS Data Loss on App Kill
- **Status**: ✅ DONE
- **Fix**: Three-layer persistence:
  - `TrackingPointStore` — file-based JSON persistence for `_pointBuffer` using `path_provider`
  - Dart side: persist on every `_emitState()`, first GPS tick (write-ahead log), and every 50-point threshold. `_hydrateFromRecovery()` loads persisted points and rebuilds distance/max-speed/elevation/kalman state. Persisted points cleared on `stopTracking()` and `discardRide()`.
  - iOS native: flush to file on every `didUpdateLocations` batch (not every 10). Added `getRecoveryPositions()` method that loads from file without clearing. Added `applicationWillTerminate` observer (`handleAppWillTerminate` selector, `AppDelegate.swift`) for final flush.
  - Splash screen differentiates paused vs active recovery (`recovery_paused` / `recovery`).
  - Map screen discard handler clears `TrackingPointStore`.

### S-TRK-002 🔴 Distance Accumulates While Tracking Is Paused
- **Status**: ✅ DONE (bundled in commit `acd917b` — S-TRK-001)
- **Fix**: Added `if (prevState.status != TrackingStatus.active) return;` at top of `_processRawPosition` — GPS positions received while paused are silently dropped instead of being accumulated into `_pointBuffer` and `distanceMeters`. Tests: 240/241 pass (1 pre-existing).

### S-TRK-003 🔴 Speed from Geolocator Can Be -1.0 (Corrupts Averages)
- **Status**: ✅ DONE (bundled in commit `f2e6b7f` — S-TRK-009/010)
- **Fix**: Guard against negative values + compute delta-distance/delta-time fallback speed.
- **Implementation**: `tracking_engine.dart` — 3 changes:
  1. Added `_lastRawLat`, `_lastRawLng`, `_lastRawTimestamp` fields tracking raw GPS position pre-Kalman for delta computation
  2. `_processRawPosition()`: if `speedMs < 0 || speedMs ≥ 100`, compute speed from `Geolocator.distanceBetween(last raw, current raw) / time_delta`, clamped to [0, 360 km/h]
  3. `_hydrateFromRecovery()`: seeds raw position tracking from last recovered point so delta fallback works immediately after crash recovery
- **Test**: 239/240 unit tests pass (1 pre-existing env failure), all 16 tracking engine tests pass

### S-TRK-004 🔴 iOS `_processNativePositions` Silent Deadlock
- **Status**: ✅ DONE (commits `f2e6b7f` + `768e218`)
- **Fix**: Add `.timeout(const Duration(seconds: 5))` to `getPositions()` future.
- **Commit**: engine-side timeout in `f2e6b7f`; MethodChannel-level timeout in `ios_location_service.dart` in `768e218` (both layers committed).
- **Implementation**: Two layers of defense:
  1. `ios_location_service.dart:21` — `.timeout(5s)` inside `getPositions()` so ALL callers are protected
  2. `tracking_engine.dart:412` — `.timeout(5s)` in the `_processNativePositions` future chain before `.then()`
  Either layer alone catches the deadlock: the `TimeoutException` flows into `.catchError()`, and `.whenComplete()` resets `_processingNativePositions` to `false`.
- **Test**: 239/240 unit tests pass (1 pre-existing env failure)

### S-TRK-005 🟠 Kalman Filter Is Position-Only (No Velocity State)
- **Status**: ✅ DONE (bundled in commit `f2e6b7f` — S-TRK-009/010)
- **Fix**: Store RAW GPS in TrackPoint, use 4-state constant-velocity Kalman for live display only.
- **Implementation** (3 changes in `tracking_engine.dart`):
  1. **Raw GPS in TrackPoint** (`:415`): TrackPoint now stores the raw `latitude`/`longitude` GPS params instead of Kalman-filtered `_kfLat`/`_kfLng`. Persisted trail data retains original accuracy with zero filter lag.
  2. **4-state constant-velocity Kalman** (`:290-330`): Predict step `_kfLat += _kfVLat * dt` reduces position lag. Velocity `_kfVLat`/`_kfVLng` updated post-measurement via steady-state β = α²/(2−α). `_lastKalmanTimestamp` drives variable-dt prediction with [10ms, 60s] sanity clamp.
  3. **Hydrate recovery** (`:529-534`): Seeds `_kfLat`/`_kfLng` from last recovered point, zeros velocity, clears timestamp so first tick reinitializes cleanly.
- **Test**: 239/240 unit tests pass (1 pre-existing env failure)

### S-TRK-006 🟠 Barometric Altitude Ungrounded (±80m Systematic Error)
- **Status**: ✅ DONE (bundled in commit `f2e6b7f` — S-TRK-009/010)
- **Fix**: Calibrate baro offset against first valid GPS altitude on startup.
- **Implementation** (`tracking_engine.dart`):
  1. Added `_baroCalibrated`, `_baroOffset`, `_lastRawPressure` fields (lines 127-131)
  2. `_calibrateBaroFromGps(double gpsAltitude)` method (lines 955-971): guards against out-of-range altitudes and deferred calibration if no baro reading yet. Computes `_baroOffset = gpsAltitude - _pressureToAltitude(_lastRawPressure)` on first valid GPS altitude and logs the result. Subsequent GPS ticks are no-ops.
  3. Calibration called from both paths: `_onPosition()` for Android (`pos.altitude`) and `_processNativePositions()` for iOS (`p.altitude` from CoreLocation fused GPS+baro)
  4. Barometer stream handler (line 238): applies `_currentAltitude = rawAlt + _baroOffset`. Before calibration, `_baroOffset = 0` — identical to previous behavior. `_lastRawPressure` stored for calibration formula.
  5. Reset on `startTracking()` (lines 181-183)
- **Test**: 239/240 unit tests pass (1 pre-existing env failure)

### S-TRK-007 🟠 Elevation Gain Inflated by Barometer Noise
- **Status**: ✅ DONE (commit `63e9105`)
- **Fix**: Three-layer elevation gain protection:
  - **Layer 1** (Moving average, 5-sample): Applied in barometer handler (`_altitudeWindow`, `_smoothedAltitude`), `_currentAltitude` feeds downstream processing. `AppConstants.altitudeSmoothingWindow = 5`.
  - **Layer 2** (Hysteresis deadband, 2m): `ElevationAccumulator.process()` only counts `dh > AppConstants.altitudeHysteresisMeters` (2.0). Sub-threshold changes treated as noise. Matches Strava industry standard.
  - **Layer 3** (Climb rate rejection, 5 m/s): `ElevationAccumulator.process()` validates `dh/dt <= AppConstants.maxClimbRateMs` (5.0). Sudden pressure spikes rejected.
- **Integration**: `tracking_engine.dart:418` (`_elevationAcc.process(_currentAltitude)`) feeds smoothed altitude into hysteresis+climb-rate accumulator. Recovery hydration (`:544`) also uses `ElevationAccumulator`. All 3 layers cascade: Moving Average → Hysteresis → Climb Rate Rejection.
- **Tests**: `test/shared/utils/elevation_accumulator_test.dart` (17/17 passing) covers all three layers plus real-world scenarios (moderate climb, recovery from spike, computeFromPoints). Tracking engine tests (16/16 passing) verify no regressions. Full suite: 263 total, 0 regressions (1 pre-existing env failure).

### S-TRK-008 🟠 Photo Conversion Blocks UI Thread
- **Status**: ✅ DONE (commit `e79b250`)
- **Fix**: Isolate-first strategy with graceful fallback to Flutter codec.
  - **`ImageProcessor.processToJpeg()`** (`lib/shared/utils/image_processor.dart`): Always tries pure Dart `img.decodeImage()` in `Isolate.run()` first (off main thread). Handles JPEG, PNG, WebP, and any future format the `image` package learns.
  - If pure Dart decode fails (HEIC/unsupported format), falls back to `_processWithFlutterCodec()` — Flutter's `ui.instantiateImageCodec` on main thread, then resize/encode in isolate.
  - Both callers (`tracking_engine.dart:_uploadRidePhotos`, `profile_provider.dart:uploadAvatar`) use the same `ImageProcessor` — no code duplication.
  - No longer branches on file extension — purely format-detection based, future-proof for when `image` package adds HEIC support.
- **Tests**: `test/shared/utils/image_processor_test.dart` (6/6 passing) — JPEG, PNG, WebP, resize, small image, invalid data rejection. Full suite: 263 total, 0 regressions (1 pre-existing env failure).

### S-TRK-009 🟡 Photo Upload Has No Retry Logic
- **Status**: ✅ DONE (committed `f2e6b7f`)
- **Fix**: Exponential backoff retry (3 attempts, backoff [2s, 4s, 8s] capped at 8s). RetryIf: TimeoutException, SocketException, StorageException 5xx only. Test: `test/shared/utils/retry_uploads_test.dart` (10 tests, all passed).

### S-TRK-010 🟡 Pause Does Not Stop GPS (Battery Drain)
- **Status**: ✅ DONE (committed `f2e6b7f`)
- **Fix**: Cancel GPS subscription on pause, restart on resume.

### S-TRK-011 🟡 Point Buffer on iOS Can Grow Unboundedly
- **Status**: ✅ DONE (committed `75b3613`)
- **Fix**: Process in chunks of 15 points with `await Future.delayed(Duration.zero)` between chunks.

### S-TRK-012 🟡 Partial Segment Insert Leaves Orphaned Records
- **Status**: ✅ DONE
- **Fix**: Three-layer solution:
  1. `LineSimplifier` utility: Douglas-Peucker algorithm with 3m tolerance — reduces point count by ~93% on real rides (verified: 41,948 → 2,765 points on 231km ride) while preserving trail shape
  2. Single bulk insert: replaces 20-row batch loop with a single `insert(rows)` call
  3. `_cleanupRide`: explicit `trail_segments` deletion before ride/storage cleanup closes orphan window
- **Files**: `lib/shared/utils/line_simplifier.dart` (new), `lib/core/constants/app_constants.dart` (trailSimplifyEpsilonMeters), `lib/features/tracking/engine/tracking_engine.dart` (_insertAllSegments + _cleanupRide)
- **Test**: 277/278 unit tests pass (1 pre-existing env failure). Real-world validation: 93.4% point reduction on longest ride (231km, 41,948pts → 2,765pts, 86ms processing time).

### S-TRK-013 🟡 `hasActiveRide()` Doesn't Differentiate Paused vs Active
- **Status**: ✅ DONE (bundled in commit `acd917b` — S-TRK-001)
- **Fix**: `splash_screen.dart` now reads `TrackingSecureStore.wasPaused()` before setting `pendingRecoveryRideIdProvider` — sets `'recovery_paused'` or `'recovery'`. Map screen recovery dialog shows different messages per state.

### S-TRK-014 🔵 iOS Native Flush Is Asynchronous — Data Window on Stop
- **Status**: ✅ DONE (bundled in commit `acd917b` — S-TRK-001)
- **Fix**: Atomic `stopAndGetPositions()` — single MethodChannel round-trip that stops the native manager, drains the buffer, clears it, and persists synchronously on the serial queue. Implemented in `ios_location_service.dart` + `AppDelegate.swift`, used by `TrackingNotifier.stopTracking()`.

---

## Social Features

### S-SOC-001 🔴 TOCTOU in `blockUser`
- **Status**: ✅ DONE (migration `20260806000001`)
- **Fix**: Atomic `block_user(p_target_id UUID)` SECURITY DEFINER RPC — single transaction deletes existing friendship in either direction then inserts blocked row. Replaces 3-round-trip Dart code (SELECT→DELETE→INSERT) with one `rpc('block_user')` call.
- **Migration**: `20260806000001_fix_block_user_atomic.sql`
- **Dart**: `social_service.dart:blockUser` — replaced with single `SupabaseConfig.client.rpc('block_user', params: {'p_target_id': userId})`
- **Test**: 278/279 unit tests pass (1 pre-existing env failure). Anon EXECUTE revoked. Only authenticated can call.

### S-SOC-002 🔴 Mutual `sendFriendRequest` Race — Duplicate Pending Rows
- **Status**: ✅ DONE (migration `20260807000001`)
- **Fix**: Atomic `send_friend_request(p_target_id UUID)` SECURITY DEFINER RPC that detects mutual pending requests and auto-accepts both. Returns status string ('sent', 'accepted', 'already_friends', etc.) so Dart client shows appropriate UI. Mutual auto-accept shows a dialog: "{name} already sent you a friend request. You are now friends!".
- **Migration**: `20260807000001_fix_send_friend_request_atomic.sql`
- **Dart**: `social_service.dart:sendFriendRequest` — single RPC call. `search_screen.dart` + `public_profile_screen.dart` — handle 'accepted' status with mutual request dialog. Localization strings added to all 18 ARB files.
- **Test**: 278/279 unit tests pass (1 pre-existing env failure). Anon EXECUTE revoked. Only authenticated can call.

### S-SOC-003 🔴 No Feed Payload Validation + Payload Type Crash
- **Status**: ✅ DONE (commit `a2d60aa`, migration `20260808000001`)
- **Fix**: Three-layer defense-in-depth:
  - **Layer 1 (DB)**: CHECK constraint `social_feed_payload_check` — validates JSONB structure per type (`ride_complete`: ride_id/distance_m/duration_s; `prisma_earned`: rarity). `jsonb_typeof` enforces correct types.
  - **Layer 2 (Dart)**: `SocialFeedValidator.validatePayload()` in `social_feed_provider.dart` — pre-insert validation throws `ValidationError` before any DB call.
  - **Layer 3 (Model)**: `FeedItem._parsePayload()` — custom Freezed `@JsonKey(fromJson:)` handler safely converts any JSONB value (null, array, scalar) to empty `Map`. No `_CastError` on malformed payloads.
- **Migration**: `20260808000001_fix_social_feed_payload_validation.sql`
- **Tests**: `test/shared/models/feed_item_test.dart` (7 tests) + `test/features/social/services/social_feed_validator_test.dart` (10 tests) + schema constant test — all passed. Full suite: 294/295 (1 pre-existing env failure).

### S-SOC-004 🔴 Unsafe Type Cast + `DateTime.parse` Without Validation
- **Status**: ✅ DONE
- **Fix**: Safe row parsing in `social_service.dart` — public static `cleanRow`/`cleanMap` (row itself if `Map<String, dynamic>`, `cast<String, dynamic>()` if plain Map, null otherwise — never throw) and `parseTimestamp` (`DateTime.tryParse`, null on invalid/missing — **no** `DateTime.now()`/epoch fallback). `getFriendRequests()` now returns `FriendRequestsResult{requests, dropped}`: rows are built only when `cleanRow` yields a map, `friendship_id`/`user_id` are non-empty Strings and `created_at` parses; every failing row is skipped, counted in `dropped` and warn-logged. All row/join casts in the file rerouted through the helpers (getFriendshipStatus, getBlockedUsers, getGroup, getMyGroups, getGroupMembers, getGroupInvites, getUserProfile). Provider surfaces `FriendsGroupsState.warnings` (`'friend_requests_partial'` when `dropped > 0`); `RequestsScreen` + `FriendsTab` render a non-blocking `PartialDataBanner` (new `lib/features/social/widgets/partial_data_banner.dart`). 2 new l10n keys (`dataNotLoaded`, `friendRequestsNotLoaded`) in all 18 ARB files.
- **Test**: `test/social/services/row_parsing_test.dart` — cleanRow/cleanMap/parseTimestamp matrix (valid/invalid/null/scalar/List/plain-Map, invalid → null, never a fabricated DateTime) + FriendRequestsResult fields.

### S-SOC-005 🟠 Feed Refresh Uses Client Clock (Skips/Duplicates Items)
- **Status**: ✅ DONE
- **Applied:** commit `942ff4c`
- **Fix**: Feed refresh is now strictly pull-to-refresh ONLY (never automatic) and server-anchored — the query cursor always comes from the newest server item, never the client clock:
  - Removed the 15s throttle and `lastFetchedAt` client-clock field entirely (`SocialFeedState`, constructor, `copyWith`, and all assignments) — every explicit pull always hits the server, so clock skew can never skip or duplicate items.
  - New public pure helper `feedRefreshCursor(state)` — newest server item's `createdAt` (items kept sorted newest-first), `null` for an empty feed (refresh becomes a no-op with zero network calls); `DateTime.now()` no longer appears anywhere in the query path.
  - New public pure helper `mergeFeedItems({existing, incoming})` — id-dedup with first-occurrence-wins (incoming is newest), sorted by `createdAt` desc with `id` desc as deterministic tie-breaker; used by both `refresh()` and `_fetchPage` (loadMore is dedup-safe too).
  - UTC serialization: refresh cursor serialized with `since.toUtc().toIso8601String()` for `.gt()`; loadMore compound cursor uses `lastItem.createdAt.toUtc().toIso8601String()`.
  - Refresh fetch is deliberately **unbounded** (no `.limit`): a truncated refresh would permanently hide items between the newest page and the previous cursor — unreachable by loadMore, which only walks backwards. Refresh is user-initiated and infrequent, so payload is naturally bounded by community activity.
  - Invariant documented on `refresh()`: callers are the two `RefreshIndicator.onRefresh` handlers in `feed_screen.dart` (lines ~187 and ~205).
- **Test**: `test/features/social/providers/social_feed_provider_test.dart` (13 tests, `MockClient` + real `ProviderContainer`) — T1 server-anchored cursor (`created_at=gt.2026-07-30T12:00:00.000Z`, never `DateTime.now()`), T2 no 15s throttle (two immediate refreshes → two requests), T3 id-dedup merge, T4 empty feed no-op (zero requests), T5 order + UTC loadMore cursor, T6 pure-helper units, T7 unbounded refresh (25 new items → all present, no `limit` param). Full suite: 324/324 (no failures).

### S-SOC-006 🟠 Blocked Users See Blocker's Feed + Route Geometry
- **Status**: ✅ DONE (migration `20260809000001`, commit `aecd4d4`; test `opt-025-feed-blocklist.sh` 21/21)
- **Fix**: `social_feed_safe` security view (security_barrier + security_invoker) with 2-direction blocklist anti-join; Dart feed queries rerouted through it. Direct-table leak closed by recreating `social_feed_select_public` policy with the same anti-join.

### S-SOC-007 🟠 No Rate Limiting on User Search (Enumeration)
- **Status**: ✅ DONE (migration `20260809000002`, commit `e786183`; test `opt-026-search-rate-limit-block-filter.sh` 12/12)
- **Fix**: `rate_limits` table (deny-all RLS) + `check_rate_limit()` atomic fixed-window bucket (30 calls / 10 min) + `search_users()` SECURITY DEFINER RPC.

### S-SOC-008 🟠 In-Memory Block Filter After DB Query
- **Status**: ✅ DONE (migration `20260809000002`, commit `e786183`)
- **Fix**: Received-block filter moved into `user_search_view` (NULL-safe `WHERE NOT COALESCE(...)` — non-friends stay visible, blocker still finds blocked user); LIMIT operates on the final visible set.

### S-SOC-009 🟡 Memory Exhaustion via Crafted EWKB with 100k Points
- **Status**: ✅ DONE (commit `1a9da72`; tests in `geography_parser_test.dart`)
- **Fix**: Cap lowered to 10,000 points in both EWKB + GeoJSON paths (checked before allocation); coordinate bounds validation (lat ∉ [-90,90], lng ∉ [-180,180], NaN/Inf rejected → whole parse fails).

### S-SOC-013 🟡 Route Geometry Access Directly from `rides` Table
- **Status**: ✅ DONE (migration `20260809000001`, commit `aecd4d4`)
- **Fix**: Blocklist anti-join added to `rides_select_public` RLS policy; `ride_route_preview.dart`/`ride_detail_sheet.dart` need no Dart change (RLS covers them).

### S-SOC-014 🔵 Orphaned Admin Trigger During Cascade Delete
- **Status**: ✅ DONE (migration `20260725000001` — S-DB-005)
- **Fix**: `handle_admin_deletion()` now guards with `IF EXISTS (SELECT 1 FROM groups WHERE id = OLD.group_id)` before promoting — silent no-op when the group is cascade-deleted.

---

## Flutter Code Quality

### S-CQ-001 🔴 `_suppressAuthEvents` Race Condition
- **Status**: ✅ DONE (commit `1864bf2`)
- **Fix**: Replaced with monotonic `_authTxId`/`_settledTxId` transaction counter; every state-mutating op re-checks after each await (last-writer-wins); `verifyOtp` catch re-checks after `signOut` (residual race closed in remediation).

### S-CQ-002 🔴 Session Recovery Uses `.first.timeout(5s)` — Always Fires
- **Status**: ✅ DONE (commit `391ac82`)
- **Fix**: Wait gated on session EXPIRY (`currentUser != null && session.isExpired`) — verified against gotrue 2.26.0 source; no dead delay on unexpired/logged-out cold starts. (Audit's literal `currentUser == null` snippet was flawed; verifier confirmed the expiry-gate is correct.)

### S-CQ-003 🔴 `build()` Stream Listener Leaks (No `ref.onDispose`)
- **Status**: ✅ DONE (commit `1864bf2`)
- **Fix**: `_authSub` + `ref.onDispose(() => _authSub?.cancel())`; single assignment via `??=` inside the listener-setup guard.

### S-CQ-004 🔴 `_initAutoSave` Silently Drops Ride When Profile Loading
- **Status**: ✅ DONE (commit `32b2a1b`; tests `ride_summary_screen_test.dart`)
- **Fix**: `await ref.read(profileProvider.future)` in try/catch — error falls back to manual form with prefilled title, ride never dropped.

### S-CQ-005 🟠 OTP Auto-Verify Fires on Every 6th Character (Wastes Rate Limits)
- **Status**: ✅ DONE (commit `fb5ede7`; tests `otp_auto_verify_test.dart`)
- **Fix**: Pure `shouldAutoVerify(prevLength, newLength, loading, blocked)` transition detection (prevLength < 6 → 6, not loading, not blocked); `_lastLength` reset on resend.

### S-CQ-006 🟠 `_profileCache` Never Invalidated (FriendsTab)
- **Status**: ✅ DONE (commit `94a29df`; tests `friend_profile_provider_test.dart`)
- **Fix**: `friendProfileProvider` — `FutureProvider.autoDispose.family<Profile?, String>`; invalidated on pull-to-refresh.

### S-CQ-007 🟠 `geography_parser` Returns `LatLng(0,0)` for ALL Failures
- **Status**: ✅ DONE (commit `1a9da72`; tests `geography_parser_test.dart`)
- **Fix**: `parseGeography` returns `LatLng?` — every failure path returns null with warn log; models (`PrismaItem`/`PitStop`/`PublicTrailSegment`) nullable; all consumers null-guarded.

### S-CQ-008 🟠 `error_mapper` Over-Captures as `UnauthorizedError`
- **Status**: ✅ DONE (commit `f1daf58`; tests `error_mapper_test.dart`)
- **Fix**: Exhaustive `AuthException.code` switch over the gotrue 2.26 catalog (~95 codes): rate-limit → `RateLimitError`, session family → `UnauthorizedError`, validation family → `ValidationError`, default → `ServerError` + warn log.

### S-CQ-009 🟡 `incrementLocalShards` Discards Increments on Error State
- **Status**: ✅ DONE (commit `6b38979`; tests rewritten)
- **Fix**: Authoritative-total design — `collectPrisma` returns the RPC's `new_total`; `applyShardTotal` applies monotonic `max(current, total)`, queues totals while unloaded, replays `max(fetched, max queued)` exactly-once. (Round-1 increment-replay double-counted deterministically; verifier-proven, replaced.)

### S-CQ-011 🟡 `_showFatalError` Calls `exit(0)` Without Flushing Logger
- **Status**: ✅ DONE (commit `391ac82`)
- **Fix**: `AppLogger.flushSync()` + `await AppLogger.markCrash('Fatal error')` before `exit(0)`.

### S-CQ-013 🟡 Unicode Seed Hashes May Differ Across Dart SDK
- **Status**: ✅ DONE (commit `d93218c`; tests `fnv1a_test.dart` + `prisma_generator_test.dart`)
- **Fix**: Shared `fnv1a32` util (lib/shared/utils/fnv1a.dart) replaces `seed.hashCode` in `PrismaGenerator`; `TimeObfuscation` reuses it. Prisma positions shift (approved product decision); ids/cooldowns unaffected.

### S-CQ-017 🔵 `seed_provider` Hardcoded Peru Offset (-5 Hours)
- **Status**: ✅ DONE (migration `20260809000003`, commit `6ef8c4c`; tests `seed_provider_test.dart`)
- **Fix**: Game day defined in UTC (`seedDateString(DateTime.now().toUtc())`); cron moved to 00:01 UTC via `cron.alter_job`. (Approved product decision.)

### S-CQ-010 🟡 Multiple State Updates Per GPS Tick (Excessive Rebuilds)
- **Status**: ✅ DONE (commit `ba8affa`; tests `tracking_state_test.dart`)
- **Fix**: `TrackingState` `==`/`hashCode` — scalar display fields by value, `points`/`lastRide` by identity (no O(n) deep compare). Riverpod 3 `updateShouldNotify` uses `==`, so value-redundant emissions no longer rebuild consumers.

### S-CQ-012 🟡 Background Permission Re-Requests Foreground Unnecessarily
- **Status**: ✅ DONE (commit `b73a4bc`; tests `location_permission_service_test.dart`)
- **Fix**: Split flows — `ensureBackgroundPermission` assumes foreground granted, makes a single upgrade request gated by pure `shouldRequestBackground`; Android 11+ settings-redirect flow preserved.

### S-CQ-016 🔵 invite_screen Sequential Calls Without Error Handling
- **Status**: ✅ DONE (commit `33dbe6c`; tests `invite_screen_test.dart`)
- **Fix**: `runMemberInvites` tracks successes/failures with per-user error+stack logging; summary SnackBar via root messenger; 2 l10n keys in all 18 ARB files.

### S-SOC-012 🟡 Double-OR Pattern Inefficient
- **Status**: ✅ DONE (commit `e786183`) — **Dart-only fix**; attribution corrected: migration `20260809000002` contains no AND-of-OR SQL (its header lists only S-SOC-007/008/015)
- **Fix**: Single AND-of-OR `bothDirectionsFilter` (`social_service.dart:78`) across all two-sided friendship queries.

### S-SOC-015 🔵 createGroupAtomic Returns Client Timestamps
- **Status**: ✅ DONE (migration `20260809000002`, commit `e786183`)
- **Fix**: `create_group_atomic` returns `{id, created_at, updated_at}` via `RETURNING`; client uses server timestamps.

### S-CQ-014 🟡 `ride_summary` publish/savePrivate Don't Await Properly
- **Status**: ✅ DONE (commit `32b2a1b`)
- **Fix**: `_publish`/`_savePrivate` wrapped in try/catch with error surfacing, parity with `_initAutoSave`.

---

## AlleyCat — Anti-Cheat / Mock GPS (landed; attestation/telemetry pending)

### ALLC-SEC-001 🟠 Mock/fake GPS can forge AlleyCat check-ins
- **Status**: 🟡 PARTIAL — client + audit layers DONE; attestation + server telemetry PENDING
- **Context**: `alleycat_check_in` is the authority but only receives raw `lat/lng/accuracy`
  from the client. A rooted/emulator device with a mock-location app (Lockito, etc.)
  can teleport every checkpoint and post a finish.
- **Goal**: defense-in-depth so a mischievous player cannot emulate a valid ride, without
  breaking legitimate dev/test flows (gated by `PROD=true`).

**Implemented (industry-standard layered approach):**
1. **Build flag** — `BuildConfig.isProd` / `enforceNoMockLocation` (`lib/core/constants/build_config.dart`),
   injected by `Makefile` (`--dart-define=PROD=$(PROD)`, and `PROD=true` on the signed AAB)
   and the Fastfile TestFlight lane. Dev/QA (`PROD=false`) keeps mock GPS working (Waydroid).
2. **Platform mock flag** — every live fix's `Position.isMocked` (Android `Location.isMock`,
   iOS `isSimulatedBySoftware`) latches the app-wide integrity state.
3. **Native device-integrity probe** — `com.qallariy.hakuy/integrity` MethodChannel:
   Android (`MainActivity.kt`) reports mock-location setting, installed fake-GPS apps
   (package-visibility `<queries>` in the manifest), emulator fingerprint, root (su paths /
   test-keys), developer options, ADB, debuggable, Play installer. iOS (`AppDelegate.swift`)
   reports `isSimulatedBySoftware`, jailbreak, simulator, receipt/debug.
4. **Central gate** — `LocationIntegrityService` + `locationIntegrityProvider`
   (`AlleyCatIntegrityGate`). Hard signals (mock fix/app/setting, emulator, root) forbid
   AlleyCat at EVERY instance in PROD: start, resume, live check-in, finish, plus a red
   banner. Soft signals (dev options/ADB/sideload) are audit-only.
5. **Server recording** — migration `20260910000001_alleycat_integrity.sql`: new
   `alleycat_runs.is_flagged / flag_reasons / integrity_status / last_mock_at`;
   `alleycat_start` accepts `p_integrity JSONB`; `alleycat_check_in` accepts `p_mock BOOLEAN`.
   Client now sends real `accuracy_m` (was hardcoded 0) + the integrity payload.

**Still PENDING (stronger, anti-spoof):**
1. **Device attestation** — Play Integrity (`PLAY_RECOGNIZED` +
   `MEETS_DEVICE_INTEGRITY`) on Android, App Attest / DeviceCheck on iOS, verified
   by an Edge Function. This is the real defense against a rooted device with a
   system-level spoof (which does not set `isMocked`).
2. **Anomaly scoring / telemetry** — persist accuracy histogram, speed/step
   distribution and mock-flag counts per run; auto-flag outliers; exclude flagged runs
   from the (deferred) leaderboard.
3. **TLS pinning** — verify the self-hosted/cloudflared API cert and refuse plaintext
   fallback so a MITM proxy cannot rewrite RPC responses.
4. **Test fixtures** — known mock trajectory that every check rejects + a legitimate
   trajectory that passes (in `supabase-testing`).
- **Note**: client-only blocking is a floor, never the authority — the DB RPCs'
  kinematic checks (speed/step/time) remain the server-side truth.

### ALLC-SEC-005 🟠 Desynced device clock stalls the timer / clock edits undetectable
- **Status**: ✅ DONE (migration `20260910000002_alleycat_clock_sync.sql`,
  `lib/shared/services/clock_sync_service.dart`, timer in `_HeaderStatusChip`)
- **Context**: the rally timer was `DateTime.now() - run.started_at`; a device
  clock behind the server produced a negative difference clamped to `00:00`, so
  the timer froze. There was also no way to tell a merely desynced clock from a
  user editing their time mid-run.
- **Fix**:
  - `ClockSyncService` measures the device↔server offset NTP-style
    (`server_now - midpoint(sent, received)`), keeps a min-RTT sample window and
    exposes `serverNow()`. The header timer is anchored to it, so a wrong device
    clock no longer stalls or skews the elapsed time.
  - New RPC `public.server_time()` calibrates the offset; `alleycat_start`
    records the device start instant (`client_started_at`) plus the computed
    `client_clock_offset_ms` / `client_clock_lag_ms` and a `clock_status`.
  - Every `alleycat_check_in` / `alleycat_finish` re-derives the offset: a
    stable offset is a benign desync (`desynced`), a jump > 60 s flags the run
    `clock_tampered` (recorded, never trusted for rejection).
  - Unit tests `test/shared/services/clock_sync_service_test.dart`.

### ALLC-006 🟢 Checkpoint imagery (feature showcase)
- **Status**: ✅ DONE (migration `20260910000003_alleycat_checkpoint_images.sql`,
  `alleycat_checkpoint.dart`, `_StationCard`)
- **Context**: the station carousel card had a hard-coded gradient placeholder.
- **Fix**:
  - `alleycat_checkpoints.image_url` + public Storage bucket
    `alleycat_checkpoints` (mirrors `ride_photos`).
  - `AlleyCatCheckpoint.imageUrl`; `_StationCard` renders it with
    `CachedNetworkImage` (gradient stays as the load/error fallback; visited
    stations get a grey scrim over the photo).
  - Demo seed (`seed-test.sql`) replaced the 8 centro stations with the Campo
    Redondo loop: Campo Redondo (start/finish) → Parque Melgar → Parque Libertad
    de Expresión → Plaza Las Américas → Plaza Mayta Cápac (~12 km), each with a
    seeded photo.
- **⚠️ Licensing**: the seeded photos are **demo-only** — four Google Street
  View captures + one Wikimedia Commons photo (Arequipa railway station). They
  exist solely to showcase the feature and must be replaced with owned/licensed
  imagery before any production or marketing use.

### ALLC-031 🟠 AlleyCat camera modes / timer / CTA
- **Status**: ✅ DONE (`alleycat_event_screen.dart`, `alleycat_camera_math.dart`,
  `app_constants.dart`, `alleycat_event.dart`, `alleycat_providers.dart`)
- **Context**: (1) "centre on player" used the geometric map centre, so with the
  carousel expanded the rider sat behind the panel; (2) selecting a carousel
  station did a CameraFit then immediately re-centred on the rider (two
  animations, the fit abandoned); (3) a desynced device clock made a live event
  read **FINALIZADO**, and returning early from `_onLiveFix` disabled check-in
  scanning; (4) an active run showed a manual "Continuar mi carrera" CTA.
- **Fix**:
  - Three **mutually exclusive** camera modes, all framed inside the strip
    visible between the HUD and the panel (measured HUD bottom + panel height +
    `alleycatMapPadding*` constants):
    - `free` — camera never reacts to position updates.
    - `rider` — pan-only to park the rider at the centre of the *visible* area
      (`AlleyCatCameraMath.visibleCenter` / `centerToPlaceTarget`), zoom kept.
    - `goal` — `CameraFit` rider + selected station, always both (zoom as
      needed), re-run on a throttled fix (15 m / 2 s).
  - Event window evaluated on the **server-synced** clock
    (`AlleyCatEvent.isLiveAt`), fixing the bogus FINALIZADO and re-enabling
    live check-in scanning.
  - Active run hides the CTA (auto-resumes via `_hydrateActiveRun`, timer uses
    the stored `started_at`); finished runs show a non-tappable ALL-CAPS accent
    `COMPLETADO`/`FINISHED` label with no background. (The `abandoned` run state
    was subsequently removed — `20260911000002`; non-finishers stay `active`.)
  - Checkpoints provider orders start-first, so Campo Redondo heads the
    carousel.
  - Tests: `test/features/alleycat/alleycat_camera_math_test.dart`,
    `test/shared/models/alleycat_event_test.dart`.
- **Follow-ups (dark/beast + carousel polish)**:
  - `alleycatOnColor(bg)` picks black/white by luminance for marker letters,
    the rider marker, the visited check stamp, the CTA and the `my_location`
    button — they were white-on-white / white-on-grey in dark & beast.
  - Station-card visited stamp enlarged (60 px check, 16 px split time with a
    shadow) so it reads over the photo.
  - `alleycatMapPadding*` doubled (L/R 68, T/B 32) for more breathing room
    around the framed content (additional only; HUD/carousel insets are still
    measured separately).





---

## Post-internal-testing follow-ups (WS rollout, 2026-11-24)

### ALLC-SEC-001 — AlleyCat positions are not E2EE (accepted, disclosed)
- **Decision (owner):** AlleyCat check-in coordinates stay plaintext so the
  server-side anti-cheat can derive speed/step from consecutive stamps. The
  join-conditions dialog now discloses this (`alleycatJoinConditionsMessage` in
  all 18 ARBs) and states participation is not end-to-end encrypted.

### FEED-NAME-001 — friends-only profile names in feeds show `@handle`
- **Status:** OPEN (post-F).
- The `social_feed_safe`/`get_monthly_leaderboard` views gate `display_name`
  through `profile_visible_to`, which cannot decrypt. For a `friends`-only
  profile the viewer sees `@handle`. A client decrypt pass (fetch the wrapped
  profile key, decrypt `display_name_ct`) would surface the real name to friends.
  Not a leak (nothing wrong is exposed); a UX refinement.

### PHOTOS-001 — avatars in a private bucket
- **Status:** OPEN (post-F). Ride photos moved to a private bucket + signed URLs
  (WS2). Avatars still use the public bucket; private-profile avatar *access*
  is gated only by the profile view returning a NULL URL, not by the bucket.
  Move private-profile avatars to a private bucket when convenient.
