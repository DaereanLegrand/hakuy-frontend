# Hakuy Security & Quality Audit — Implementation Plan

**Generated:** 2026-08-02
**Branch:** `fixes`
**Goal:** Close all remaining PENDING audit findings (17 tracked + 6 untracked low-priority) with one independent fix-agent per issue-group, file-level semaphore protocol, per-fix SOTA web research, independent verification agents, and staged commit/push gates approved by the user.

---

## 1. Remaining Work Inventory

| ID | Sev | Fix summary | Files touched |
|----|-----|-------------|---------------|
| S-SOC-006 | 🟠 | Blocklist anti-join on feed (`social_feed_safe` view) + `rides_select_public` RLS | `social_feed_provider.dart`, migration, tests |
| S-SOC-013 | 🟡 | Blocklist check in `rides_select_public` + `ride_route_preview.dart` | `ride_route_preview.dart`, same migration |
| S-SOC-008 | 🟠 | Block filter into `user_search_view` WHERE (before `.limit(50)`) | `social_service.dart`, migration |
| S-SOC-007 | 🟠 | DB-side rate limiter (`rate_limits` table + `check_rate_limit()`) for `searchUsers` | migration + `social_service.dart` |
| S-SOC-009 | 🟡 | EWKB: 100k→10k points + coordinate bounds validation | `geography_parser.dart` |
| S-CQ-001 | 🔴 | `_suppressAuthEvents` bool → monotonic tx counter | `auth_provider.dart` |
| S-CQ-003 | 🔴 | Auth listener → `ref.onDispose` cancel | `auth_provider.dart` (same file) |
| S-CQ-002 | 🔴 | `main.dart` 5s dead session wait → only wait when `currentUser == null` | `main.dart` |
| S-CQ-004 | 🔴 | `_initAutoSave` silent ride drop → `await ref.read(profileProvider.future)` | `ride_summary_screen.dart` |
| S-CQ-005 | 🟠 | OTP auto-verify → transition detection + loading guard | `verify_email_screen.dart` |
| S-CQ-006 | 🟠 | `_profileCache` → Riverpod `FutureProvider.family` + `autoDispose` | `friends_tab.dart` |
| S-CQ-007 | 🟠 | `parseGeography` → return `LatLng?` (no more `LatLng(0,0)`), log failures | `geography_parser.dart` + 4 ripple files (`prisma_item.dart`, `pit_stop.dart`, `public_trail_segment.dart`, `privacy_zone_provider.dart`) |
| S-CQ-008 | 🟠 | `error_mapper` exhaustive `AuthException.code` switch | `error_mapper.dart` (+ `app_error.dart` if needed) |
| S-CQ-009 | 🟡 | `incrementLocalShards` → queue & replay pending increments | `profile_provider.dart` |
| S-CQ-011 | 🟡 | `_showFatalError` → `AppLogger.flushSync()` + `markCrash()` before `exit(0)` | `main.dart` (same file as S-CQ-002) |
| S-CQ-013 | 🟡 | `prisma_generator` → FNV-1a 32-bit (extract shared `fnv1a.dart`; reuse in `TimeObfuscation`) | `prisma_generator.dart`, `time_obfuscation.dart`, new `fnv1a.dart` |
| S-CQ-017 | 🔵 | `seed_provider` → UTC-consistent game day (no Peru hardcode) + cron alignment migration | `seed_provider.dart`, migration |
| S-SOC-012 | 🟡 | Chained `.or()` → single AND-of-OR pair (perf) | `social_service.dart` |
| S-SOC-015 | 🔵 | `createTeam` → server timestamps via RPC `RETURNING` | `social_service.dart` |
| S-CQ-010 | 🟡 | `TrackingState` `==`/`hashCode` + change detection (perf) | `tracking_engine.dart` |
| S-CQ-012 | 🟡 | Foreground/background permission split flows | `location_permission_service.dart` |
| S-CQ-014 | 🟡 | `_publish`/`_savePrivate` try/catch parity with `_initAutoSave` | `ride_summary_screen.dart` (same file as S-CQ-004) |
| S-CQ-016 | 🔵 | `invite_screen` → per-user success/failure tracking + summary SnackBar (+ 2 l10n keys × 18 ARB) | `invite_screen.dart` |

## 2. Agent Partitioning (file-collision-free)

| Agent | Fixes | Why grouped | Migration (pre-assigned) |
|-------|-------|-------------|--------------------------|
| **A** | S-SOC-006 + S-SOC-013 | Same RLS policy `rides_select_public` + feed blocklist | `20260809000001_fix_social_feed_blocklist.sql` |
| **B** | S-SOC-007 + S-SOC-008 + S-SOC-012 + S-SOC-015 | All in `social_service.dart` + user-search view/rate-limit/group RPCs | `20260809000002_fix_search_rate_limit_block_filter.sql` |
| **C** | S-CQ-001 + S-CQ-003 | Same file `auth_provider.dart` | — |
| **D** | S-CQ-002 + S-CQ-011 | Same file `main.dart` | — |
| **E** | S-CQ-004 + S-CQ-014 | Same file `ride_summary_screen.dart` | — |
| **F** | S-CQ-005 | `verify_email_screen.dart` | — |
| **G** | S-CQ-006 | `friends_tab.dart` | — |
| **H** | S-CQ-007 + S-SOC-009 | Same file `geography_parser.dart`; ripple into 4 model/provider files (exclusive to H) | — |
| **I** | S-CQ-008 | `error_mapper.dart` | — |
| **J** | S-CQ-009 | `profile_provider.dart` | — |
| **K** | S-CQ-013 | `prisma_generator.dart` + shared `fnv1a.dart` (extraction) | — |
| **L** | S-CQ-017 | `seed_provider.dart` + cron migration | `20260809000003_fix_daily_seed_utc_day.sql` |
| **M** | S-CQ-010 | `tracking_engine.dart` (Wave 2) | — |
| **N** | S-CQ-012 | `location_permission_service.dart` (Wave 2) | — |
| **O** | S-CQ-016 | `invite_screen.dart` + ARB files (Wave 2) | — |

**Wave 1 (12 agents in parallel):** A, B, C, D, E, F, G, H, I, J, K, L.
**Wave 2 (3 agents in parallel):** M, N, O — after Wave 1 is presented and committed.

## 3. Fix-Agent Protocol (embedded in every agent prompt)

1. **Read the whole codebase first**: `docs/INSTRUCTIONS.md`, `docs/to-fix/TODO.md` + `README.md`, `docs/architecture/`, `docs/frontend/`, `docs/backend/`, `lib/` structure, `supabase/migrations/` listing, `test/README.md`.
2. **Semaphore lock** — before editing any file, create an **empty invisible dotfile with the same name** in the same directory (e.g. `lib/features/auth/providers/.auth_provider.dart` for `auth_provider.dart`):
   - Check for the lock first; if present, another agent is editing → poll every 10s (max 15 min); **never edit a locked file**.
   - Remove the lock immediately after finishing the file.
   - Only run `flutter analyze` / `flutter test` **after all locks are removed** (an empty `.dart` file breaks the analyzer).
   - Locks are gitignored; never commit them.
3. **SOTA research per fix (mandatory)**: webfetch official docs (supabase.com, flutter.dev, api.flutter.dev, riverpod.dev, dart.dev, postgresql.org, geolocator pub.dev, current supabase_flutter sources) for the current 2026 best practice and current library versions relevant to the specific fix. Cite sources in the final report.
4. **Implementation**: minimal diff, repo conventions — `[S-XXX-NNN]` annotations, `SupabaseSchema` constants (never raw strings in new code), `AppLogger` (never `debugPrint` in new code), design tokens, l10n (all 18 ARB files for new user-facing strings), freezed regeneration via `dart run build_runner build --delete-conflicting-outputs` when models change.
5. **Tests**: DB fixes → new `test/opt-0NN-*.sh` curl script (per `test/README.md`); Dart fixes → unit/widget tests mirroring existing patterns. Extract pure helpers where possible for unit-testability.
6. **Do NOT commit or push** — the orchestrator commits after user approval.
7. **Final report**: finding IDs, research summary + sources, files changed, migration created (if any), tests added + results, semaphore confirmation, risks.

## 4. Verification-Agent Protocol (one fresh agent per fix-group, after the fix agent)

1. Read the fix's diff + the original finding in `docs/to-fix/TODO.md`.
2. Confirm the vulnerability is actually gone (code-level proof); check no lock files remain; re-check SOTA if the fix deviates.
3. Verify:
   - `flutter analyze` (whole project)
   - `flutter test` (targeted suites, dart-defines from `supabase/.env.local`; `--no-pub`)
   - Backend: apply only the fix's own migration via `docker compose exec -T db psql -U postgres < migrations/<file>.sql`, run the new `opt-0NN.sh`, plus regression on affected existing suites (`opt-001`, `opt-013`, `opt-016`, `opt-023`, …)
   - Do NOT run `migrate.sh` or `make supabase-reset` (other agents work in parallel).
4. Verdict: **PASS / FAIL / ⚠️ ENV-LIMITED** with evidence.

## 5. Execution Flow (approval gates)

```
Step 0  ✅ done — DB reset to clean migrated state; plan written; gitignore updated
Step 1  Wave 1: spawn fix agents A–L (12 parallel)
Step 2  Spawn verifier agents per completed fix-group
Step 3  Consolidate → PRESENT to user (fix summary + verification verdicts)
Step 4  User approves → commit per group (style: "fix(S-SOC-006, S-SOC-013): ...")
        + update TODO.md/README.md statuses → push origin/fixes
Step 5  Wave 2 (M, N, O) with the same loop → present → commit → push
```

## 6. Approved Product Decisions

- **S-CQ-013 applied** — FNV-1a replaces `seed.hashCode`; prisma positions shift (ids/cooldowns stable, no data loss).
- **S-CQ-017 applied** — game day defined consistently in UTC on both cron (00:01 UTC) and client (UTC date); Peru −5h hardcode removed.
- **All 6 untracked low-priority items included** (S-SOC-012, S-SOC-015, S-CQ-010, S-CQ-012, S-CQ-014, S-CQ-016).

## 7. Operational Notes

- Flutter commands take a project-wide startup lock — parallel agents may see "Waiting for another flutter command…"; wait and retry with generous bash timeouts.
- Use `flutter test --no-pub`; avoid `flutter pub get` (lock contention).
- Backend opt scripts run against the local stack (currently up, healthy, fully migrated).
- Commit style follows repo history: `fix(S-XXX, S-YYY): description`.
