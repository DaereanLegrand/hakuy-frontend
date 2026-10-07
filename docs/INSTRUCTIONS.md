# Hakuy — Project Navigation Instructions

> **For:** New developers, LLMs, and anyone analyzing this codebase.  
> **Last Updated:** 2026-09-11

---

## 1. What is Hakuy?

Hakuy is a gamified fitness tracking app for cyclists and runners worldwide. Users record GPS rides, discover and collect **prismas** (collectible tokens on the map), compete on monthly leaderboards, and share activity in a social feed.

- **Platform:** Flutter (Dart) cross-platform mobile app
- **Backend:** Supabase (PostgreSQL 17 + PostGIS)
- **State Management:** Riverpod (`AsyncNotifier` pattern)
- **Architecture:** Feature-first with a shared core layer

---

## 2. Repository Layout

```
$(pwd) = /Users/daerean/Codes/apps/Hakuy

lib/                               # Flutter application source
├── main.dart                       # Entry point
├── core/                            # Cross-cutting concerns
│   ├── config/
│   │   └── app_config.dart          # App configuration (OTP cooldowns, rate limits)
│   ├── constants/
│   │   ├── app_constants.dart       # App-wide constants [CONST-*]
│   │   ├── supabase_schema.dart     # Supabase table/column/RPC name constants [OPT-016]
│   │   └── shared_prefs_keys.dart   # SharedPreferences key constants [OPT-016]
│   ├── design_tokens/               # Design token system (spacing, radius, durations)
│   │   ├── app_spacing.dart
│   │   ├── app_radius.dart
│   │   ├── app_durations.dart
│   │   ├── app_elevation.dart
│   │   └── app_icons.dart
│   ├── extensions/
│   │   ├── hakuy_theme_context.dart # BuildContext extension (hakuyColors, isDark)
│   │   └── error_mapper.dart          # Maps exceptions to AppError
│   ├── router/
│   │   └── app_router.dart          # GoRouter routes + auth guards
│   ├── theme/
│   │   ├── app_colors.dart          # Color palettes [COLOR-*] + HakuyColorScheme
│   │   ├── app_theme.dart           # ThemeData builders
│   │   ├── app_theme_extension.dart # HakuyThemeExtension (custom theme attrs)
│   │   ├── app_typography.dart      # Text styles
│   │   └── theme_provider.dart      # Theme state + persistence [THEME-*]
│   ├── utils/
│   │   ├── app_logger.dart          # Centralized logging
│   │   └── auth_check.dart          # isUserAuthenticated() [OPT-002]
│   └── errors/
│       └── app_error.dart            # Centralized error hierarchy [OPT-010]
├── features/                        # Vertical feature slices
│   ├── auth/
│   │   ├── providers/
│   │   │   └── auth_provider.dart   # AuthState, AuthNotifier [AUTH-*]
│   │   └── screens/
│   │       ├── splash_screen.dart
│   │       ├── login_screen.dart
│   │       ├── verify_email_screen.dart
│   │       ├── onboarding_screen.dart
│   │       ├── forgot_password_screen.dart
│   │       └── reset_password_screen.dart
│   ├── leaderboard/
│   │   ├── providers/leaderboard_provider.dart [LEAD-*]
│   │   └── screens/leaderboard_screen.dart
│   ├── map/                         # 🔑 Main gameplay screen
│   │   ├── painters/
│   │   │   └── trail_painter.dart   # Thanos pixel-dissolve trail renderer
│   │   ├── providers/
│   │   │   ├── map_data_provider.dart # MapDataState, MapDataNotifier [MAPD-*]
│   │   │   └── seed_provider.dart     # Daily prisma seed provider
│   │   ├── screens/
│   │   │   └── map_screen.dart      # Map UI, prisma markers, collection flow [MAPS-*]
│   │   └── utils/
│   │       └── prisma_generator.dart  # Client-side deterministic prisma generation
│   ├── minigames/ (removed)
│   ├── profile/
│   │   ├── providers/
│   │   │   ├── profile_provider.dart [PROF-*]
│   │   │   └── planned_route_provider.dart # Planned route CRUD
│   │   ├── screens/
│   │   │   ├── profile_screen.dart
│   │   │   └── planned_route_editor_screen.dart # Map-based route editor
│   │   └── widgets/
│   │       ├── ride_detail_sheet.dart
│   │       ├── ride_list_tile.dart
│   │       └── planned_route_list_tile.dart # Planned route summary tile
│   ├── settings/
│   │   ├── providers/
│   │   │   └── privacy_zone_provider.dart # User privacy zone CRUD [PRIV-*]
│   │   └── screens/
│   │       ├── settings_screen.dart
│   │       ├── debug_log_screen.dart
│   │       ├── eula_screen.dart
│   │       ├── privacy_policy_screen.dart # In-app privacy policy
│   │       ├── legal_text_screen.dart    # Reusable legal doc viewer
│   │       └── privacy_zones_screen.dart
│   ├── social/
│   │   ├── providers/
│   │   │   ├── social_feed_provider.dart            # [FEED-*]
│   │   │   ├── friends_groups_provider.dart         # [SOC-PRV-*]
│   │   │   └── friend_profile_provider.dart         # autoDispose family profile cache
│   │   ├── screens/
│   │   │   ├── feed_screen.dart                     # TabBar: Feed | Amigos | Equipos
│   │   │   ├── friends_tab.dart
│   │   │   ├── groups_tab.dart
│   │   │   ├── group_detail_screen.dart
│   │   │   ├── create_group_screen.dart
│   │   │   ├── search_screen.dart
│   │   │   ├── invite_screen.dart
│   │   │   ├── requests_screen.dart
│   │   │   ├── blocked_users_screen.dart
│   │   │   └── public_profile_screen.dart
│   │   ├── services/
│   │   │   ├── social_service.dart            # Friendships, groups, user search
│   │   │   └── social_feed_validator.dart     # Pre-insert feed payload validation
│   │   └── widgets/
│   │       ├── ride_route_preview.dart
│   │       └── partial_data_banner.dart       # Non-blocking partial-load notice
│   ├── tracking/
│   │   ├── engine/tracking_engine.dart   # GPS + barometer, Kalman filter [TRACK-*]
│   │   ├── providers/
│   │   │   └── recovery_provider.dart # Crash recovery [TRACK-024]
│   │   └── screens/
│   │       ├── tracking_screen.dart
│   │       └── ride_summary_screen.dart
│   │   # Note: TrackPoint model in lib/shared/models/track_point.dart
├── generated/                        # Generated code (l10n)
│   └── l10n/                         # 19 files (ar, de, en, es, fr, hi, it, ja, ko, nl, pl, pt, ru, sv, th, tr, vi, zh + base)
├── l10n/                             # Localization source files
│   └── *.arb                         # 18 ARB files (es, en, fr, pt, ja, zh, de, it, ko, ru, ar, hi, nl, tr, vi, th, pl, sv)
└── shared/                           # Shared services, models, widgets
    ├── models/
    │   │   # Social models
    │   ├── friend.dart                # Friend model
    │   ├── friend_request.dart        # FriendRequest model
    │   ├── friendship.dart            # Friendship model + FriendshipStatus enum
    │   ├── group_invite.dart          # GroupInvite model
    │   ├── group_member.dart          # GroupMember model + GroupRole enum
    │   ├── user_search_result.dart    # UserSearchResult model
    │   ├── vgroup.dart                # VGroup model
    │   │   # Tracking models
    │   ├── ride_item.dart             # RideItem model
    │   ├── ride_stats.dart            # RideStats model
    │   ├── ride_summary.dart          # RideSummary model [TRACK-003]
    │   ├── speed_entry.dart           # SpeedEntry model [TRACK-002]
    │   ├── track_point.dart           # TrackPoint model [TRACK-001]
    │   │   # Prisma / Map models
    │   ├── pit_stop.dart              # PitStop model [MAPD-002]
    │   ├── prisma_cooldown.dart       # PrismaCooldown model [MAPD-004]
    │   ├── prisma_item.dart           # PrismaItem model [MAPD-003]
    │   ├── public_trail_segment.dart  # PublicTrailSegment [MAPD-005]
    │   │   # Other models
    │   ├── feed_item.dart             # FeedItem model [FEED-001]
    │   ├── leaderboard_entry.dart     # LeaderboardEntry model
    │   ├── planned_route.dart         # PlannedRoute model + RoutePoint
    │   ├── privacy_zone.dart          # PrivacyZone model
    │   └── profile.dart               # Profile model
    ├── services/
    │   ├── supabase_config.dart [SUPA-*]
    │   ├── location_permission_service.dart # Foreground/background permission logic [S-CQ-012]
    │   ├── ios_location_service.dart       # Native CLLocationManager bridge (iOS) [TRACK-030]
    │   ├── tracking_secure_store.dart      # flutter_secure_storage session state + point WAL [TRACK-030]
    │   ├── retry_vector_tile_provider.dart  # Tile provider with 3 retries + 5min cooldown
    │   └── reverse_geocode_service.dart    # Protomaps-based reverse geocoding
    ├── utils/
    │   ├── projection.dart                 # Web Mercator latLng ↔ meters conversion
    │   ├── geography_parser.dart           # PostGIS GeoJSON/EWKB → LatLng? [MAPD-001/001B]
    │   ├── elevation_accumulator.dart      # 5-sample MA + 2m hysteresis + climb-rate cap
    │   ├── fnv1a.dart                      # FNV-1a 32-bit canonical hash [S-CQ-013]
    │   ├── image_processor.dart            # Isolate-first image decode/resize
    │   ├── input_sanitizer.dart            # NFKC + control-char strip + length clamp
    │   ├── line_simplifier.dart            # Douglas-Peucker 3m trail simplification
    │   ├── time_obfuscation.dart           # Display-time ride timestamp obfuscation [PRIV-010]
    │   └── upload_validator.dart           # Magic-byte validation for uploads
    └── widgets/
        ├── main_shell.dart                # ShellRoute wrapper with bottom nav
        ├── premium_card.dart              # Glassmorphism container
        ├── action_button.dart             # HakuyActionButton
        ├── hakuy_alert_dialog.dart        # Reusable themed dialog [OPT-011]
        ├── hakuy_bottom_sheet.dart        # Reusable themed bottom sheet [OPT-011]
        ├── hakuy_error_banner.dart        # Reusable error banner [OPT-011]
        ├── hakuy_error_view.dart          # Full-screen error view [OPT-011]
        └── hakuy_loading_overlay.dart     # Loading overlay [OPT-011]

supabase/                            # Backend (Docker Compose)
├── .env                              # Secrets, URLs, SMTP, ports
├── docker-compose.yml                # Base Supabase services
├── docker-compose.pg17.yml           # Postgres 17 override
├── docker-compose.s3.yml             # MinIO S3 storage override
├── docker-compose.{caddy,envoy,nginx,rustfs,logs}.yml  # Optional overrides
├── run.sh / setup.sh / reset.sh      # Stack manager / bootstrap / reset scripts
├── migrate.sh                        # Runs migrations + seed via psql
├── seed.sql                          # Dev seed data
├── README.md / CONFIG.md / CHANGELOG.md / versions.md  # Upstream Supabase self-host docs
├── dev/                              # Dev-only overrides (docker-compose.dev.yml, data.sql)
├── tests/                            # Backend test scripts
├── volumes/                          # Docker named volumes
└── migrations/                       # Ordered SQL migrations — 57 files (2026-04-28 → 2026-09-11)
    ├── 20260428000000_initial_schema.sql
    ├── 20260429000000_avatars_storage_bucket.sql
    ├── 20260503000000_prisma_collections_respawn.sql
    ├── 20260503000002_ride_metadata_and_photos.sql
    ├── 20260504000000_rides_update_delete_policies.sql
    ├── 20260504000001_social_feed_delete_policy.sql
    ├── 20260504000002_atomic_shard_increment.sql
    ├── 20260504000003_businesses_rls.sql
    ├── 20260504000004_prisma_update_and_ride_photos_select.sql
    ├── 20260504000005_critical_indexes.sql
    ├── 20260507000000_user_privacy_zones.sql
    ├── 20260518000000_gist_index_prismas_location.sql
    ├── 20260518000001_daily_prismas.sql
    ├── 20260518000002_get_prismas_in_radius.sql
    ├── 20260520000000_leaderboard_rpc.sql
    ├── 20260527000000_planned_routes.sql
    ├── 20260602000000_daily_prisma_seed.sql
    ├── 20260603000000_friends_groups.sql
    ├── 20260607000000_privacy_default_text.sql  # [OPT-004] Onboarding privacyMap fix, BOOLEAN→TEXT migration
    ├── 20260607000001_rls_security_lockdown.sql # [OPT-001] RLS lockdown
    ├── 20260607000002_search_friendship_status.sql # [OPT-013] N+1 fix
    ├── 20260607000003_add_missing_indexes.sql   # [OPT-014] 14 indexes
    ├── 20260608000000_drop_old_leaderboard_overload.sql
    ├── 20260721000001_privacy_zone_radius_check.sql          # [S-APP-005] radius ≤ 5000m CHECK
    ├── 20260721000002_enforce_privacy_default.sql            # [S-APP-009] privacy-default trigger
    ├── 20260722000001_fix_update_daily_prisma_seed.sql       # [S-DB-001] SECURITY DEFINER hardening
    ├── 20260722000002_collect_prisma.sql                     # [S-DB-002] atomic collect RPC
    ├── 20260723000001_fix_group_members_self_promotion.sql   # [S-DB-003]
    ├── 20260724000001_fix_friendships_force_accept.sql       # [S-DB-004, S-DB-013]
    ├── 20260725000001_fix_promote_next_admin.sql             # [S-DB-005, S-DB-011, S-SOC-014]
    ├── 20260726000001_fix_set_member_role_hierarchy.sql      # [S-DB-006]
    ├── 20260727000001_revoke_anon_user_search_view.sql       # [S-DB-007]
    ├── 20260728000001_fix_businesses_pii.sql                 # [S-DB-008] businesses_public view
    ├── 20260729000001_fix_groups_update_policy.sql           # [S-DB-009]
    ├── 20260730000001_fix_storage_policies_auth_role.sql     # [S-DB-010, S-DB-012]
    ├── 20260731000001_fix_views_security_invoker.sql         # [S-DB-014]
    ├── 20260801000001_fix_revoke_handle_admin_deletion.sql   # [S-DB-015]
    ├── 20260802000001_fix_rides_data_integrity_constraints.sql # [S-DB-017]
    ├── 20260803000001_fix_gps_validation_limits.sql          # [S-APP-003]
    ├── 20260804000001_fix_text_field_length_constraints.sql  # [S-APP-006]
    ├── 20260805000001_fix_sec_definer_public_functions.sql   # [S-DB-011]
    ├── 20260806000001_fix_block_user_atomic.sql              # [S-SOC-001]
    ├── 20260807000001_fix_send_friend_request_atomic.sql     # [S-SOC-002]
    ├── 20260808000001_fix_social_feed_payload_validation.sql # [S-SOC-003]
    ├── 20260809000001_fix_social_feed_blocklist.sql          # [S-SOC-006, S-SOC-013]
    ├── 20260809000002_fix_search_rate_limit_block_filter.sql # [S-SOC-007, S-SOC-008, S-SOC-012, S-SOC-015]
    ├── 20260809000003_fix_daily_seed_utc_day.sql              # [S-CQ-017] cron 00:01 UTC
    ├── 20260908000001_alleycat_schema.sql                     # [ALLC-001] AlleyCat event schema
    ├── 20260908000002_alleycat_rpc.sql                        # [ALLC-002] server-authoritative RPCs
    ├── 20260910000001_alleycat_integrity.sql                  # [ALLC-SEC-001] device-integrity recording
    ├── 20260910000002_alleycat_clock_sync.sql                 # [ALLC-SEC-005] clock sync + tamper detection
    ├── 20260910000003_alleycat_checkpoint_images.sql          # [ALLC-006] checkpoint imagery + bucket
    ├── 20260910000004_alleycat_rbac.sql                       # [ALLC-ROLE-001] user_roles + has_app_role
    ├── 20260910000005_alleycat_admin.sql                      # [ALLC-ROLE-002] event staff + admin RPCs
    ├── 20260910000006_alleycat_qr.sql                         # [ALLC-QR-001] arrival + rotating QR check-in
    ├── 20260911000001_alleycat_app_config.sql                 # [ALLC-CFG-001] app_config + timing helpers + confirmed_at
    └── 20260911000002_alleycat_timing_stats.sql               # [ALLC-CFG-002] config window/activation, guards, event stats, no abandoned

> **Note:** the 2026-07/08 migrations close the security & quality audit findings — see `docs/to-fix/README.md` for the full mapping. The 2026-09 `20260908*`/`20260910*`/`20260911*` migrations add the AlleyCat RBAC + rotating-QR check-in feature, its config-driven timing + event-stats RPC, and the removal of the `abandoned` run status (see `docs/backend/reference.md` → *AlleyCat Roles & QR Check-in*).

test/                                # Unit tests
├── README.md
├── constants/
├── features/
├── core/
│   └── design_tokens/ (spacing, radius, durations, icons, elevation)
│   └── errors/ (app_error, error_mapper)
│   └── extensions/ (hakuy_theme_context)
│   └── theme/ (theme_provider)
│   └── utils/ (auth_check)
├── map/
│   └── providers/ (prisma_generator)
├── shared/
│   └── widgets/ (bottom_sheet, error_view, loading_overlay)
├── social/
│   └── services/ (social_service)
├── tracking/
│   └── engine/ (tracking_engine)
├── run_all_backend.sh
└── (optimization shell scripts — opt-* *.sh)

integration_test/                    # Integration tests
├── auth_flow_test.dart
├── friends_groups_test.dart
├── leaderboard_rls_test.dart
├── map_prisma_test.dart
├── planned_routes_test.dart
├── privacy_onboarding_test.dart
├── privacy_zones_test.dart
├── social_search_test.dart
├── test_helpers.dart
├── theme_tokens_test.dart
└── tracking_recovery_test.dart

docs/                                # Documentation
├── INSTRUCTIONS.md                   # This file — where to start
├── backend/ (README, schema, reference)
├── frontend/ (README, entry, core, features, shared, misc)
├── architecture/ (README, flows, reference)
└── to-fix/ (README, TODO, IMPLEMENTATION_PLAN)  # Security & quality audit tracker (complete)
```

> **AI tooling:** `.opencode/agents/*.md` — generic agent library (184 files, not Hakuy-specific); `.agents/skills/` — 2 project skills (`supabase`, `supabase-postgres-best-practices`); `skills-lock.json` (root) — pinned skill sources + hashes.
>
> **TODO.md** (root) — AlleyCat status & remaining work: the 1a–1f / 2a–2f worklist is **done** (each item carries an evidence pointer); only two future items remain (realtime stats/scan refresh and defining the full `app_config` tuning-key set).

---

## 3. Annotation Scheme

Every structural element in the source code is tagged with a unique annotation:

```
// [FILECODE-NNN]
```

| Prefix | File |
|--------|------|
| `CONST` | `lib/core/constants/app_constants.dart` (note: `[CONST-007]` is in `lib/core/design_tokens/app_durations.dart`) |
| `CONST` (letter-suffix) | `lib/core/constants/app_constants.dart` (`[CONST-006B]` = prismaViewRadius/prismaRefreshThreshold/prismaCellSize, `[CONST-006C]` = prismaCollectRadiusMeters) |
| `COLOR` | `lib/core/theme/app_colors.dart` |
| `THEME` | `lib/core/theme/theme_provider.dart` |
| `SUPA` | `lib/shared/services/supabase_config.dart` |
| `AUTH` | `lib/features/auth/providers/auth_provider.dart` (includes `[AUTH-010]` and `[AUTH-011]` for password reset methods; `[AUTH-005]`/`[AUTH-006]` are retired — numbers jump `004c` → `007`) |
| `AUTH` (letter-suffix) | `lib/features/auth/providers/auth_provider.dart` (e.g. `[AUTH-004b]`, `[AUTH-004c]`) |
| `MAPD` | `lib/features/map/providers/map_data_provider.dart` (note: `[MAPD-001]`/`[MAPD-001B]` live in `lib/shared/utils/geography_parser.dart`, `[MAPD-002]`–`[MAPD-005]` live in `lib/shared/models/{pit_stop,prisma_item,prisma_cooldown,public_trail_segment}.dart`) |
| `MAPD` (letter-suffix) | `lib/features/map/providers/map_data_provider.dart` (e.g. `[MAPD-013B]`, `[MAPD-013C]`) |
| `MAPS` | `lib/features/map/screens/map_screen.dart` (includes `[MAPS-003B]` for `_initializeLocation`, `[MAPS-003C]` for `_generatePrismasIfReady`; note: `[MAPS-022]` in `recovery_provider.dart` is a cross-reference to `MapScreen._checkRecovery`) |
| `PROF` | `lib/shared/models/ride_stats.dart` for `[PROF-001]`, `lib/features/profile/providers/profile_provider.dart` for `[PROF-002]`–`[PROF-011]` (note: `[PROF-004]` is the private `_fetchProfile` method, `[PROF-005]` is `applyShardTotal`) |
| `TRACK` | `lib/features/tracking/engine/tracking_engine.dart` (includes `[TRACK-028]` on `_processNativePositions`), `lib/shared/models/track_point.dart` for `[TRACK-001]`, `lib/shared/models/speed_entry.dart` for `[TRACK-002]`, `lib/shared/models/ride_summary.dart` for `[TRACK-003]`, `lib/features/tracking/screens/tracking_screen.dart`, `lib/features/tracking/screens/ride_summary_screen.dart`, `lib/features/tracking/providers/recovery_provider.dart` (note: `[TRACK-024]` is in `recovery_provider.dart`), `[TRACK-030]` is spread across `splash_screen.dart`, `ios_location_service.dart`, `lib/shared/services/tracking_secure_store.dart`, `tracking_engine.dart` (6 occurrences at ~254, 426, 483, 501, 699, 946), and the native side `ios/Runner/AppDelegate.swift`; note `[TRACK-029]` is intentionally unassigned (note at `tracking_engine.dart:253`) and `[TRACK-016]` (`_uploadRidePhotos`) is at `tracking_engine.dart:958` |
| `FEED` | `lib/shared/models/feed_item.dart` for `[FEED-001]`, `lib/features/social/providers/social_feed_provider.dart`, `lib/features/social/screens/feed_screen.dart` |
| `LEAD` | `lib/features/leaderboard/providers/leaderboard_provider.dart` |
| `PRIV` | `lib/features/settings/providers/privacy_zone_provider.dart`, `lib/features/settings/screens/privacy_zones_screen.dart`, `[PRIV-010]` in `lib/shared/utils/time_obfuscation.dart` |
| `SOC` | `lib/shared/models/friend.dart`, `lib/shared/models/friendship.dart`, `lib/shared/models/friend_request.dart`, `lib/shared/models/group_invite.dart`, `lib/shared/models/group_member.dart`, `lib/shared/models/user_search_result.dart`, `lib/shared/models/vgroup.dart` (all share `[SOC-001]` — no `SOC-002+` exist, each file is independently annotated) |
| `SOC-PRV` | `lib/features/social/providers/friends_groups_provider.dart` |
| `OPT` | Cross-cutting optimization/inconsistency markers. See individual `[OPT-NNN]` references throughout migrations and code (e.g. `[OPT-001]` RLS lockdown, `[OPT-002]` in `auth_check.dart`, `[OPT-004]` privacy default BOOLEAN→TEXT, `[OPT-011]` in `lib/shared/widgets/*`, `[OPT-012]` in `tracking_engine.dart`, `[OPT-013]` in `social_service.dart` + `user_search_result.dart`, `[OPT-014]` indexes, `[OPT-016]` in `supabase_schema.dart` + `shared_prefs_keys.dart`). |
| `SEC` (RETIRED) | **Legacy** security-fix prefix — no longer used. Migrated 2026-08-10: `[SEC-001]`→`[S-APP-005]`, `[SEC-002]`→`[S-APP-009]`, `[SEC-003]`→`[S-APP-006]`. The `S-*` audit-fix prefix is documented in `docs/to-fix/IMPLEMENTATION_PLAN.md` §3. |

**Example:** `// [MAPD-016]` → `lib/features/map/providers/map_data_provider.dart`, element #16 (`collectPrisma` function).

Use `grep "\[MAPD-016\]"` to find the exact location in code.

---

## 4. How to Trace a Flow (Example: Prisma Collection)

To understand how prisma collection works, follow these code references in order:

1. **Constants** — shard values and cooldown durations
   → `[CONST-006]`, `[CONST-007]`

2. **Database tables** — `prismas` and `user_prisma_collections`
    → `supabase/migrations/20260428000000_initial_schema.sql` (line 180)
   → `supabase/migrations/20260503000000_prisma_collections_respawn.sql` (line 20)

3. **Data models** — `PrismaItem`, `PrismaCooldown`, `MapDataState`
   → `[MAPD-003]`, `[MAPD-004]`, `[MAPD-006]`

4. **Cooldown loading** — `_fetchPrismaCooldowns`
   → `[MAPD-014]`

5. **Proximity check** — `_checkProximity`
   → `[MAPS-007]`

6. **Collection trigger** — `_triggerPrismaCollect`
   → `[MAPS-008]`

7. **Collection logic** — `collectPrisma` (optimistic UI + single atomic `collect_prisma` RPC)
   → `[MAPD-016]`

8. **Shard counter update** — `applyShardTotal` (authoritative RPC `new_total`, monotonic max)
   → `[PROF-005]`

9. **Marker rendering** — `_PrismaMarker` (pulse, coin-flip, ghosted states)
   → `[MAPS-020]`

10. **Shard counter animation** — `_ShardCounter`
    → `[MAPS-014]`

**Data flow docs:** See `docs/architecture/flows.md` for the full diagrams.

---

## 5. Key Architectural Patterns

### State Management
All state uses `AsyncNotifier` + `AsyncNotifierProvider` from Riverpod:
- State classes are immutable with `copyWith()`.
- Notifiers contain business logic and call Supabase for I/O.
- Screens are `ConsumerWidget` or `ConsumerStatefulWidget`.

### RLS (Row Level Security)
All database access is governed by RLS policies. See `docs/backend/schema.md` for the full RLS matrix. Key policies:
- Each user can only SELECT/INSERT their own `user_prisma_collections`.
- `social_feed` has SELECT (public) and INSERT (own) policies.
- Trails are filtered through the `public_trails` view with fog-of-war privacy zones.

### Supabase Client
Access the singleton via `SupabaseConfig.client` anywhere. See `[SUPA-005]`.

### Theme System
Three modes: Light (cream/gold), Dark (black/red), Beast (red override when high intensity). Toggled via `[THEME-003]`.

---

## 6. 🔴 Supabase Schema Constants — Always Use Them

Every raw table name (`'profiles'`), column name (`'prisma_shards'`), and
SharedPreferences key (`'cached_lat'`) must use the centralized constants:

```dart
// ✅ CORRECT — typed, autocompletable, grepable
.from(SupabaseSchema.profiles)
.select(SupabaseSchema.colDisplayName)
SharedPreferences.setDouble(SharedPrefsKeys.cachedLat, ...)

// ❌ WRONG — runtime crash on typo, no autocomplete
.from('profiles')
.select('display_name')
SharedPreferences.setDouble('cached_lat', ...)
```

Defined in two files under `lib/core/constants/`:

| File | Class | Contains |
|------|-------|----------|
| `supabase_schema.dart` | `SupabaseSchema` | All table names, views, RPCs, column names, storage buckets |
| `shared_prefs_keys.dart` | `SharedPrefsKeys` | All SharedPreferences keys |

`SupabaseSchema` (156 constants in `lib/core/constants/supabase_schema.dart`) enumerates every table, view, RPC, column, and storage-bucket name — that file is the source of truth; see it for the full list.

`SharedPrefsKeys` (11 keys in `lib/core/constants/shared_prefs_keys.dart`): `themePreference`, `cachedLat`, `cachedLng`, `trackingInProgress`, `trackingStartedAt`, `trackingWasPaused`, `otpAttemptsPrefix`, `otpBlockedPrefix`, `locationFgPrompted`, `locationBgPrompted`, `onboardingComplete`. Note: `onboardingComplete` is **dead** — never read or written; onboarding state lives in the `profiles.onboarding_complete` DB column.

If you need to add a new table, column, or preference key, define its
constant first, then use it everywhere. This is enforced by convention —
no PR should contain raw schema strings.

> **Known exceptions (as of 2026-08-09 audit):** a few raw strings remain —
> `.rpc('get_monthly_leaderboard')` (`leaderboard_provider.dart:59`, constant exists but unused),
> `.rpc('send_friend_request')` / `.rpc('block_user')` (`social_service.dart:166,184`, constants not yet defined),
> `.eq('group_members.<column>')` raw table prefix (`social_service.dart:387,412,413`),
> and `.select('*')` wildcards (`social_feed_provider.dart:71,143`). Fix these when next touching those files.

---

## 7. Development Commands

```bash
make supabase-start     # Start local Supabase (also runs SELECT public.update_daily_prisma_seed();)
make supabase-stop      # Stop local stack (keeps data)
make supabase-status    # Show running Supabase containers (docker compose ps)
make supabase-reset     # Reset DB + re-run migrations + seeds
make dev                # Run Flutter with local Supabase
make dev TARGET=waydroid # Resolve Waydroid IP and run on Waydroid
make dev TARGET=android # Run on first emulator device
make dev TARGET=<id>    # Run on specific device
make dev TARGET=ios     # Run on connected iOS physical device (auto-runs make prepare-ios)
make dev TARGET=simulator # Run on booted iOS simulator
make prepare-ios        # Prepare Xcode device support for a connected iPhone (used by dev TARGET=ios)
make build              # Build unsigned APK against the standard (prod) backend
make build TESTING=true # Build unsigned APK against the local testing stack
make build URL=https://host  # Build unsigned APK against an ad-hoc URL
make build PROD=true   # Build signed release AAB (keystore + pass)
make build TARGET=ios-adhoc    # Build ad-hoc IPA via fastlane (no upload)
make build TARGET=ios-adhoc-tf # Build ad-hoc IPA + upload to TestFlight
make build TARGET=ios-release  # Build app-store IPA locally (no upload)
make build TARGET=ios-release-asc # Build app-store IPA + upload to App Store
make install            # adb install -r release APK
make install TARGET=ios-adhoc / ios-release # Install IPA via ideviceinstaller
make clear-storage      # Clear app data via ADB
make clean              # Remove build outputs
make test-unit          # Run unit tests
make test-backend       # Run backend optimization tests
make test-integration   # Run integration tests
make test-all           # Run all test suites
flutter analyze         # Static analysis
```

> **Prereqs:** `build` and `dev` default to the **standard (production) backend** as an **unsigned** APK — credentials come from `.env` (the single local env file, required unless overridden), no keystore/`pass`. Set `TESTING=true` for the local testing stack (`.env`, `SUPABASE_PUBLISHABLE_KEY`), or `URL=<url>` for an ad-hoc command-line target. `PROD=true` builds the signed release AAB and additionally requires `android/key.properties` and the keystore password from `pass show hakuy/android/keystore-password`. Makefile vars: `NO_PUB` (default `true`, skips `flutter pub get`), `PROD` (default `false`, signed AAB), `TESTING` (default `false`, local testing stack), `URL`/`KEY` (ad-hoc URL/key override), `TESTING_HOST` (default `127.0.0.1`, set to the Mac's LAN IP for a physical device), `TARGET` (device/build variant), `SKIP_STRIP` (default `false`, keep unstripped native libs if strip fails).

DB access:
```bash
# Through Supavisor (session mode, port 5432 — password from supabase/.env POSTGRES_PASSWORD)
psql "postgresql://postgres.hakuy:<password>@127.0.0.1:53882/postgres"

# Direct (inside container)
cd supabase && docker compose exec db psql -U postgres
```

---

## 8. Documentation Cross-Reference

| Topic | Doc | Source Code |
|-------|-----|-------------|
| Prisma collection flow | `docs/architecture/flows.md` (Prisma) | `[MAPD-016]`, `[MAPS-007]`, `[MAPS-008]` |
| Cooldown lifecycle | `docs/frontend/features.md` (Map) | `[MAPD-004]`, `[MAPD-008]`, `[MAPD-014]` |
| Radius-based prisma fetch | `docs/frontend/features.md` (Map) | `[MAPD-013B]`, `[MAPD-013C]` |
| Database schema | `docs/backend/schema.md` | `supabase/migrations/*.sql` |
| RLS policies | `docs/backend/schema.md` (RLS Summary) | Live DB: `SELECT * FROM pg_policies` |
| Tracking engine | `docs/frontend/features.md` (Tracking) | `[TRACK-006]` through `[TRACK-028]` |
| Shard economy | `docs/frontend/core.md` (Constants) | `[CONST-006]`, `[CONST-007]` |
| Authentication flow | `docs/architecture/flows.md` (Auth) | `[AUTH-001]` through `[AUTH-009]` |
| Email verification (OTP) | `docs/architecture/flows.md` (OTP Verification) | `[AUTH-004]`, `[AUTH-004b]`, `[AUTH-004c]` (all in `auth_provider.dart`) |
| Privacy zones | `docs/architecture/flows.md` (Privacy Zone) | `[PRIV-001]` through `[PRIV-009]` |
| Leaderboard category | `docs/frontend/features.md` (Leaderboard) | `[LEAD-004]`, `LeaderboardCategory` |
| Map tiles (vector) | `docs/frontend/features.md` (Map) | `VectorTileLayer`, `NetworkVectorTileProvider`, `ProtomapsThemes`, `map_screen.dart:656` |
| Prisma generation | `docs/frontend/features.md` (Map) | `PrismaGenerator`, `dailySeedProvider`, `[MAPD-013B]`, `[MAPD-014]` |
| Prisma collection & cooldowns | `docs/architecture/flows.md` (Prisma) | `[MAPD-016]`, `[MAPS-007]`, `[MAPS-008]`, `[PROF-005]` |
| Planned routes | `docs/architecture/flows.md` (Planned Routes) | `planned_route_provider.dart`, `planned_route_editor_screen.dart`, `planned_route_list_tile.dart` |
| Friends & Groups | `docs/architecture/flows.md` (Friends & Groups), `docs/frontend/features.md` (Social) | `friends_groups_provider.dart`, `social_service.dart`, `lib/shared/models/` (friend.dart, friendship.dart, friend_request.dart, group_invite.dart, group_member.dart, user_search_result.dart, vgroup.dart), `friends_tab.dart`, `groups_tab.dart`, `group_detail_screen.dart`, `search_screen.dart`, `invite_screen.dart`, `requests_screen.dart`, `blocked_users_screen.dart`, `public_profile_screen.dart`, `create_group_screen.dart` |
| Social feed tabs | `docs/frontend/features.md` (Social) | `feed_screen.dart` (TabBar: Feed/Amigos/Equipos) |
| iOS native location | `docs/frontend/shared.md` (iOS Native Location Service) | `ios_location_service.dart`, `AppDelegate.swift` (LocationService) |
| Location permissions | `docs/architecture/flows.md` (Location Permission) | `location_permission_service.dart`, `[MAPS-003]`, `[PRIV-009]` |
| Store compliance | `docs/frontend/misc.md` (Android/iOS compliance) | `PrivacyInfo.xcprivacy`, `network_security_config.xml`, `android/app/build.gradle.kts` |
| Legal pages (EULA + Privacy) | `docs/frontend/features.md` (Settings → Legal) | `legal_text_screen.dart`, `eula_screen.dart`, `privacy_policy_screen.dart` |
| GPS position cache | `docs/architecture/flows.md` (GPS Position Caching), `docs/frontend/misc.md` (GPS Position Caching) | `MapScreen._loadCachedPosition()`, `PlannedRouteEditorScreen._loadCachedPosition()` |
| Logging standards | `docs/INSTRUCTIONS.md` (§11 Logging Standards), `docs/frontend/core.md` (AppLogger) | `lib/core/utils/app_logger.dart` |
| AlleyCat roles & QR check-in | `docs/architecture/flows.md` (AlleyCat Roles & QR Check-in), `docs/backend/reference.md` (AlleyCat Roles & QR Check-in) | `roles_provider.dart`, `alleycat_admin_providers.dart`, `alleycat_config_providers.dart`, `alleycat_qr_sheet.dart`, `alleycat_qr_view.dart`, `alleycat_scan_screen.dart`, `alleycat_qr_service.dart`, `lib/shared/models/alleycat_event_stats.dart`, `admin_event_detail_screen.dart` |

---

## 9. Inconsistency Protocol

If you find any discrepancy between:
- What the docs say
- What the code does
- What the database contains

**Always ask.** Do not assume. Report the inconsistency so it can be resolved.

Example: If a code annotation reference (`[MAPD-016]`) points to a function that no longer exists, or if docs describe a different flow than what the code implements, flag it immediately.

---

## 10. 🔴 Build Warning — Kotlin Gradle Plugin (KGP) Migration

**Last assessed:** 2026-08-09 — Flutter 3.44.1, AGP 8.11.1, Kotlin 2.2.20, `android.builtInKotlin=false`

AGP 9.0 ships built-in Kotlin, making the explicit `kotlin-android` plugin incompatible. Flutter temporarily disables built-in Kotlin via `android.builtInKotlin=false` (added automatically by the Flutter migrator) to keep builds working while the plugin ecosystem catches up.

### Warning
```
WARNING: Your app uses plugins that apply Kotlin Gradle Plugin (KGP): [...]
Future versions of Flutter will fail to build if your app uses plugins that apply KGP.
```
This is **not an error** — the build succeeds. It warns that these plugins will break once `builtInKotlin=false` is removed (**AGP 10.0, expected mid-to-late 2026**).

### Plugin Migration Status (checked against `pubspec.lock`, 2026-08-09)

| Plugin | Current Ver. | KGP-free? | Notes |
|--------|-------------|-----------|-------|
| `audioplayers_android` | 5.3.0 | ❌ | [Issue #1984](https://github.com/bluefireteam/audioplayers/issues/1984) — PR merged, awaiting pub release |
| `device_info_plus` | 13.2.0 | ❌ | Now transitive (not in pubspec.yaml). [Issue #3745](https://github.com/fluttercommunity/plus_plugins/issues/3745) |
| `sensors_plus` | 7.1.0 | ❌ | Same repo as `device_info_plus` |
| `file_picker` | 12.0.0-beta.7 | ✅ (conditional) | KGP-free at v11+. **API migration already done** — code uses `FilePicker.pickFiles(...)`, not `FilePicker.platform.pickFiles` |
| `shared_preferences_android` | 2.4.27 | ✅ | KGP-free since 2.4.24 — **already past the threshold** |
| `url_launcher_android` | 6.3.32 | ✅ | KGP-free since 6.3.31 — **already past the threshold** |

### When Will This Break?

| Event | Timeline | Impact |
|-------|----------|--------|
| AGP 10.0 removes `builtInKotlin=false` opt-out | **Mid-to-late 2026** | Hard break. `builtInKotlin=false` becomes unrecognized. |
| Flutter removes KGP compat shim | Unspecified ("future version") | Apps/plugins applying KGP will fail to build. |

**You have months.** Re-assess and re-run migration steps as plugins release KGP-free versions.

### What to Do When a Plugin Releases a KGP-Free Version

1. Upgrade the plugin in `pubspec.yaml`
2. Once **all** remaining KGP-applying plugins are KGP-free:
   - Set `android.builtInKotlin=true` in `android/gradle.properties`
   - Remove `id("kotlin-android")` from `android/app/build.gradle.kts`
   - Replace `kotlinOptions { jvmTarget = ... }` with `kotlin { compilerOptions { jvmTarget = ... } }` in `android/app/build.gradle.kts`
   - Remove `id("org.jetbrains.kotlin.android")` from `android/settings.gradle.kts`

---

## 11. 🔴 Logging Standards — Always Use AppLogger

### Log Format

Every log entry follows this exact format:

```
[2026-07-14T10:30:00Z] [LEVEL] [Tag] message | error: exception
stacktrace
```

| Component | Example | Description |
|-----------|---------|-------------|
| **Timestamp** | `2026-07-14T10:30:00Z` | ISO 8601 UTC, millisecond precision |
| **Level** | `[INFO]` | 5 levels (see below) |
| **Tag** | `[Auth]` | CamelCase component name, matches the class |
| **Message** | `signIn failed` | Human-readable description |
| **Error** | ` | error: ...` | Optional — attached when logging caught exceptions |
| **Stack** | (next line) | Optional — attached when logging caught exceptions |

### Log Levels

| Method | Production | Debug | When to use |
|--------|-----------|-------|-------------|
| `logger.debug(...)` | ❌ Compiled out | ✅ Console + file | Per-tick data, raw sensor values, detailed state dumps |
| `logger.info(...)` | ❌ Compiled out | ✅ Console + file | Lifecycle events (screen loaded/destroyed), user actions, fetch results |
| `logger.warn(...)` | ✅ File only | ✅ Console + file | Recoverable errors, unexpected but non-critical states |
| `logger.error(...)` | ✅ File only | ✅ Console + file | Caught exceptions, DB failures, stream errors |
| `logger.emergency(...)` | ✅ File only (immediate flush) | ✅ Console + file (immediate flush) | **Tracking checkpoints** only — `startTracking()` entry/exit, ride save milestones |

### Usage Rules

```dart
// ✅ CORRECT — include error and stack trace for caught exceptions
} catch (e, st) {
  _log.error('Failed to save ride', e, st);
}

// ✅ CORRECT — lifecycle info (compiled out in prod)
_log.info('MapScreen loaded');

// ✅ CORRECT — warning with error context
_log.warn('Barometer unavailable, altitude disabled', e);

// ❌ WRONG — do not use debugPrint directly
debugPrint('something happened');  // NOT grepable, NOT in log file

// ❌ WRONG — do not concatenate exceptions into message string
_log.error('Failed: $e');  // Loses stack trace, harder to parse

// ❌ WRONG — do not use empty catch blocks
} catch (_) {}  // Silent failures are invisible in production
```

### When to Log

| Event | Level | Example |
|-------|-------|---------|
| Screen lifecycle | `info` | `ProfileScreen loaded / destroyed` |
| User action (mutation) | `info` | `deleteRide: abc-123` |
| API call result | `info` | `refresh: 5 new items` |
| Caught exception | `error` | `saveRidePrivate error` |
| Caught non-critical error | `warn` | `Avatar conversion failed, uploading as-is` |
| Tracking checkpoint | `emergency` | `startTracking() entry` |
| Per-tick sensor data | `debug` | `Raw GPS: lat=-16.39 lng=-71.53` |
| Empty catch (must never happen) | `warn` | Any silent catch should log at `warn` |

### Implementation Details

- **File output:** `<Documents>/hakuy_debug.log` — only ERROR, WARN, EMERGENCY persist to disk in production
- **Console output:** All levels via `debugPrint` — only in debug/profile mode
- **Flush:** Periodic every 2 seconds; `emergency()` flushes immediately
- **Queue:** 200 entries max, oldest dropped first
- **Instances:** one cached `AppLogger` per tag, capped at 50 — the factory evicts the oldest instance when full (`_maxInstances = 50`, `app_logger.dart:30,35-37`)
- **Dispose:** `AppLogger.dispose()` cancels the flush timer, flushes, closes the log file, and clears pending entries (`app_logger.dart:56`)
- **Tags:** Use the class name as tag (e.g., `AppLogger('Tracking')`). By convention, tag matches the file/class being logged.

### Tag Naming Convention

Use a `final _log = AppLogger('TagName')` field at the top of every class that needs logging:

```dart
// Provider
class MapDataNotifier extends AsyncNotifier<MapDataState> {
  final _log = AppLogger('MapData');
  ...
}

// Screen
class _MapScreenState extends ConsumerState<MapScreen> {
  final _log = AppLogger('MapScreen');
  ...
}

// Service
class SocialService {
  static final _log = AppLogger('SocialService');
  ...
}
```

### Migration Checklist

When adding new code:
1. [ ] Import `app_logger.dart`
2. [ ] Add `final _log = AppLogger('YourClassName');`
3. [ ] Log at appropriate level (never `debugPrint`)
4. [ ] Include error + stack in catch blocks
5. [ ] Use `STDOUT` only through `debug()` (compiled out in prod)

*(End of Instructions)*
