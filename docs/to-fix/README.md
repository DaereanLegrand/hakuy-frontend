# To-Fix: Hakuy Security & Quality Audit

**Generated**: 2026-07-21
**Scope**: Full adversarial code review — Flutter (Dart), Supabase (SQL/RPCs/RLS), iOS native
**Reviewers**: 16 specialized agents across 4 review rounds
**Total findings**: ~80
**Last Updated**: 2026-08-02 — both waves of the implementation plan (`docs/to-fix/IMPLEMENTATION_PLAN.md`) complete: **every finding fixed, independently verified, and committed**. Live tracker: `docs/to-fix/TODO.md`.

---

## Legend

| Icon | Meaning |
|------|---------|
| 🔴 **CRITICAL** | Actively exploitable / causes data loss — fix immediately |
| 🟠 **HIGH** | Privacy violation or data corruption — fix this sprint |
| 🟡 **MEDIUM** | Defense-in-depth gap or non-critical bug — backfill |
| 🔵 **LOW** | Edge case or code quality — nice to have |
| ℹ️ **INFO** | Not a bug but worth documenting |
| ✅ **Fix verified** | Proposed SoTA fix is correct |
| ⚠️ **Fix has gaps** | Proposed fix has issues — see notes |
| ❌ **Fix flawed** | Proposed fix doesn't solve the problem — needs rework |

> **Applied markers:** every finding now carries an `**Applied:**` line — `✅` = implemented in the repo (references: migration / commit / test), `⏳` = still pending (tracked in `TODO.md`), `ℹ️` = informational — no action required.

> **Tagging note (2026-08-10):** the legacy `[SEC-*]` marker prefix was retired — `[SEC-001]` → `[S-APP-005]`, `[SEC-002]` → `[S-APP-009]`, `[SEC-003]` → `[S-APP-006]` across `lib/features/{settings,profile,tracking}`. All code comments now use the unified `S-APP-*` tags from this audit.

---

## Summary by Area

| Area | 🔴 CRITICAL | 🟠 HIGH | 🟡 MEDIUM | 🔵 LOW |
|------|-------------|---------|-----------|--------|
| **Supabase/SQL Security** | 5 | 3 | 6 | 4 |
| **Flutter App Security** | 2 | 5 | 3 | 2 |
| **Tracking Engine** | 5 | 4 | 4 | 2 |
| **Social Features** | 4 | 5 | 5 | 4 |
| **Code Quality** | 3 | 4 | 5 | 6 |
| **TOTAL** | **19** | **21** | **23** | **18** |

**Status (2026-11-22):** all `S-*` findings fixed ✅ — **0** pending ⏳ — informational items require no action. Two follow-ups flagged at audit time have since landed (migration `20261122000001`): `create_group_atomic`'s PUBLIC EXECUTE / SECURITY INVOKER gap (see S-DB-011) and the `social_feed (created_at DESC, id DESC)` keyset index (see S-SOC-011). The one item still open is **ALLC-SEC-001**'s attestation/telemetry half, tracked in `TODO.md`.

---

## Section 1: Supabase / Database Security

### S-DB-001 🔴 `update_daily_prisma_seed()` Callable by Any User
- **File**: `supabase/migrations/20260602000000_daily_prisma_seed.sql:24-35`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260722000001` (SECURITY DEFINER + `SET search_path = ''` + `extensions.gen_random_bytes` + REVOKE from PUBLIC/anon/authenticated; committed with `e6d2844`)

**Vulnerability**: Function has no `SECURITY DEFINER`, no `SET search_path = ''`, and PostgreSQL grants `EXECUTE` to `PUBLIC` by default. Any authenticated (or anon!) user can overwrite today's seed, controlling all client-generated prisma positions.

**SoTA Fix** (3 changes all required):
1. Add `SECURITY DEFINER` — inserts run as owner, bypassing RLS (table has SELECT-only policy)
2. Add `SET search_path = ''` — prevents search_path injection
3. `REVOKE ALL ON FUNCTION FROM PUBLIC, anon, authenticated`
4. Must qualify `extensions.gen_random_bytes(16)` — pgcrypto lives in `extensions` schema, bare call fails with empty search_path
5. Optional: `SET LOCAL ROLE postgres` before `cron.schedule()` for explicit intent

**Cron note**: pg_cron job runs as `postgres` (superuser) — unaffected by REVOKE. Migrations already have `20260607000001` doing blanket `REVOKE FROM anon`, which runs after this migration (ordering is fine).

---

### S-DB-002 🔴 Prisma Shard Duplication (Cooldown Bypass)
- **Files**: `lib/features/map/providers/map_data_provider.dart:237-302`, `supabase/migrations/20260504000002_atomic_shard_increment.sql:3` (redefined at `20260607000001_rls_security_lockdown.sql:161`) — there is no `increment_prisma_shards.sql` file
- **Fix status**: ❌ The original sketch had a critical logic inversion (upsert-then-check) — **resolved & applied:** single atomic `collect_prisma()` RPC (migration `20260722000002`, commit `e6d2844`, test `opt-016`); Dart now makes one `rpc('collect_prisma', ...)` call (`map_data_provider.dart:276`)

**Vulnerability**: Two HTTP calls (upsert → RPC) with no server-side cooldown check. Client-side cooldown is trivial to bypass (clear prefs, patch APK, Frida hook). Consequence: infinite free shards.

**Why proposed fix fails**: Adding a cooldown check to the RPC creates a **logic inversion** — the RPC checks `user_prisma_collections` which was JUST inserted by the preceding upsert. The _same request's own row triggers "prisma still on cooldown"._ Every legitimate collection would fail.

**SoTA Fix**: Single atomic RPC:
```sql
CREATE OR REPLACE FUNCTION public.collect_prisma(
  p_prisma_id UUID, p_shard_value INTEGER, p_respawn_hours INTEGER
) RETURNS INT SECURITY DEFINER SET search_path = '' AS $$
DECLARE
  v_user_id UUID; new_total INT; v_updated INT;
BEGIN
  v_user_id := auth.uid();
  IF v_user_id IS NULL THEN RAISE EXCEPTION 'Not authenticated'; END IF;
  IF p_shard_value <= 0 THEN RAISE EXCEPTION 'Invalid shard value'; END IF;
  IF p_respawn_hours < 1 THEN RAISE EXCEPTION 'Invalid respawn hours'; END IF;

  WITH upsert AS (
    INSERT INTO public.user_prisma_collections (user_id, prisma_id, collected_at, shard_value, respawn_hours)
    VALUES (v_user_id, p_prisma_id, NOW(), p_shard_value, p_respawn_hours)
    ON CONFLICT (user_id, prisma_id) DO UPDATE SET
      collected_at = NOW(), shard_value = EXCLUDED.shard_value, respawn_hours = EXCLUDED.respawn_hours
    WHERE user_prisma_collections.collected_at
          + make_interval(hours => user_prisma_collections.respawn_hours) <= NOW()
    RETURNING 1
  )
  SELECT COUNT(*) INTO v_updated FROM upsert;
  IF v_updated = 0 THEN RAISE EXCEPTION 'Prisma is on cooldown'; END IF;

  UPDATE public.profiles SET prisma_shards = prisma_shards + p_shard_value
  WHERE id = v_user_id RETURNING prisma_shards INTO new_total;
  IF NOT FOUND THEN RAISE EXCEPTION 'User profile not found'; END IF;
  RETURN new_total;
END;
$$ LANGUAGE plpgsql;
```

**Dart change**: Replace two calls (upsert + RPC) with one: `rpc('collect_prisma', params: {prismaId, shardValue, respawnHours})`.

---

### S-DB-003 🔴 `group_members` Self-Promotion to Admin (No WITH CHECK)
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:137-143`
- **Fix status**: ⚠️ UPDATE fix correct, but INSERT gap missing — **Applied:** migration `20260723000001` covers both (BEFORE UPDATE trigger + `app.allow_role_change` session gating, INSERT policies now require `role = 'member'`; test `opt-017`, committed with `3c8d451` batch)

**Vulnerability**: `group_members_update_own` has no `WITH CHECK` — member can UPDATE their own role to `group_admin`. Also: `group_members_insert_self` has no role restriction — user can INSERT with `role = 'group_admin'`.

**Fixes needed**:
1. `group_members_update_own`: Add `WITH CHECK (user_id = auth.uid() AND role = (SELECT role FROM group_members gm WHERE gm.id = group_members.id))`
2. `group_members_insert_self`: Add `AND role = 'member'::group_role` to existing WITH CHECK
3. `group_members_insert_admin`: Also restrict to `role = 'member'` (defense-in-depth — all role changes through SECURITY DEFINER RPCs)
4. Bonus: identity column trigger preventing changes to `user_id`, `group_id`, `id`

---

### S-DB-004 🔴 `friendships` UPDATE No WITH CHECK (Force-Accept Friend Request)
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:82-83`
- **Fix status**: ✅ Fix verified — **Applied:** migration `20260724000001` (split accept/block policies with WITH CHECK, identity-column trigger, no-self CHECK, LEAST/GREATEST unique index; test `opt-018`, committed with `3c8d451` batch)

**Vulnerability**: Requester can UPDATE `status = 'accepted'` on their own pending request — force-accept without addressee consent.

**Fix applied** (migration `20260724000001_fix_friendships_force_accept.sql`):
1. Dropped `friendships_update_own` (no WITH CHECK)
2. Created `friendships_update_addressee_accept` — addressee-only accept with `WITH CHECK (status = 'accepted')`
3. Created `friendships_update_block` — either-party block with `WITH CHECK (status = 'blocked')`
4. Created `prevent_friendships_column_change()` trigger — blocks changes to id/requester_id/addressee_id
5. Added `friendships_no_self_friend` CHECK constraint — prevents self-friending
6. Added `idx_friendships_unique_pair` UNIQUE INDEX on LEAST/GREATEST — direction-agnostic uniqueness

**Test results** (`test/opt-018-friendships-force-accept.sh`): All 15 tests passed.

---

### S-DB-005 🔴 `promote_next_admin()` No Auth Check + Double Promotion Bug
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:428-451`
- **Fix status**: ⚠️ Auth fix correct; double-promotion bug pre-existing — **Applied:** migration `20260725000001` (auth.uid() check, `joined_at ASC` deterministic promotion, explicit calls removed from kick/leave — trigger-only, cascade guard, co-admin delete fix; test `opt-019`, committed with `3c8d451` batch)

**Vulnerability**: SECURITY DEFINER function with zero `auth.uid()` checks. Any user can call `promote_next_admin(groupId, excludeUserId)` to promote arbitrary members.

**Pre-existing bug found**: `promote_next_admin()` is called TWICE per kick/leave: once explicitly in `kick_member()`/`leave_group()`, and once by the `after_admin_removal` trigger. With `RANDOM()` ordering, two DIFFERENT members get promoted each time.

**SoTA Fix**:
1. Auth check: verify caller is active `group_admin` or `co_admin`
2. Role hierarchy: co_admin can only exclude self
3. Replace `RANDOM()` with `joined_at ASC` (deterministic, testable)
4. **Remove explicit calls** from `kick_member()` and `leave_group()` — rely SOLELY on the trigger
5. Also: fix `group_members_delete_admin` — co_admin shouldn't be able to DELETE group_admin (currently checked only by the trigger, not by RLS)

---

### S-DB-006 🔴 `setMemberRole` Co-Admin Can Promote Self to Admin
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:357-384`
- **Fix status**: ✅ Fix verified — **Applied:** migration `20260726000001` (FOR UPDATE lock, role hierarchy, no self-targeting, REVOKE/GRANT; test `opt-020`, committed with `3c8d451` batch)

**Vulnerability**: Function only checks caller has ANY admin role, not hierarchy. Co-admin can: demote group_admin, promote members to co_admin, promote self to admin, demote peers.

**Fix applied** (migration `20260726000001_fix_set_member_role_hierarchy.sql`):
1. `FOR UPDATE` lock on caller's membership row (TOCTOU prevention)
2. Self-targeting blocked — no one can change their own role via this RPC
3. Co-admin limited to `member` role only, cannot modify group_admin/co_admin
4. group_admin can set any role on any member except self-demotion
5. `REVOKE FROM PUBLIC, anon; GRANT TO authenticated` (defense-in-depth)

**Test results** (`test/opt-020-set-member-role-rls.sh`): All 40 tests passed.
**Regression**: opt-017 (16/16) + opt-019 (42/42) — all passed.

---

### S-DB-007 🔴 Anonymous User Enumeration (user_search_view)
- **File**: `supabase/migrations/20260607000002_search_friendship_status.sql:21`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260727000001` (commit `a5d5ae2`); test `opt-013` TEST 4 verifies anon rejection

**Vulnerability**: `GRANT SELECT ON user_search_view TO authenticated, anon` — any unauthenticated user can enumerate all profile IDs, display names, and avatar URLs.

**Fix**: `REVOKE ALL ON user_search_view FROM anon;` — breaks zero app functionality (Dart code force-unwraps `currentUser!` before querying, crashes if anon). Also update `test/opt-013-social-nplus1.sh` which expects anon access.

---

### S-DB-008 🟠 `businesses` Table Exposes PII
- **Files**: `supabase/migrations/20260428000000_initial_schema.sql:141-154`, `20260504000003_businesses_rls.sql:6-8`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260728000001` (commit `2a3e655`): `businesses_public` security_barrier view, table SELECT revoked from anon/authenticated

**Exposed columns**: `contact_email`, `contact_phone`, `dashboard_password_hash`, `culqi_subscription_id`, `subscription_plan`, `subscription_active`, `subscription_expires_at`.

**Fix**: `REVOKE SELECT ON public.businesses FROM anon, authenticated;` → create `businesses_public` security_barrier view with only `id, name, location, description, created_at`. Zero app code queries the table directly.

---

### S-DB-009 🟠 `groups` UPDATE Policy No WITH CHECK
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:97-100`
- **Fix status**: ⚠️ Mirroring USING in WITH CHECK doesn't prevent column changes — **Applied:** migration `20260729000001` (commit `0fc7e41`): `prevent_groups_column_change()` BEFORE UPDATE trigger with `pg_trigger_depth() = 0` guard + WITH CHECK policy; test `opt-021`

**Vulnerability**: Mirroring the USING clause in WITH CHECK re-verifies admin status — doesn't prevent changing `created_by_user_id`.

**SoTA Fix**: `BEFORE UPDATE` trigger to make `created_by_user_id` immutable (RLS WITH CHECK cannot reference old row values). Plus WITH CHECK for defense-in-depth.

---

### S-DB-010 🟡 Deprecated `auth.role()` in Storage Policies
- **Files**: `20260429000000_avatars_storage_bucket.sql:18`, `20260503000002_ride_metadata_and_photos.sql:41`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260730000001` (commit `c68a37b`): `TO authenticated` + path ownership + `owner_id` fix; test `opt-022`

**Issue**: `auth.role() = 'authenticated'` is not deprecated per se, but `TO authenticated` clause is preferred (performance: Postgres short-circuits for non-matching roles). Both allow anonymous sign-ins (anon users get `authenticated` role).

**Fix**: Replace `WITH CHECK (bucket_id = 'avatars' AND auth.role() = 'authenticated')` with `TO authenticated WITH CHECK (bucket_id = 'avatars' AND (storage.foldername(name))[1] = auth.uid()::text)`.

---

### S-DB-011 🟡 SECURITY DEFINER Functions Executable by PUBLIC
- **File**: `supabase/migrations/20260603000000_friends_groups.sql` (8 functions)
- **Fix status**: ✅ Verified correct — **Applied:** migrations `20260725000001` (kick_member, leave_group, promote_next_admin, handle_admin_deletion) + `20260805000001` (get_group_members, invite_member, transfer_admin; commit `7363030`, test `opt-024`). `handle_admin_deletion` is a trigger function — not granted to any role.

**Not among the 8**: `create_group_atomic` was left SECURITY INVOKER with the default PUBLIC EXECUTE grant after its `20260809000002:204-234` re-create. **Resolved 2026-11-22:** migration `20261122000001` re-creates it as SECURITY DEFINER (explicit `auth.uid()` guard, `search_path = ''`, fully-qualified objects) and restores `REVOKE ... FROM PUBLIC, anon` / `GRANT EXECUTE TO authenticated`. Test: `test/opt-035-create-group-atomic.sh`. The body also had to change: under INVOKER the `role = 'group_admin'` insert could never satisfy the `role = 'member'` INSERT policies, so group creation was broken as well.

**Functions affected**: `get_group_members`, `invite_member`, `kick_member`, `transfer_admin`, `set_member_role`, `leave_group`, `promote_next_admin`, `handle_admin_deletion`.

**Fix**: `REVOKE ALL ON FUNCTION ... FROM PUBLIC, anon; GRANT EXECUTE ON FUNCTION ... TO authenticated;` for each function. Trigger functions (`handle_admin_deletion`) should not be GRANTed to any role.

---

### S-DB-012 🟡 Unrestricted Upload Paths (Storage Buckets)
- **Files**: Same as S-DB-010 — no path naming convention enforced
- **Fix status**: ✅ Verified correct — **Applied:** covered by S-DB-010 migration `20260730000001` (avatars path ownership + ride_photos ride-ownership EXISTS check; Dart already uploads to `{user.id}/…` / `{ride_id}/…`)

**Fix**: Enforce `(storage.foldername(name))[1] = auth.uid()::text` in storage INSERT policies. Client-side upload paths must follow `{user.id}/{filename}` convention.

---

### S-DB-013 🟡 No Self-Friendship or Duplicate Protection
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:23-29`
- **Fix status**: ⚠️ UNIQUE on `(requester_id, addressee_id)` insufficient — **Applied:** covered by S-DB-004 migration `20260724000001` (CHECK `requester_id <> addressee_id` + UNIQUE INDEX on `LEAST/GREATEST`)

**SoTA Fix**: 
- `CHECK (requester_id <> addressee_id)` — no self-friending
- `CREATE UNIQUE INDEX ... ON friendships (LEAST(requester_id, addressee_id), GREATEST(requester_id, addressee_id))` — direction-agnostic uniqueness
- The `LEAST/GREATEST` approach correctly prevents (A→B) and (B→A) from coexisting

---

### S-DB-014 🔵 `public_trails` View Without `security_invoker`
- **File**: `supabase/migrations/20260507000000_user_privacy_zones.sql:37-48`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260731000001` (commit `f507ee8`): `WITH (security_invoker = true)` on both `public_trails` and `user_search_view`

**Fix**: Add `WITH (security_invoker = true)` to view definition (PostgreSQL 15+). Same fix needed for `user_search_view`. Without it, views bypass RLS on underlying tables (mitigated by manual WHERE clauses, but breaks defense-in-depth).

---

### S-DB-015 🔵 `handle_admin_deletion()` Trigger Function Directly Callable
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:453-465`
- **Fix status**: ✅ Not exploitable directly (references `OLD` which is NULL outside trigger context) — **Applied:** migration `20260801000001` (commit `9c7b920`) revokes EXECUTE from PUBLIC/anon/authenticated

**Fix**: `REVOKE ALL ON FUNCTION public.handle_admin_deletion() FROM PUBLIC, anon, authenticated;` for defense-in-depth.

---

### S-DB-016 🔵 Missing DELETE Policy on `user_prisma_collections`
- **File**: `supabase/migrations/20260503000000_prisma_collections_respawn.sql:32-40`
- **Fix status**: ℹ️ Deny-all is correct by default. Add only if app needs delete. — **Applied:** none (no action required)

---

### S-DB-017 🔵 No Data Integrity Constraints on `rides`
- **File**: `supabase/migrations/20260428000000_initial_schema.sql:57-76`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260802000001` (commit `2f67966`): 7 CHECK constraints with IS NULL guard

**Missing constraints**: `ended_at > started_at`, `distance_m >= 0`, `duration_s >= 0`, `avg_speed_kmh >= 0`, `max_speed_kmh >= 0`, `elevation_gain_m >= 0` (all nullable-safe). *(Historical note corrected: the audit's original `status IN ('casual', 'competition', 'manual')` was wrong — the APPLIED 7th CHECK is `status IN ('casual', 'active', 'completed')`, per migration `20260802000001:39`.)*

All use `IS NULL` guard pattern to handle in-progress rides where fields are null.

---

## Section 2: Flutter App Security

### S-APP-001 🔴 PII Leak via debugPrint in Release Mode
- **Files**: `lib/features/auth/providers/auth_provider.dart:30,34,43`, `lib/features/auth/screens/splash_screen.dart:53`, `lib/core/router/app_router.dart:54,63`
- **Fix status**: ✅ Verified correct — **Applied:** commit `b9393af` (kReleaseMode guard on the global `debugPrint` override suppresses all `[SplashDebug]` output in release)

**Vulnerability**: `debugPrint` is NOT compiled out in release mode on Flutter. User emails and IDs are written to Android logcat (readable by any app with `READ_LOGS`) and iOS syslog.

**Fix**: Wrap with `if (!kReleaseMode)` guards, or better — use `AppLogger.debug()` which IS compiled out in release mode. Alternatively, use `PIIRedactor` utility to scrub before logging.

---

### S-APP-002 🔴 Time Obfuscation Advertised but Not Implemented
- **Files**: `lib/features/settings/screens/settings_screen.dart:111-112`, `lib/features/tracking/engine/tracking_engine.dart:542-547,606-611`
- **Fix status**: ✅ Verified correct — **Applied (2026-08-10):** display-time obfuscation via `TimeObfuscation` (FNV-1a seeded — `lib/shared/utils/time_obfuscation.dart`) in `ride_detail_sheet.dart` (non-owner view, `ride_detail_sheet.dart:204-216`) and `feed_screen.dart` (`feed_screen.dart:266-276`); bundled in commit `9dafb14` (S-APP-007). **Setting wired:** both call sites now read the **content author's** `time_obfuscation_minutes` (15/30/60 cycle in `settings_screen.dart:112-128`) via `friendProfileProvider`/`SocialService.getUserProfile`, falling back to `AppConstants.defaultTimeObfuscationMinutes` (30) when the author profile can't be loaded. Owner views keep exact timestamps.

**Vulnerability**: Settings shows "Blur times: ±30 min" with empty `onTap: () {}`. The `time_obfuscation_minutes` column exists in schema but is NEVER read or applied anywhere. **False privacy claim** — potential regulatory risk (GDPR).

**SoTA Fix**: Apply at DISPLAY time, not storage time:
1. User's own view: exact timestamps (data fidelity)
2. External viewers: rounded to nearest N minutes (deterministic per-ride seed)
3. Duration calculations: from exact `duration_s` in DB (unaffected by display obfuscation)

---

### S-APP-003 🟠 No Server-Side GPS Validation for Ride Data
- **Files**: Entire tracking engine — all GPS data is client-generated
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260803000001` (9 CHECK constraints on `rides` + `trail_segments`, IS NULL guard; test `opt-023`). Edge-function recomputation + anomaly detection remain future work.

**Vulnerability**: Ride distance, speed, elevation entirely client-computed with zero server validation. Enables leaderboard cheating.

**SoTA Fix** — multilayered (implement in order):
1. DB triggers: speed caps (120 km/h), distance bounds (600 km/day), slope limits (±45%)
2. Ride-level: avg speed plausibility (2-70 km/h), max ≥ avg
3. Server-authoritative: Edge Function recomputes stats from raw GPS data
4. Anomaly detection: flag statistical outliers for manual review

---

### S-APP-004 🟠 OTP Rate Limiting Is Client-Side Only
- **Files**: `lib/features/auth/screens/verify_email_screen.dart:47-175`, `lib/core/constants/shared_prefs_keys.dart:13-14`
- **Fix status**: ⚠️ Fix correct but Supabase already has server-side OTP limits — **Applied:** SHA-256-hashed SharedPreferences keys (commit `f5cc5b1`); server-side GoTrue rate limits remain the primary defense

**Vulnerability**: OTP attempt counter in SharedPreferences with email in plaintext key name. Trivial to reset by clearing app data. However: Supabase already enforces server-side rate limits (3 OTP requests per 60s per email/IP). The client-side counter is cosmetic.

**Fix**: Hash email for SharedPreferences key (`sha256`). But primary defense is Supabase's built-in rate limiting which operates on the server.

---

### S-APP-005 🟠 Privacy Zone Radius Has No Upper Bound
- **Files**: `lib/features/settings/screens/privacy_zones_screen.dart:73,100-104`, `lib/features/settings/providers/privacy_zone_provider.dart:59-63`, `supabase/migrations/20260507000000_user_privacy_zones.sql:37-48`
- **Fix status**: ✅ Verified correct — **Applied:** commit `4c8fd2b` (client clamp via `AppConstants.maxPrivacyZoneRadiusMeters`) + migration `20260721000001` (DB CHECK `radius_m <= 5000.0`)

**Vulnerability**: 100km radius blanks out 31,400 km² of public trails. Causes `ST_DWithin` performance degradation on large GiST indexes.

**Fix**: 
- Client-side: clamp to 5000m in dialog and provider (defense-in-depth)
- DB: `CHECK (radius_m > 0 AND radius_m <= 5000.0)`
- Industry standard: Strava uses ~1km fog radius. No legitimate use case >5000m.

---

### S-APP-006 🟠 User Input Stored Without Sanitization
- **Files**: Multiple screens — display name, group names, ride names/descriptions, route names
- **Fix status**: ✅ Verified correct — **Applied:** `InputSanitizer` (NFKC + control-char strip + length clamp) at all 5 trust boundaries (commit `ade1867`) + DB length CHECK constraints (migration `20260804000001`)

**Vulnerability**: Only `.trim()` applied. No unicode normalization (NFKC), no control character stripping (`\x00-\x1F`), no length enforcement (DB has no CHECK constraints).

**Fix**: 
1. Create `InputSanitizer` utility: NFKC normalize + strip control chars + length clamp
2. Apply at every trust boundary (screen → provider → DB)
3. DB CHECK constraints as backstop
4. XSS is not a direct risk (native Flutter rendering) but future-proof with sanitization

---

### S-APP-007 🟡 File Uploads Lack Magic Byte Validation
- **Files**: `lib/features/tracking/engine/tracking_engine.dart:648-714`, `lib/features/profile/providers/profile_provider.dart:216-309`
- **Fix status**: ✅ Verified correct — **Applied:** commit `9dafb14` (`UploadValidator` magic-byte checks for JPEG/PNG/WebP/HEIC; dangerous upload-as-is fallback removed — invalid images rejected with `ValidationError`)

**Vulnerability**: Extension check only. Fallback-upload on decode failure stores malformed/arbitrary files. Supabase's `allowed_mime_types` checks HTTP Content-Type header, not file bytes.

**Fix**: 
1. Validate magic bytes (first 4-12 bytes against JPEG/PNG/WebP/HEIC signatures)
2. Attempt decode via `dart:ui` AND `image` package
3. **Reject on failure** — never upload as-is (remove the dangerous fallback path)
4. Future: Supabase Edge Function for server-side magic byte validation

---

### S-APP-008 🟡 Session Recovery Stores Activity State in Plaintext
- **Files**: `lib/core/constants/shared_prefs_keys.dart:9-12`, `lib/features/tracking/engine/tracking_engine.dart:175-177,730-733`
- **Fix status**: ✅ Verified correct — **Applied:** commit `684f18e` (`TrackingSecureStore` over `flutter_secure_storage`; 3 keys migrated; `pendingRecoveryRideId` stays in-memory via Riverpod)

**Vulnerability**: `tracking_in_progress`, `tracking_started_at`, `pending_recovery_ride_id` in unencrypted SharedPreferences. Accessible on jailbroken/rooted devices.

**Fix**: Migrate to `flutter_secure_storage` (Android EncryptedSharedPreferences / iOS Keychain). Three keys only — minimal storage requirement.

---

### S-APP-009 🟡 Ride Privacy Default Not Enforced at Save Time
- **Files**: `lib/features/tracking/engine/tracking_engine.dart:522-578`, `lib/features/tracking/screens/ride_summary_screen.dart:67-130`
- **Fix status**: ✅ Verified correct — **Applied:** 3 layers (engine `force=false` default in `makeRidePublic` — commit `05130ef`; DB trigger `enforce_ride_privacy_default()` — migration `20260721000002`; explicit "Publish" passes `force=true`/`override_privacy_default`)

**Vulnerability**: `isPublicByDefault` profile setting only controls UI auto-save routing. Modded client calling `makeRidePublic()` directly ignores the setting.

**Fix**: Three layers: (1) engine check with `force=false` default, (2) DB trigger reads `profiles.is_public_by_default` and forces `is_public=false` if `always_private` and no override, (3) explicit "Publish" button passes `force=true` to allow override.

---

### S-APP-010 🔵 Any Auth Error Redirects to Login (Transient Error Logs Out)
- **File**: `lib/core/router/app_router.dart:51-79`
- **Fix status**: ✅ Verified correct — **Applied:** commit `817d227` (router redirect differentiates `UnauthorizedError` → `/login` from transient errors → stay)

**Fix**: Differentiate auth errors (redirect to `/login`) from network errors (stay on current screen, show retry). Implement `error` handling in router redirect that checks error type.

---

### S-APP-011 🔵 Password Reset Session Verification
- **Files**: `lib/features/auth/screens/reset_password_screen.dart:40-56`, `lib/core/router/app_router.dart:95-97`
- **Fix status**: ℹ️ Low risk — Supabase requires active session for password change — **Applied:** none (no action required)

**Fix**: Add `session.user.aud == 'authenticated'` check to verify session was established via recovery link. Supabase's built-in protection already mitigates this but defense-in-depth is beneficial.

---

## Section 3: Tracking Engine

### S-TRK-001 🔴 Complete GPS Data Loss on App Kill
- **Files**: `lib/features/tracking/engine/tracking_engine.dart:138-142,328-356`, iOS: `AppDelegate.swift:22-24,39-46`
- **Fix status**: ❌ The original proposal was incomplete (iOS native side cleared positions on start) — **resolved & applied:** commit `acd917b` (file-based `TrackingPointStore` WAL on every emit/tick, `_hydrateFromRecovery()` before native clear, native flush per batch + `applicationWillTerminate`, atomic `stopAndGetPositions()`, `getRecoveryPositions()`, paused-vs-active recovery)

**Vulnerability**: `_pointBuffer` lives exclusively in Dart memory. On app kill: ALL points lost (Android), up to 9 lost (iOS — flushes every 10). Recovery flow calls `IosLocationService.start()` which **clears** all accumulated positions (`self.positions.removeAll()`), destroying crash-survived data.

**SoTA Fix**:
- Persist `_pointBuffer` to local storage (Hive/Isar) on EVERY `_emitState()` AND every GPS tick (write-ahead log)
- On recovery, LOAD persisted points before the native clear
- iOS: flush to file on every position, not every 10
- On `applicationWillTerminate` (observer `handleAppWillTerminate` in `AppDelegate.swift`): flush all pending positions

---

### S-TRK-002 🔴 Distance Accumulates While Tracking Is Paused
- **File**: `lib/features/tracking/engine/tracking_engine.dart:328-350,394-415`
- **Fix status**: ✅ Verified correct — **Applied:** early-return guard in `_processRawPosition` (bundled in commit `acd917b`)

**Vulnerability**: `_processRawPosition` has no guard for `TrackingStatus.paused`. GPS keeps running, `_pointBuffer` keeps growing, `distanceMeters` keeps increasing. Only the elapsed timer stops.

**Fix**: Add `if (prevState.status != TrackingStatus.active) return;` at top of `_processRawPosition`. Also: cancel GPS subscription on pause (battery fix — see S-TRK-010).

---

### S-TRK-003 🔴 Speed from Geolocator Can Be -1.0 (Corrupts Averages)
- **File**: `lib/features/tracking/engine/tracking_engine.dart:286`
- **Fix status**: ✅ Verified correct — **Applied:** negative/implausible speed guard + delta-distance/delta-time fallback (bundled in commit `f2e6b7f`)

**Vulnerability**: `pos.speed` returns `-1.0` when unavailable. `-1.0 * 3.6 = -3.6 km/h` — pollutes speed window, corrupts `_maxSpeedKmh`, corrupts `avgSpeedKmh`.

**Fix**: Guard against negative values AND compute delta-distance/delta-time fallback speed:
```dart
if (speedMs >= 0 && speedMs < 100) { rawSpeed = speedMs * 3.6; }
else { /* compute from distance/time delta */ }
```

---

### S-TRK-004 🔴 iOS `_processNativePositions` Silent Deadlock
- **File**: `lib/features/tracking/engine/tracking_engine.dart:359-375`
- **Fix status**: ✅ Verified correct — **Applied:** engine-side `.timeout(5s)` in `f2e6b7f`; `ios_location_service.dart` MethodChannel-level timeout in `768e218` (both layers committed)

**Vulnerability**: `_processingNativePositions` flag gets stuck `true` if `IosLocationService.getPositions()` hangs indefinitely (MethodChannel has no timeout). iOS tracking silently stops forever.

**Fix**: Add `.timeout(const Duration(seconds: 5))` to the `getPositions()` future. The `TimeoutException` flows into `.catchError()`, and `.whenComplete()` resets the guard flag.

Also: add MethodChannel-level timeout in `ios_location_service.dart`.

---

### S-TRK-005 🟠 Kalman Filter Is Position-Only (No Velocity State)
- **File**: `lib/features/tracking/engine/tracking_engine.dart:271-283`
- **Fix status**: ⚠️ Two sub-issues: (A) filter is position-only (lag), (B) filtered points are PERSISTED — **Applied:** both sub-issues fixed (bundled in commit `f2e6b7f`): (A) 4-state constant-velocity Kalman with `v·dt` prediction for live display; (B) `TrackPoint` now stores raw GPS (pre-filter)

**Issue A**: Two independent 1D Kalman filters (lat, lng) with no velocity state. At cycling speeds (7 m/s), produces 7-15m lag. This is an **IIR smoother**, not a true Kalman filter.

**Issue B (critical)**: The Kalman-filtered lat/lng are stored in `TrackPoint` instead of raw GPS. This destroys original data and introduces systematic lag into persisted routes.

**SoTA Fix**:
1. Store RAW GPS from `Position` in `TrackPoint` (before Kalman)
2. Use 4-state constant-velocity Kalman (`[lat, lng, v_lat, v_lng]`) for live display only
3. If 4-state is too complex: document the IIR filter as a smoother, add velocity prediction: `_lat += _vLat * dt`

---

### S-TRK-006 🟠 Barometric Altitude Ungrounded (±80m Systematic Error)
- **File**: `lib/features/tracking/engine/tracking_engine.dart:742-745`
- **Fix status**: ✅ Verified correct — **Applied:** baro offset calibrated against first valid GPS altitude (Android + iOS paths; bundled in commit `f2e6b7f`)

**Vulnerability**: Uses 1013.25 hPa (ISA standard) as reference pressure. Real sea-level pressure varies 990-1040 hPa. A 10 hPa error → ~80m altitude error.

**Fix**: Calibrate baro offset against first valid GPS altitude on startup:
```dart
if (!_baroCalibrated && gpsAltitude > -1000 && gpsAltitude < 9000) {
  _baroOffset = gpsAltitude - _pressureToAltitude(_lastRawPressure);
  _baroCalibrated = true;
}
```

**Additional finding**: `pos.altitude` is NEVER read — CoreLocation's fused GPS+baro altitude is ignored on iOS. Altitude comes exclusively from `sensors_plus` barometer stream.

---

### S-TRK-007 🟠 Elevation Gain Inflated by Barometer Noise
- **File**: `lib/features/tracking/engine/tracking_engine.dart:308-314`
- **Fix status**: ✅ Verified correct — **Applied:** 3-layer protection via `ElevationAccumulator` (5-sample moving average, 2m hysteresis, 5 m/s climb-rate rejection; tests `elevation_accumulator_test.dart`, commit `63e9105`)

**Vulnerability**: Every positive 0.1m delta (from sensor noise) counted as gain. 2-hour ride at 1Hz barometer: ~200-1000m phantom elevation gain.

**Fix**: Three-layer approach:
1. Moving average on altitude (5-sample window)
2. Hysteresis threshold (2m deadband — matches Strava)
3. Reject impossible climb rates (>5 m/s delta)

---

### S-TRK-008 🟠 Photo Conversion Blocks UI Thread
- **Files**: `lib/features/tracking/engine/tracking_engine.dart:665-695`
- **Fix status**: ✅ Verified correct — **Applied:** `ImageProcessor` isolate-first (pure Dart `img` decode in `Isolate.run`, Flutter-codec fallback for HEIC; used by ride photos + avatar; tests `image_processor_test.dart`, commit `e79b250`)

**Vulnerability**: `ui.instantiateImageCodec()` runs on main isolate — 2-5s freeze on older devices for 12MP HEIC images.

**Fix**: Use `Isolate.run()` with `image` package (pure Dart decode/resize/encode) OR use `flutter_image_compress` (native FFI, off-main-thread automatically). The `image` package may not decode HEIC — verify and fall back to `ui.instantiateImageCodec` wrapped in `compute()`.

---

### S-TRK-009 🟡 Photo Upload Has No Retry Logic
- **File**: `lib/features/tracking/engine/tracking_engine.dart:648-714`
- **Fix status**: ✅ Verified correct — **Applied:** commit `f2e6b7f` (exponential backoff, 3 attempts `[2s, 4s, 8s]` ±25% jitter, 4xx not retried; test `retry_uploads_test.dart`)

**Vulnerability**: Single transient network failure during storage upload loses entire ride (triggers `_cleanupRide` which deletes ride + all uploaded photos).

**Fix**: Exponential backoff retry (3 attempts, backoff `[1s, 2s, 4s]` capped at 8s). Wrap only the upload + DB insert, not the outer `makeRidePublic` — error handling still runs if all retries exhausted.

---

### S-TRK-010 🟡 Pause Does Not Stop GPS (Battery Drain)
- **File**: `lib/features/tracking/engine/tracking_engine.dart:394-415`
- **Fix status**: ✅ Verified correct — **Applied:** commit `f2e6b7f` (GPS/barometer/timer cancelled on pause via extracted `_startGpsStream`/`_startBarometerStream`/`_startTimer`, restarted on resume)

**Fix**: Cancel `_positionSub` on pause (Android) / call `IosLocationService.stop()` (iOS). Restart on resume. 1-3s GPS re-acquisition on resume is acceptable. For auto-pause (traffic lights), consider reduced accuracy instead of full stop.

---

### S-TRK-011 🟡 Point Buffer on iOS Can Grow Unboundedly
- **File**: `lib/features/tracking/engine/tracking_engine.dart:359-375`
- **Fix status**: ✅ Verified correct — **Applied:** commit `75b3613` (chunked processing, 15 pts/chunk, `await Future.delayed(Duration.zero)` between chunks; 5 new tests)

**Vulnerability**: iOS polling (`_processNativePositions`) processes ALL accumulated positions in one event loop tick. 100+ points × ~1ms processing = ~100ms UI thread blocking = ~6 dropped frames.

**Fix**: Process in chunks of 15 points, yield with `await Future.delayed(Duration.zero)` between chunks. The `_processingNativePositions` guard prevents re-entrance.

---

### S-TRK-012 🟡 Partial Segment Insert Leaves Orphaned Records
- **File**: `lib/features/tracking/engine/tracking_engine.dart:491-520`
- **Fix status**: ⚠️ Cascade delete partially mitigates, but still leaves window — **Applied:** commit `4e4364f` (single bulk insert + `LineSimplifier` Douglas-Peucker 3m + explicit `trail_segments` cleanup in `_cleanupRide` closes the orphan window)

**Current code**: Manual batching into 20-row chunks with no transaction. If batch 2/10 fails, batches 0-1 are committed.

**Mitigation found**: `rides` table has `ON DELETE CASCADE` on `trail_segments.ride_id`. So `_cleanupRide` deleting the ride DOES cascade-delete orphaned segments. However, a window exists between successful batch insert and eventual cleanup.

**Fix**: 
1. Use single bulk insert (postgREST handles large arrays — no need to batch manually)
2. Add segment cleanup to `_cleanupRide` (defense-in-depth even with cascade)

---

### S-TRK-013 🟡 `hasActiveRide()` Doesn't Differentiate Paused vs Active
- **Files**: `lib/features/tracking/engine/tracking_engine.dart:730-733`, `lib/features/auth/screens/splash_screen.dart:99-103`, `lib/features/map/screens/map_screen.dart:114-159`
- **Fix status**: ✅ Verified correct — **Applied:** `splash_screen.dart` reads `TrackingSecureStore.wasPaused()` and sets `'recovery_paused'`/`'recovery'`; map dialog differentiates (bundled in commit `acd917b`)

**Vulnerability**: `recoveryId == 'recovery_paused'` is dead code — splash_screen always sets `'recovery'`. User sees "Ride in progress" dialog even when tracking was paused.

**Fix**: In splash_screen.dart, read `trackingWasPaused` from SharedPreferences before setting recovery state:
```dart
final wasPaused = prefs.getBool('tracking_was_paused') ?? false;
ref.read(pendingRecoveryRideIdProvider.notifier).state = wasPaused ? 'recovery_paused' : 'recovery';
```

---

### S-TRK-014 🔵 iOS Native Flush Is Asynchronous — Data Window on Stop
- **Files**: `lib/shared/services/ios_location_service.dart`, `ios/Runner/AppDelegate.swift`
- **Fix status**: ⚠️ Current code is safe (serial dispatch queue + `queue.sync` ensures ordering), but two-call round-trip is fragile — **Applied:** atomic `stopAndGetPositions()` single-call round-trip (bundled in commit `acd917b`)

**Fix**: Combine `stop()` and `getAndClearPositions()` into atomic `stopAndGetPositions()` — single method channel call that stops manager, drains buffer, clears, and persists synchronously on the serial queue.

---

### S-TRK-015 🔵 Magic Numbers for Kalman Filter (Q=3, R=10)
- **File**: `lib/features/tracking/engine/tracking_engine.dart:108-114`
- **Fix status**: ℹ️ Works for cycling in good GPS conditions but degrades at walking speed and poor GPS — **Applied:** none (documented only; constants now carry rationale comments in code)

**SoTA**: Extract to documented named constants with rationale. Ideally: adaptive Q from speed×Δt and adaptive R from GPS `accuracy` field. Current Q/R ratio (0.3) is reasonable for cycling but should be documented.

---

### S-TRK-016 🔵 `_emitState` Called After Timer Cancel
- **File**: `lib/features/tracking/engine/tracking_engine.dart:421-445`
- **Fix status**: ℹ️ No actual race — Dart is single-threaded. `Timer.cancel()` marks timer inactive synchronously. Code is safe. Reorder for clarity if desired. — **Applied:** none (no action required)

---

## Section 4: Social Features

### S-SOC-001 🔴 TOCTOU in `blockUser`
- **File**: `lib/features/social/services/social_service.dart:138-148`
- **Fix status**: ✅ Verified correct — **Applied:** atomic `block_user(p_target_id)` SECURITY DEFINER RPC (migration `20260806000001`, commit `1d85e27`); Dart `blockUser` is a single `rpc('block_user')` call

**Vulnerability**: Three separate round-trips (SELECT → DELETE → INSERT). Concurrent `blockUser` from other user or concurrent `sendFriendRequest` creates data races.

**Fix**: Atomic RPC:
```sql
CREATE OR REPLACE FUNCTION public.block_user(p_target_id UUID) RETURNS VOID
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
BEGIN
  DELETE FROM public.friendships
  WHERE (requester_id = auth.uid() AND addressee_id = p_target_id)
     OR (addressee_id = auth.uid() AND requester_id = p_target_id);
  INSERT INTO public.friendships (requester_id, addressee_id, status)
  VALUES (auth.uid(), p_target_id, 'blocked');
END; $$;
```

Then from Dart: `rpc('block_user', params: {'p_target_id': userId})`.

---

### S-SOC-002 🔴 Mutual `sendFriendRequest` Race — Duplicate Pending Rows
- **File**: `lib/features/social/services/social_service.dart:117-125`
- **Fix status**: ✅ Verified correct — **Applied:** atomic `send_friend_request(p_target_id)` RPC with mutual auto-accept (migration `20260807000001`, commit `d7f2334`); UI shows mutual-request dialog; 5 new l10n strings in 18 ARB files

**Vulnerability**: Two users simultaneously send requests → both SELECT see no row → both INSERT → two pending rows.

**Fix**: UNIQUE constraint on `(LEAST(requester_id, addressee_id), GREATEST(requester_id, addressee_id))` + normalization + RPC that auto-accepts on mutual request.

---

### S-SOC-003 🔴 No Feed Payload Validation + Payload Type Crash
- **Files**: `lib/features/social/providers/social_feed_provider.dart:146-161`, `lib/shared/models/feed_item.dart:21`
- **Fix status**: ✅ Fix implemented — **Applied:** migration `20260808000001` + commit `a2d60aa` (3 layers: DB CHECK `social_feed_payload_check`, `SocialFeedValidator.validatePayload()`, `FeedItem._parsePayload()` safe JSONB conversion; 17 tests across 3 suites)

**Vulnerability**: `payload` is JSONB (can be object/array/null/scalar). Freezed's `as Map<String, dynamic>?` crashes on arrays and scalars with `_CastError`.

**Fix applied** (3 layers):
1. DB `CHECK` constraint `social_feed_payload_check` — validates JSONB structure per type via `jsonb_typeof`
2. Dart pre-insert validation: `SocialFeedValidator.validatePayload()` in `social_feed_provider.dart`
3. Custom `_parsePayload` handler on `FeedItem.payload` — safely converts any JSONB value:
```dart
static Map<String, dynamic> _parsePayload(dynamic v) {
  if (v is Map<String, dynamic>) return v;
  if (v is Map) return v.cast<String, dynamic>();
  return {};
}
```

**Tests**: `test/shared/models/feed_item_test.dart` (7 tests) + `test/features/social/services/social_feed_validator_test.dart` (10 tests). Full suite: 294/295 (1 pre-existing env failure).

---

### S-SOC-004 🔴 Unsafe Type Cast + `DateTime.parse` Without Validation
- **File**: `lib/features/social/services/social_service.dart:16-17,231,243`
- **Fix status**: ✅ Verified correct — **Applied:** (commit `e2f118b`) — public static `SocialService.cleanRow`/`cleanMap` (never throw; plain `Map` cast via `cast<String, dynamic>()`, else null) + `parseTimestamp` (`DateTime.tryParse`, null for missing/malformed — **no** `DateTime.now()`/epoch fallback); `getFriendRequests()` returns `FriendRequestsResult{requests, dropped}` with per-row validation (map + non-empty String `friendship_id`/`user_id` + valid `created_at`), skipped rows warn-logged and counted; all row/join casts in the file rerouted through the helpers; `FriendsGroupsState.warnings` surfaces partial-load notices shown via non-blocking `PartialDataBanner` on RequestsScreen/FriendsTab; 2 new l10n keys in all 18 ARB files; tests in `test/social/services/row_parsing_test.dart`

**Vulnerability**: `row as Map<String, dynamic>` crashes on non-Map Supabase responses. `DateTime.parse` crashes on null/malformed timestamps.

**Fix**: 
- `_cleanRow`: use `if (row is Map<String, dynamic>) return row; if (row is Map) return row.cast(); return {}`
- Timestamps: use `DateTime.tryParse(m['created_at'] as String? ?? '') ?? DateTime.now()`
- Apply to ALL `DateTime.parse` call sites (at least 4)

---

### S-SOC-005 🟠 Feed Refresh Uses Client Clock (Skips/Duplicates Items)
- **File**: `lib/features/social/providers/social_feed_provider.dart:79-99`
- **Fix status**: ✅ Verified correct — **Applied:** commit `942ff4c`

**Vulnerability**: `DateTime.now()` on refresh called with server-originated timestamps. Client clock skew causes: client-ahead → skip items, client-behind → duplicate items.

**Fix**: Use `current.items.first.createdAt` (came from server) as cursor instead of client `DateTime.now()`. Dedup by `id`. Client clock only for UX throttle (15-second debounce).

---

### S-SOC-006 🟠 Blocked Users See Blocker's Feed + Route Geometry
- **Files**: `lib/features/social/providers/social_feed_provider.dart:40-43`, `lib/features/social/widgets/ride_route_preview.dart:44-48`, `supabase/.../initial_schema.sql:238-239`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260809000001` (commit `aecd4d4`): `social_feed_safe` security view (security_barrier + security_invoker) with 2-direction blocklist anti-join + `social_feed_select_public`/`rides_select_public` policies recreated with the anti-join. Test `opt-025` (21/21).

**Vulnerability**: No blocklist filtering in feed queries or ride route queries. A user who blocked another still sees their content.

**Fix**: 
1. Create `social_feed_safe` view with `security_barrier` + blocklist anti-join:
```sql
WHERE NOT EXISTS (SELECT 1 FROM friendships f WHERE f.status = 'blocked' AND (
  (f.requester_id = auth.uid() AND f.addressee_id = sf.user_id) OR
  (f.addressee_id = auth.uid() AND f.requester_id = sf.user_id)
))
```
2. Add blocklist check to `rides_select_public` RLS policy
3. Update app queries to use the view

---

### S-SOC-007 🟠 No Rate Limiting on User Search (Enumeration)
- **File**: `lib/features/social/services/social_service.dart:86-109`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260809000002` (commit `e786183`): `rate_limits` table (deny-all RLS) + `check_rate_limit()` atomic fixed-window bucket (30 calls / 10 min) + `search_users()` SECURITY DEFINER RPC. Test `opt-026` (12/12).

**Vulnerability**: .ilike + 50-result limit without rate limiting. ~1000 queries can enumerate all users via prefix brute-force (`a`, `aa`, `ab`...). Client-side debounce is trivial to bypass (direct API calls).

**Fix**: DB-side rate limiter:
```sql
CREATE TABLE public.rate_limits (
  user_id UUID REFERENCES profiles(id), endpoint TEXT,
  window_start TIMESTAMPTZ, call_count INT DEFAULT 1,
  PRIMARY KEY (user_id, endpoint, window_start)
);
```
Plus `check_rate_limit()` function called from RPC wrapper around `searchUsers`.

---

### S-SOC-008 🟠 In-Memory Block Filter After DB Query
- **File**: `lib/features/social/services/social_service.dart:103`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260809000002` (commit `e786183`): received-block filter moved into `user_search_view` (NULL-safe `WHERE NOT COALESCE(...)`).

**Vulnerability**: `.where((u) => !_isReceivedBlock(u))` runs AFTER `.limit(50)`. If 40/50 results are blocked, user sees only 10.

**Fix**: Move block filter into `user_search_view` WHERE clause so `.limit(50)` operates on the final visible set:
```sql
WHERE NOT (f_sub.status = 'blocked' AND f_sub.requester_id != auth.uid())
```

---

### S-SOC-009 🟡 Memory Exhaustion via Crafted EWKB with 100k Points
- **File**: `lib/shared/utils/geography_parser.dart:116-128`
- **Fix status**: ✅ Verified correct — **Applied:** commit `1a9da72` (cap lowered to 10k in EWKB + GeoJSON paths, checked before allocation; coordinate bounds + NaN/Inf rejection → whole parse fails).

**Vulnerability**: Parser accepts 100k points → ~25-30MB memory allocation for LatLng objects. Not a realistic DoS (data comes from user's own rides), but defensively lower limit.

**Fix**: Lower limit to 10,000 points (~3MB + ~160KB raw bytes). Also validate coordinate bounds (`lng.abs() > 180 || lat.abs() > 90` → reject).

---

### S-SOC-010 🟡 `exp()` Overflow in Mercator Projection
- **File**: `lib/shared/utils/projection.dart:24`
- **Fix status**: ℹ️ Not exploitable through normal app usage (only called with valid LatLng objects) — **Applied:** none (no action required)

**Fix**: Clamp y to ±20037508.34 (Web Mercator valid range) before `exp()` computation. Use `math.sinh()` for numerical stability in modern Dart (2.17+).

---

### S-SOC-011 🟡 Cursor Pagination UUID Comparison
- **File**: `lib/features/social/providers/social_feed_provider.dart:46-52`
- **Fix status**: ℹ️ Not a bug — PostgreSQL UUID `<` comparison is correct (128-bit integer comparison) — **Applied:** none (no action required; composite `(created_at DESC, id DESC)` index still open as a perf follow-up)

**Real gaps**: 
1. Missing composite index `(created_at DESC, id DESC)` for efficient tiebreaker
2. Use `.toUtc().toIso8601String()` for timestamp cursor (not local time with offset)

---

### S-SOC-012 🟡 Double-OR Pattern Inefficient
- **File**: `lib/features/social/services/social_service.dart:34-36`
- **Fix status**: ✅ Verified correct — **Applied:** commit `e786183` — **Dart-only fix** (single AND-of-OR `bothDirectionsFilter` in `social_service.dart:78` across all two-sided friendship queries). **Attribution corrected:** migration `20260809000002` contains no AND-of-OR SQL — its header lists only S-SOC-007/008/015; this change lives entirely in Dart.

**Fix**: Replace chained `.or()` calls with direct AND-of-OR pairs:
```dart
.or('and(${colRequesterId}.eq.$uid,${colAddresseeId}.eq.$userId),'
    'and(${colRequesterId}.eq.$userId,${colAddresseeId}.eq.$uid)')
```
Or better: use an RPC that leverages the `(requester_id, addressee_id)` composite index.

---

### S-SOC-013 🟡 Route Geometry Access Directly from `rides` Table
- **File**: `lib/features/social/widgets/ride_route_preview.dart:44-48`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260809000001` (commit `aecd4d4`): blocklist anti-join added to `rides_select_public`; no Dart change needed (`ride_route_preview`/`ride_detail_sheet` covered by RLS).

**Vulnerability**: Queries `rides` table directly (not `public_trails` view). Blocked users bypass. Privacy zones not applied to the full route LineString.

**Fix**: Add blocklist check to `rides_select_public` RLS policy. Consider privacy zone intersection check on route geometry.

---

### S-SOC-014 🔵 Orphaned Admin Trigger During Cascade Delete
- **File**: `supabase/migrations/20260603000000_friends_groups.sql:453-470`
- **Fix status**: ✅ Verified correct — **Applied:** covered by migration `20260725000001` (S-DB-005): `handle_admin_deletion()` guards with `IF EXISTS (SELECT 1 FROM groups WHERE id = OLD.group_id)` before promoting

**Issue**: When group is cascade-deleted, `handle_admin_deletion` fires for each deleted admin row and calls `promote_next_admin` on the (now-deleted) group. Currently a silent no-op.

**Fix**: Add guard in trigger function: `IF EXISTS (SELECT 1 FROM groups WHERE id = OLD.group_id) THEN ...`

---

### S-SOC-015 🔵 createGroupAtomic Returns Client Timestamps
- **File**: `lib/features/social/services/social_service.dart:283-292`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260809000002` + commit `e786183` (`create_group_atomic` returns `{id, created_at, updated_at}` via `RETURNING`; client uses server timestamps).

**Issue**: `DateTime.now()` on client differs from DB `DEFAULT NOW()`. Used for cursor pagination or sync — could cause ordering issues.

**Fix**: Return server timestamps via `RETURNING created_at, updated_at` in the RPC. Parse in Dart:
```dart
final result = await rpc('create_group_atomic', params: {...}) as Map;
// return VGroup with DateTime.parse(result['created_at'])
```

---

## Section 5: Flutter Code Quality

### S-CQ-001 🔴 `_suppressAuthEvents` Race Condition
- **File**: `lib/features/auth/providers/auth_provider.dart:25,44,77-84`
- **Fix status**: ✅ Verified correct — **Applied:** commit `1864bf2` (monotonic `_authTxId`/`_settledTxId` counter, re-check after every await; `verifyOtp` catch race closed in remediation).

**Vulnerability**: Raw mutable boolean shared across async boundaries. Can be left in wrong state if `sendOtp()` and `verifyOtp()` interleave. Additionally: `signInWithOtp()` emits zero events in gotrue 2.21.0+, so the suppression flag does nothing currently.

**Fix**: Replace with monotonic transaction counter (`_authTxId`):
```dart
final txId = ++_authTxId;
await supabase.auth.signInWithOtp(...);
if (txId != _authTxId) return; // superseded, bail
state = AsyncData(AuthState(user: currentUser));
```

---

### S-CQ-002 🔴 Session Recovery Uses `.first.timeout(5s)` — Always Fires
- **File**: `lib/main.dart:222-235`
- **Fix status**: ✅ Verified correct — **Applied:** commit `391ac82` (wait gated on session expiry — verified against gotrue 2.26.0 source; the audit's literal `currentUser == null` snippet was flawed and would dead-wait on logged-out starts).

**Vulnerability**: `setInitialSession` already emits the session. The `.where((event) => event != initialSession)` filters it out. No subsequent event arrives. **5-second dead delay on EVERY cold start.**

**Fix**: Only wait on the stream if `currentUser == null`:
```dart
if (SupabaseConfig.currentUser == null) {
  await supabase.auth.onAuthStateChange
    .where((e) => e.event != AuthChangeEvent.initialSession)
    .first.timeout(5.seconds);
}
```

---

### S-CQ-003 🔴 `build()` Stream Listener Leaks (No `ref.onDispose`)
- **File**: `lib/features/auth/providers/auth_provider.dart:39-50`
- **Fix status**: ✅ Verified correct — **Applied:** commit `1864bf2` (`_authSub` + `ref.onDispose(() => _authSub?.cancel())`).

**Vulnerability**: `onAuthStateChange.listen()` in `build()` with no `ref.onDispose()` cancellation. GoTrue's BehaviorSubject holds reference to listener closure → `AuthNotifier` instance can't be GC'd. Lifetime leak.

**Fix**: `StreamSubscription? _authSub; ref.onDispose(() => _authSub?.cancel()); _authSub ??= supabase.auth.onAuthStateChange.listen(...)`.

---

### S-CQ-004 🔴 `_initAutoSave` Silently Drops Ride When Profile Loading
- **File**: `lib/features/tracking/screens/ride_summary_screen.dart:63-69`
- **Fix status**: ✅ Verified correct — **Applied:** commit `32b2a1b` (`await ref.read(profileProvider.future)`; error falls back to manual form, ride never dropped).

**Vulnerability**: `profileAsync.valueOrNull` returns null during loading → `if (profile == null) return;` → ride never persisted.

**Fix**: Use `await ref.read(profileProvider.future)` — awaits the in-flight fetch. After initial load, returns completed future synchronously.

---

### S-CQ-005 🟠 OTP Auto-Verify Fires on Every 6th Character (Wastes Rate Limits)
- **File**: `lib/features/auth/screens/verify_email_screen.dart:350-352`
- **Fix status**: ✅ Verified correct — **Applied:** commit `fb5ede7` (pure `shouldAutoVerify` transition detection; loading + blocked guards).

**Vulnerability**: `if (_codeCtrl.text.length == 6) _verify()` fires on ALL 6-char states, including backspace from 7→6. Unnecessary API calls.

**Fix**: Transition detection + loading guard:
```dart
if (prevLen != 6 && value.length == 6 && !_loading) _verify();
prevLen = value.length;
```

---

### S-CQ-006 🟠 `_profileCache` Never Invalidated (FriendsTab)
- **File**: `lib/features/social/screens/friends_tab.dart:29-36`
- **Fix status**: ✅ Verified correct — **Applied:** commit `94a29df` (`friendProfileProvider` — `FutureProvider.autoDispose.family<Profile?, String>`; invalidated on pull-to-refresh).

**Vulnerability**: `Map<String, Profile?> _profileCache` on StatefulWidget. Never cleared → stale names/avatars shown indefinitely.

**Fix**: Riverpod `FutureProvider.family<Profile?, String>` — automatic caching, `autoDispose` on no watchers, invalidation on pull-to-refresh.

---

### S-CQ-007 🟠 `geography_parser` Returns `LatLng(0,0)` for ALL Failures
- **File**: `lib/shared/utils/geography_parser.dart`
- **Fix status**: ✅ Verified correct — **Applied:** commit `1a9da72` (`parseGeography` → `LatLng?`, all failure paths null + warn; models nullable; all consumers null-guarded).

**Vulnerability**: `LatLng(0,0)` is a REAL location (Atlantic Ocean off Ghana). Silent data corruption — markers at 0,0, distances from 0,0, coordinates stored in DB as 0,0.

**Fix**: Return `LatLng?` — forces callers to handle with `?.` or `if (parsed != null)`. Log failures for discoverability.

---

### S-CQ-008 🟠 `error_mapper` Over-Captures as `UnauthorizedError`
- **File**: `lib/core/extensions/error_mapper.dart:26-29`
- **Fix status**: ✅ Verified correct — **Applied:** commit `f1daf58` (exhaustive `AuthException.code` switch over the gotrue 2.26 catalog; default → `ServerError` + warn; session family only → `UnauthorizedError`).

**Vulnerability**: Catch-all `const UnauthorizedError()` for ANY unmatched `AuthException`. Rate limits, validation errors, server errors shown as "Session expired" — misleading.

**Fix**: Exhaustive switch on `AuthException.code`:
- Known codes: map to specific error types
- `session_not_found`, `invalid_jwt` → `UnauthorizedError`
- `validation_error` → `ValidationError`
- default → `ServerError` (log unmapped codes for future additions)

---

### S-CQ-009 🟡 `incrementLocalShards` Discards Increments on Error State
- **File**: `lib/features/profile/providers/profile_provider.dart:104-114`
- **Fix status**: ✅ Verified correct — **Applied:** commit `6b38979` (authoritative-total design: `collectPrisma` returns RPC `new_total`; `applyShardTotal` monotonic `max`, queued totals replay `max(fetched, max queued)` exactly-once. Round-1 increment-replay double-count was verifier-proven and replaced).

**Vulnerability**: `if (state.valueOrNull == null) return;` — if profile provider is in error state, prisma shard count in UI doesn't update.

**Fix**: Queue pending increments in `_pendingShardIncrements` list. Replay when provider successfully rebuilds.

---

### S-CQ-010 🟡 Multiple State Updates Per GPS Tick (Excessive Rebuilds)
- **File**: `lib/features/tracking/engine/tracking_engine.dart:345-355`
- **Fix status**: ✅ Verified correct — **Applied:** commit `ba8affa` (`TrackingState` `==`/`hashCode`: scalars by value, points/lastRide by identity; verified via Riverpod 3 `updateShouldNotify` `==`).

**Vulnerability**: State updated on EVERY GPS tick (1Hz) + every 50 points + every 5s. `TrackingState` has no `==` override → every `AsyncData(newState)` triggers rebuilds regardless of value change.

**Fix**: 
1. Add `==` and `hashCode` to `TrackingState` (prevent unnecessary rebuilds)
2. Add change detection: only update state if values changed beyond threshold
3. Consumer widgets use `.select()` to watch only needed fields

---

### S-CQ-011 🟡 `_showFatalError` Calls `exit(0)` Without Flushing Logger
- **File**: `lib/main.dart:86-105`
- **Fix status**: ✅ Verified correct — **Applied:** commit `391ac82` (`AppLogger.flushSync()` + `await AppLogger.markCrash('Fatal error')` before `exit(0)`).

**Vulnerability**: `exit(0)` terminates immediately — pending log entries and crash markers never written to disk.

**Fix**: `AppLogger.flushSync(); AppLogger.markCrash('Fatal error');` before `exit(0);`.

---

### S-CQ-012 🟡 Background Permission Re-Requests Foreground Unnecessarily
- **File**: `lib/shared/services/location_permission_service.dart:48-73`
- **Fix status**: ✅ Verified correct — **Applied:** commit `b73a4bc` (split flows — `ensureBackgroundPermission` makes a single upgrade request, never re-requests foreground; Android 11+ settings-redirect flow preserved).

**Fix**: Separate flows:
1. `ensureForegroundPermission()` — map context
2. `ensureBackgroundPermission()` — tracking context, ASSUMES foreground already granted
3. Android 11+: Cannot request `ACCESS_BACKGROUND_LOCATION` programmatically. Must redirect to System Settings.

---

### S-CQ-013 🟡 Unicode Seed Hashes May Differ Across Dart SDK
- **File**: `lib/features/map/utils/prisma_generator.dart:75-101`
- **Fix status**: ✅ Verified correct — **Applied:** commit `d93218c` (shared `fnv1a32` util replaces `seed.hashCode` in `PrismaGenerator`; `TimeObfuscation` reuses it; prisma positions shift — approved product decision, ids/cooldowns unaffected).

**Vulnerability**: `String.hashCode` is documented as unstable across runs/platforms. Bitwise operations produce different results on native (64-bit) vs web (32-bit truncation). Prisma positions could differ on different builds.

**Fix**: Use FNV-1a 32-bit hash with explicit `& 0xFFFFFFFF` masking on EVERY operation. Replace `seed.hashCode` with FNV-1a of the seed string directly:
```dart
static int _fnv1a32(String s) {
  int h = 0x811C9DC5;
  for (int i = 0; i < s.length; i++) {
    h = ((h ^ (s.codeUnitAt(i) & 0xFF)) * 0x01000193) & 0xFFFFFFFF;
  }
  return h & 0x7FFFFFFF;
}
```

---

### S-CQ-014 🟡 `ride_summary` publish/savePrivate Don't Await Properly
- **File**: `lib/features/tracking/screens/ride_summary_screen.dart:188-224`
- **Fix status**: ✅ Verified correct — **Applied:** commit `32b2a1b` (try/catch parity with `_initAutoSave` in `_publish`/`_savePrivate`).

**Vulnerability**: `makeRidePublic` catches all exceptions internally and sets `AsyncError` — but does NOT rethrow. The `await` never surfaces the error. If a future refactoring changes error handling, callers are unprotected.

**Fix**: Wrap in try/catch for consistency with `_initAutoSave`. Check provider state AFTER await for errors.

---

### S-CQ-015 🔵 PlannedRouteEditor `routeId` Untrusted Input
- **Files**: `lib/core/router/app_router.dart:111-115`
- **Fix status**: ✅ Verified correct (mitigated by RLS + parameterized queries) — **Applied:** none (no action required)

**Fix**: Validate UUID format with regex before using in DB query. Or change to path parameter (typed) instead of query parameter (string).

---

### S-CQ-016 🔵 invite_screen Sequential Calls Without Error Handling
- **File**: `lib/features/social/screens/invite_screen.dart:64-69`
- **Fix status**: ✅ Verified correct — **Applied:** commit `33dbe6c` (per-user success/failure tracking with error+stack logging; summary SnackBar via root messenger; l10n in all 18 ARB files).

**Vulnerability**: Loop continues on failure without tracking which invites succeeded/failed. All failures are silent.

**Fix**: Track successes and failures separately, show summary SnackBar:
```dart
final successes = <String>[], failures = <MapEntry<String, Object>>[];
for (final uid in _selectedIds) {
  try { await _service.inviteMember(widget.groupId, uid); successes.add(uid); }
  catch (e) { failures.add(MapEntry(uid, e)); }
}
// Show "Invited N, M failed" SnackBar
```

---

### S-CQ-017 🔵 seed_provider Hardcoded Peru Offset (-5 Hours)
- **File**: `lib/features/map/providers/seed_provider.dart:12-15`
- **Fix status**: ✅ Verified correct — **Applied:** migration `20260809000003` + commit `6ef8c4c` (UTC game day: `seedDateString(DateTime.now().toUtc())`; cron moved to 00:01 UTC — approved product decision).

**Fix**: Use device local date (`DateTime.now()`) instead of UTC+offset. Also fix cron: seed stored with `CURRENT_DATE` (UTC) but client queries with Peru local date — misalignment during the overlap hour (23:00-23:59 Peru time).

---

### S-CQ-018 🔵 App Logger: dispose Order + Unnecessary Lock
- **File**: `lib/core/utils/app_logger.dart:56-88`
- **Fix status**: ℹ️ Both issues are harmless in practice — **Applied:** none (no action required)

**Dispose ordering**: flush → close → null. Correct. Add `if (!_initialized) return;` guard in `_enqueueForFile` to prevent zombie entries after shutdown.

**Lock**: `_lock.synchronized()` around synchronous writes in single-threaded Dart is a no-op (no `await` inside). Harmless but misleading. Can be removed.

---

## Implementation Priority

> **Status (2026-08-02):** Both waves complete — no findings remain pending. The table below is **historical** — use `docs/to-fix/TODO.md` for the live tracker.

| Priority | # Fixes | Guide |
|----------|---------|-------|
| **P0 — Fix this week** | 8 | S-DB-001 through S-DB-008 (all CRITICAL DB fixes) + S-TRK-001, S-TRK-002, S-TRK-003 |
| **P1 — Fix this sprint** | 15 | All remaining 🔴 CRITICAL + 🟠 HIGH that block user-facing features |
| **P2 — Next sprint** | 23 | All 🟡 MEDIUM — defense-in-depth, performance, edge cases |
| **P3 — Backlog** | 18 | All 🔵 LOW — code quality, documentation, nice-to-haves |

---

## Appendix: OPT Findings (legacy optimization tracker)

> **Context**: The pre-audit `OPT-NNN` marker series (see `docs/INSTRUCTIONS.md` §3) tracked cross-cutting optimizations. Each finding had a `test/opt-*.sh` integration test but **no finding write-up** in the audit docs. This appendix backfills the record for the 12 backend-tested OPT findings — status per current repo state (2026-08-10).

### OPT-001 RLS Security
- **Test**: `test/opt-001-rls-security.sh`
- **Verifies**: anon locked down (SELECT only on `businesses`, `pit_stops`, `daily_prisma_seeds`); `get_monthly_leaderboard` returns cross-user prisma/shard data; `privacy_zones_update_own` has WITH CHECK (no ownership transfer); `increment_prisma_shards` rejects negative amounts; RLS FORCEd on all tables.
- **Status**: ✅ DONE — migration `20260607000001_rls_security_lockdown.sql`; `increment_prisma_shards` redefined with `p_amount > 0` validation at `20260607000001:161`. Regression suite for later fixes (opt-001 39/39; S-DB-008 tests A2-A4).

### OPT-002 OAuth Splash Screen Bug
- **Test**: `test/opt-002-oauth-splash.sh`
- **Verifies**: OAuth-style users (no `email_confirmed_at`) CAN sign in and access protected endpoints — the app was incorrectly signing them out; fixed by using `isUserAuthenticated()`; unauthenticated users cannot access protected endpoints. Dart units in `test/core/utils/auth_check_test.dart`.
- **Status**: ✅ DONE — `lib/core/utils/auth_check.dart` `isUserAuthenticated()` (email-confirm check with OAuth-identity fallback; used by router redirects).

### OPT-003 Tracking Restart After Pause
- **Test**: `test/opt-003-tracking-restart.sh`
- **Verifies**: `tracking_in_progress` / `tracking_was_paused` SharedPreferences flags survive app restart: `hasActiveRide()` only true when in-progress and not paused (paused rides are NOT auto-restarted); recovery dialog distinguishes paused vs in-progress rides; `rides.status` respected; SharedPrefsKeys correctly defined.
- **Status**: ✅ DONE — covered by S-TRK-013 (commit `acd917b`): splash screen reads `TrackingSecureStore.wasPaused()` and sets `recovery_paused`/`recovery`; keys migrated to secure storage.

### OPT-004 Privacy Onboarding Data Loss
- **Test**: `test/opt-004-privacy-onboarding.sh`
- **Verifies**: the `privacy_default` mapping produces three distinct TEXT values when written to `profiles.is_public_by_default` during onboarding (previously `[false,false,true]` made "Privado siempre" and "Preguntarme cada vez" indistinguishable).
- **Status**: ✅ DONE — migration `20260607000000_privacy_default_text.sql` (BOOLEAN→TEXT).

### OPT-005 App Logger
- **Test**: `test/opt-005-applogger.sh`
- **Verifies**: Logger's dual-write strategy (enqueue + flush vs sync write); log file name constants exist (`hakuy_debug.log`, `hakuy_crash.log`); crash marker (`hakuy_crash.marker`) created on error; flush timer/queue management; no raw `e.toString()` in log output.
- **Status**: ✅ DONE — `lib/core/utils/app_logger.dart`; S-CQ-011 (commit `391ac82`) added `flushSync()` + `markCrash()` before `exit(0)`.

### OPT-006 Design Tokens
- **Test**: `test/opt-006-design-tokens.sh`
- **Verifies**: all 5 token classes exist — `AppSpacing`, `AppRadius`, `AppDurations`, `AppElevation`, `AppIconSizes`; all export non-null values; semantic aliases resolve to correct base values; all classes abstract with private constructors.
- **Status**: ✅ DONE — token classes live in `lib/core/design_tokens/` (e.g. `app_spacing.dart`, `app_radius.dart`) and are used throughout the UI (e.g. `AppSpacing.md`/`AppRadius.xxl` in `feed_screen.dart:278-280`).

### OPT-007 Localization
- **Test**: `test/opt-007-localization.sh`
- **Verifies**: Flutter l10n infrastructure — ARB files exist at `lib/l10n/` (`app_es.arb`); all expected localization keys present; generated `AppLocalizations` compiles (`dart analyze`); Spanish is default locale (`l10n.yaml` template-arb-file); generated Dart files exist for all locales.
- **Status**: ✅ DONE — 18 ARB files, extended by S-SOC-002/004/016 (mutual-request dialog, partial-load banner, invite summary keys).

### OPT-010 Centralized Error Handling
- **Test**: `test/opt-010-error-handling.sh`
- **Verifies**: `AppError` hierarchy covers all error types (7 subclasses); `toAppError()` extension maps Supabase/Dart exceptions correctly; no raw `e.toString()` in UI code; API endpoints return correct error codes.
- **Status**: ✅ DONE — `lib/core/errors/app_error.dart` (`[OPT-010]`); S-CQ-008 (commit `f1daf58`) made `error_mapper` an exhaustive `AuthException.code` switch over the gotrue catalog.

### OPT-012 Tracking Engine Performance
- **Test**: `test/opt-012-tracking-performance.sh`
- **Verifies**: `_pointBuffer` uses O(1) append (`List.add`), not spread/copy; state emit bounded by `_emitInterval` (5s) and `_emitThreshold` (50 points); no O(n²) patterns in `tracking_engine.dart`; batch insert uses groups of 20 for `trail_segments`.
- **Status**: ✅ DONE — `tracking_engine.dart:201,432,440,482,495,712` (`[OPT-012]` markers); `_emitInterval = 5s` / `_emitThreshold = 50` at `tracking_engine.dart:204-205`; `_emitState()` snapshots the buffer into `state.points`.

### OPT-013 Social N+1
- **Test**: `test/opt-013-social-nplus1.sh`
- **Verifies**: `user_search_view` computes `friendship_status`/`friendship_requester_id` from a LATERAL join using `auth.uid()`, eliminating the N+1 query pattern (TEST 4 also verifies anon rejection after S-DB-007).
- **Status**: ✅ DONE — migration `20260607000002_search_friendship_status.sql` (LATERAL join view); later hardened by S-DB-007 (anon revoke, `20260727000001`) and S-DB-014 (security_invoker, `20260731000001`).

### OPT-014 Database Indexes
- **Test**: `test/opt-014-db-indexes.sh`
- **Verifies**: all 14 OPT-014 indexes exist in `public` schema; `get_monthly_leaderboard` RPC enforces LIMIT (`p_limit` param + default); leaderboard aggregation query uses an index; spatial query (`trail_segments.point`) uses the GIST index.
- **Status**: ✅ DONE — migration `20260607000003_add_missing_indexes.sql` (GIST spatial + B-tree composite + BRIN; 14 `CREATE INDEX` statements).

### OPT-016 collect_prisma RPC
- **Test**: `test/opt-016-collect-prisma.sh`
- **Verifies**: atomic `collect_prisma` — first-time collection succeeds; re-collection on cooldown rejected; collection after cooldown expiry succeeds; negative shard values rejected; anon cannot call it.
- **Status**: ✅ DONE — migration `20260722000002_collect_prisma.sql`; the S-DB-002 fix (commit `e6d2844`): Dart makes a single `rpc('collect_prisma', ...)` call (`map_data_provider.dart:276`).
