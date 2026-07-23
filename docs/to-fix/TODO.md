# Juega Security & Quality Audit — TODO

**Generated**: 2026-07-23
**Branch**: `fixes`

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
- **Status**: ✅ DONE (committed to `fixes`)
- **Fix**: Single atomic `collect_prisma()` RPC + Dart client updated
- **Migration**: `20260722000002_collect_prisma.sql`
- **Test**: `test/opt-016-collect-prisma.sh`

### S-DB-003 🔴 `group_members` Self-Promotion to Admin (No WITH CHECK)
- **Status**: PENDING
- **Fix**: Add `WITH CHECK (user_id = auth.uid() AND role = (SELECT role FROM group_members gm WHERE gm.id = group_members.id))` to `group_members_update_own`. Add `AND role = 'member'::group_role` to `group_members_insert_self`.

### S-DB-004 🔴 `friendships` UPDATE No WITH CHECK (Force-Accept Friend Request)
- **Status**: PENDING
- **Fix**: Split into two policies (addressee-only accept + either-party block) + trigger for column tampering + constraints.

### S-DB-005 🔴 `promote_next_admin()` No Auth Check + Double Promotion Bug
- **Status**: PENDING
- **Fix**: Add auth.uid() check, replace RANDOM() with joined_at ASC, remove explicit calls from kick_member/leave_group, rely solely on trigger.

### S-DB-006 🔴 `setMemberRole` Co-Admin Can Promote Self to Admin
- **Status**: PENDING
- **Fix**: Full role hierarchy with FOR UPDATE (TOCTOU prevention), co-admin limited to setting `member` only.

### S-DB-007 🔴 Anonymous User Enumeration (user_search_view)
- **Status**: PENDING
- **Fix**: `REVOKE ALL ON user_search_view FROM anon;`

### S-DB-008 🟠 `businesses` Table Exposes PII
- **Status**: PENDING
- **Fix**: Create `businesses_public` security_barrier view; REVOKE SELECT on table from anon/authenticated.

### S-DB-009 🟠 `groups` UPDATE Policy No WITH CHECK
- **Status**: PENDING
- **Fix**: BEFORE UPDATE trigger to make `created_by_user_id` immutable + WITH CHECK for defense-in-depth.

### S-DB-010 🟡 Deprecated `auth.role()` in Storage Policies
- **Status**: PENDING
- **Fix**: Replace WITH CHECK with `TO authenticated` + path ownership check.

### S-DB-011 🟡 SECURITY DEFINER Functions Executable by PUBLIC
- **Status**: PENDING
- **Fix**: REVOKE ALL FROM PUBLIC/anon; GRANT TO authenticated for each function.

### S-DB-012 🟡 Unrestricted Upload Paths (Storage Buckets)
- **Status**: PENDING
- **Fix**: Enforce `(storage.foldername(name))[1] = auth.uid()::text` in storage INSERT policies.

### S-DB-013 🟡 No Self-Friendship or Duplicate Protection
- **Status**: PENDING
- **Fix**: CHECK (requester_id <> addressee_id) + UNIQUE INDEX on LEAST/GREATEST.

### S-DB-014 🔵 `public_trails` View Without `security_invoker`
- **Status**: PENDING
- **Fix**: Add `WITH (security_invoker = true)` to view definition.

### S-DB-015 🔵 `handle_admin_deletion()` Trigger Function Directly Callable
- **Status**: PENDING
- **Fix**: REVOKE ALL ON FUNCTION FROM PUBLIC/anon/authenticated.

### S-DB-017 🔵 No Data Integrity Constraints on `rides`
- **Status**: PENDING
- **Fix**: Add CHECK constraints: `ended_at > started_at`, `distance_m >= 0`, etc.

---

## Flutter App Security

### S-APP-001 🔴 PII Leak via debugPrint in Release Mode
- **Status**: PENDING
- **Fix**: Wrap with `if (!kReleaseMode)` guards or use `AppLogger.debug()` which is compiled out.

### S-APP-002 🔴 Time Obfuscation Advertised but Not Implemented
- **Status**: PENDING
- **Fix**: Apply at DISPLAY time (not storage): exact timestamps for owner, rounded for external viewers.

### S-APP-003 🟠 No Server-Side GPS Validation for Ride Data
- **Status**: PENDING
- **Fix**: DB triggers for speed/distance/slope limits + Edge Function for server-authoritative recomputation.

### S-APP-004 🟠 OTP Rate Limiting Is Client-Side Only
- **Status**: PENDING
- **Fix**: Hash email for SharedPreferences key, but primary defense is Supabase's built-in server-side OTP limits.

### S-APP-005 🟠 Privacy Zone Radius Has No Upper Bound
- **Status**: PENDING
- **Fix**: Client-side clamp to 5000m + DB CHECK constraint (already exists from `20260721000001`).

### S-APP-006 🟠 User Input Stored Without Sanitization
- **Status**: PENDING
- **Fix**: Create `InputSanitizer` utility: NFKC normalize + strip control chars + length clamp.

### S-APP-007 🟡 File Uploads Lack Magic Byte Validation
- **Status**: PENDING
- **Fix**: Validate magic bytes, reject on decode failure (remove dangerous fallback path).

### S-APP-008 🟡 Session Recovery Stores Activity State in Plaintext
- **Status**: PENDING
- **Fix**: Migrate to `flutter_secure_storage`.

### S-APP-009 🟡 Ride Privacy Default Not Enforced at Save Time
- **Status**: PENDING
- **Fix**: DB trigger reads `profiles.is_public_by_default` and forces `is_public=false` if `always_private`.

### S-APP-010 🔵 Any Auth Error Redirects to Login (Transient Error Logs Out)
- **Status**: PENDING
- **Fix**: Differentiate auth errors (redirect to /login) from network errors (stay, show retry).

---

## Tracking Engine

### S-TRK-001 🔴 Complete GPS Data Loss on App Kill
- **Status**: PENDING
- **Fix**: Persist `_pointBuffer` to local storage on every `_emitState()` + every GPS tick.

### S-TRK-002 🔴 Distance Accumulates While Tracking Is Paused
- **Status**: PENDING
- **Fix**: Add `if (prevState.status != TrackingStatus.active) return;` at top of `_processRawPosition`.

### S-TRK-003 🔴 Speed from Geolocator Can Be -1.0 (Corrupts Averages)
- **Status**: PENDING
- **Fix**: Guard against negative values + compute delta-distance/delta-time fallback speed.

### S-TRK-004 🔴 iOS `_processNativePositions` Silent Deadlock
- **Status**: PENDING
- **Fix**: Add `.timeout(const Duration(seconds: 5))` to `getPositions()` future.

### S-TRK-005 🟠 Kalman Filter Is Position-Only (No Velocity State)
- **Status**: PENDING
- **Fix**: Store RAW GPS in TrackPoint, use 4-state constant-velocity Kalman for live display only.

### S-TRK-006 🟠 Barometric Altitude Ungrounded (±80m Systematic Error)
- **Status**: PENDING
- **Fix**: Calibrate baro offset against first valid GPS altitude on startup.

### S-TRK-007 🟠 Elevation Gain Inflated by Barometer Noise
- **Status**: PENDING
- **Fix**: Moving average (5-sample), hysteresis threshold (2m), reject impossible climb rates.

### S-TRK-008 🟠 Photo Conversion Blocks UI Thread
- **Status**: PENDING
- **Fix**: Use `Isolate.run()` or `flutter_image_compress` for off-main-thread conversion.

### S-TRK-009 🟡 Photo Upload Has No Retry Logic
- **Status**: PENDING
- **Fix**: Exponential backoff retry (3 attempts, backoff [1s, 2s, 4s]).

### S-TRK-010 🟡 Pause Does Not Stop GPS (Battery Drain)
- **Status**: PENDING
- **Fix**: Cancel GPS subscription on pause, restart on resume.

### S-TRK-011 🟡 Point Buffer on iOS Can Grow Unboundedly
- **Status**: PENDING
- **Fix**: Process in chunks of 15 points with `await Future.delayed(Duration.zero)` between chunks.

### S-TRK-012 🟡 Partial Segment Insert Leaves Orphaned Records
- **Status**: PENDING
- **Fix**: Use single bulk insert instead of manual batching + add segment cleanup to `_cleanupRide`.

### S-TRK-013 🟡 `hasActiveRide()` Doesn't Differentiate Paused vs Active
- **Status**: PENDING
- **Fix**: Read `tracking_was_paused` from SharedPreferences before setting recovery state.

---

## Social Features

### S-SOC-001 🔴 TOCTOU in `blockUser`
- **Status**: PENDING
- **Fix**: Atomic RPC: DELETE existing friendships + INSERT blocked in single function.

### S-SOC-002 🔴 Mutual `sendFriendRequest` Race — Duplicate Pending Rows
- **Status**: PENDING
- **Fix**: UNIQUE constraint on LEAST/GREATEST + normalization + RPC that auto-accepts on mutual request.

### S-SOC-003 🔴 No Feed Payload Validation + Payload Type Crash
- **Status**: PENDING
- **Fix**: DB CHECK constraint + Dart pre-insert validation + custom `JsonbPayloadConverter`.

### S-SOC-004 🔴 Unsafe Type Cast + `DateTime.parse` Without Validation
- **Status**: PENDING
- **Fix**: Safe row parsing with type checks + `DateTime.tryParse` with fallback.

### S-SOC-005 🟠 Feed Refresh Uses Client Clock (Skips/Duplicates Items)
- **Status**: PENDING
- **Fix**: Use server-originated `createdAt` as cursor, dedup by id.

### S-SOC-006 🟠 Blocked Users See Blocker's Feed + Route Geometry
- **Status**: PENDING
- **Fix**: Create `social_feed_safe` view with blocklist anti-join + blocklist check in RLS.

### S-SOC-007 🟠 No Rate Limiting on User Search (Enumeration)
- **Status**: PENDING
- **Fix**: DB-side rate limiter with `rate_limits` table + `check_rate_limit()` function.

### S-SOC-008 🟠 In-Memory Block Filter After DB Query
- **Status**: PENDING
- **Fix**: Move block filter into `user_search_view` WHERE clause so LIMIT operates on final visible set.

### S-SOC-009 🟡 Memory Exhaustion via Crafted EWKB with 100k Points
- **Status**: PENDING
- **Fix**: Lower limit to 10,000 points + validate coordinate bounds.

### S-SOC-013 🟡 Route Geometry Access Directly from `rides` Table
- **Status**: PENDING
- **Fix**: Add blocklist check to `rides_select_public` RLS policy.

---

## Flutter Code Quality

### S-CQ-001 🔴 `_suppressAuthEvents` Race Condition
- **Status**: PENDING
- **Fix**: Replace mutable boolean with monotonic transaction counter.

### S-CQ-002 🔴 Session Recovery Uses `.first.timeout(5s)` — Always Fires
- **Status**: PENDING
- **Fix**: Only wait on stream if `currentUser == null`.

### S-CQ-003 🔴 `build()` Stream Listener Leaks (No `ref.onDispose`)
- **Status**: PENDING
- **Fix**: Add `ref.onDispose(() => _authSub?.cancel())`.

### S-CQ-004 🔴 `_initAutoSave` Silently Drops Ride When Profile Loading
- **Status**: PENDING
- **Fix**: Use `await ref.read(profileProvider.future)`.

### S-CQ-005 🟠 OTP Auto-Verify Fires on Every 6th Character (Wastes Rate Limits)
- **Status**: PENDING
- **Fix**: Transition detection + loading guard.

### S-CQ-006 🟠 `_profileCache` Never Invalidated (FriendsTab)
- **Status**: PENDING
- **Fix**: Riverpod `FutureProvider.family<Profile?, String>` with `autoDispose`.

### S-CQ-007 🟠 `geography_parser` Returns `LatLng(0,0)` for ALL Failures
- **Status**: PENDING
- **Fix**: Return `LatLng?` — forces callers to handle null.

### S-CQ-008 🟠 `error_mapper` Over-Captures as `UnauthorizedError`
- **Status**: PENDING
- **Fix**: Exhaustive switch on `AuthException.code`.

### S-CQ-009 🟡 `incrementLocalShards` Discards Increments on Error State
- **Status**: PENDING
- **Fix**: Queue pending increments in list, replay on successful rebuild.

### S-CQ-011 🟡 `_showFatalError` Calls `exit(0)` Without Flushing Logger
- **Status**: PENDING
- **Fix**: `AppLogger.flushSync(); AppLogger.markCrash('Fatal error');` before `exit(0)`.

### S-CQ-013 🟡 Unicode Seed Hashes May Differ Across Dart SDK
- **Status**: PENDING
- **Fix**: Replace `seed.hashCode` with FNV-1a 32-bit hash.

### S-CQ-017 🔵 `seed_provider` Hardcoded Peru Offset (-5 Hours)
- **Status**: PENDING
- **Fix**: Use device local date instead of UTC+offset.
