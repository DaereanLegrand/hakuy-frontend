# Juega! — Project Navigation Instructions

> **For:** New developers, LLMs, and anyone analyzing this codebase.  
> **Last Updated:** 2026-05-04

---

## 1. What is Juega?

Juega! is a gamified fitness tracking app for cyclists and runners in Arequipa, Peru. Users record GPS rides, discover and collect **prismas** (collectible tokens on the map), compete on monthly leaderboards, and share activity in a social feed.

- **Platform:** Flutter (Dart) cross-platform mobile app
- **Backend:** Supabase (PostgreSQL 17 + PostGIS)
- **State Management:** Riverpod (`StateNotifier` pattern)
- **Architecture:** Feature-first with a shared core layer

---

## 2. Repository Layout

```
$(pwd) = /home/daerean/Codes/juega-app-2

lib/                               # Flutter application source
├── main.dart                       # Entry point
├── core/                            # Cross-cutting concerns
│   ├── constants/
│   │   └── app_constants.dart       # All app-wide constants [CONST-*]
│   ├── router/
│   │   └── app_router.dart          # GoRouter routes + auth guards
│   └── theme/
│       ├── app_colors.dart          # Color palettes [COLOR-*]
│       ├── app_theme.dart           # ThemeData builders
│       ├── app_typography.dart      # Text styles
│       └── theme_provider.dart      # Theme state + persistence [THEME-*]
├── features/                        # Vertical feature slices
│   ├── auth/
│   │   ├── providers/
│   │   │   └── auth_provider.dart   # AuthState, AuthNotifier [AUTH-*]
│   │   └── screens/
│   │       ├── splash_screen.dart
│   │       ├── login_screen.dart
│   │       └── onboarding_screen.dart
│   ├── map/                         # 🔑 Main gameplay screen
│   │   ├── providers/
│   │   │   └── map_data_provider.dart # PrismaItem, PrismaCooldown, MapDataNotifier [MAPD-*]
│   │   ├── screens/
│   │   │   └── map_screen.dart      # Map UI, prisma markers, collection flow [MAPS-*]
│   │   └── painters/
│   │       └── trail_painter.dart   # Thanos pixel-dissolve trail renderer
│   ├── profile/
│   │   ├── providers/
│   │   │   └── profile_provider.dart # ProfileState, ProfileNotifier [PROF-*]
│   │   └── screens/
│   │       └── profile_screen.dart
│   ├── tracking/
│   │   ├── engine/
│   │   │   └── tracking_engine.dart # GPS + barometer, Kalman filter [TRACK-*]
│   │   ├── models/
│   │   │   └── track_point.dart
│   │   └── screens/
│   │       └── tracking_screen.dart
│   ├── social/
│   │   ├── providers/
│   │   │   └── social_feed_provider.dart [FEED-*]
│   │   └── screens/
│   │       └── feed_screen.dart
│   ├── leaderboard/
│   │   ├── providers/
│   │   │   └── leaderboard_provider.dart [LEAD-*]
│   │   └── screens/
│   │       └── leaderboard_screen.dart
│   ├── settings/screens/settings_screen.dart
│   └── minigames/screens/minigame_lobby_screen.dart
└── shared/
    ├── services/
    │   └── supabase_config.dart      # Supabase client init [SUPA-*]
    └── widgets/
        ├── main_shell.dart
        ├── premium_card.dart
        └── action_button.dart

supabase/                            # Backend
├── config.toml                       # Supabase local config
├── schema.sql                        # Reference schema (for reading, not executed)
├── seed.sql                          # Dev seed data
└── migrations/                       # Ordered SQL migrations
    ├── 20260428000000_initial_schema.sql    # Baseline V1.0
    ├── 20260429000000_avatars_storage_bucket.sql
    └── 20260503000000_prisma_collections_respawn.sql # Cooldown + collections fix

docs/                                # Documentation
├── INSTRUCTIONS.md                   # This file — where to start
├── frontend.md                       # Full frontend architecture reference
├── backend.md                        # Full backend / database reference
├── architecture_flow.md              # Data flow diagrams + prisma collection flow
└── TODO.md                           # Priority-based development backlog
```

---

## 3. Annotation Scheme

Every structural element in the source code is tagged with a unique annotation:

```
// [FILECODE-NNN]
```

| Prefix | File |
|--------|------|
| `CONST` | `lib/core/constants/app_constants.dart` |
| `COLOR` | `lib/core/theme/app_colors.dart` |
| `THEME` | `lib/core/theme/theme_provider.dart` |
| `SUPA` | `lib/shared/services/supabase_config.dart` |
| `AUTH` | `lib/features/auth/providers/auth_provider.dart` |
| `MAPD` | `lib/features/map/providers/map_data_provider.dart` |
| `MAPS` | `lib/features/map/screens/map_screen.dart` |
| `PROF` | `lib/features/profile/providers/profile_provider.dart` |
| `TRACK` | `lib/features/tracking/engine/tracking_engine.dart` |
| `FEED` | `lib/features/social/providers/social_feed_provider.dart` |
| `LEAD` | `lib/features/leaderboard/providers/leaderboard_provider.dart` |

**Example:** `// [MAPD-016]` → `lib/features/map/providers/map_data_provider.dart`, element #16 (`collectPrisma` function).

Use `grep "\[MAPD-016\]"` to find the exact location in code.

---

## 4. How to Trace a Flow (Example: Prisma Collection)

To understand how prisma collection works, follow these code references in order:

1. **Constants** — shard values and cooldown durations
   → `[CONST-006]`, `[CONST-007]`

2. **Database tables** — `prismas` and `user_prisma_collections`
   → `supabase/migrations/20260428000000_initial_schema.sql` (line 177)
   → `supabase/migrations/20260503000000_prisma_collections_respawn.sql` (line 20)

3. **Data models** — `PrismaItem`, `PrismaCooldown`, `MapDataState`
   → `[MAPD-003]`, `[MAPD-004]`, `[MAPD-006]`

4. **Cooldown loading** — `_fetchPrismaCooldowns`
   → `[MAPD-014]`

5. **Proximity check** — `_checkProximity`
   → `[MAPS-007]`

6. **Collection trigger** — `_triggerPrismaCollect`
   → `[MAPS-008]`

7. **Collection logic** — `collectPrisma` (optimistic UI + DB)
   → `[MAPD-016]`

8. **Shard counter update** — `incrementLocalShards`
   → `[PROF-005]`

9. **Marker rendering** — `_PrismaMarker` (pulse, spin, ghosted states)
   → `[MAPS-020]`

10. **Shard counter animation** — `_ShardCounter`
    → `[MAPS-014]`

**Data flow docs:** See `docs/architecture_flow.md` Section 6 for the full diagram.

---

## 5. Key Architectural Patterns

### State Management
All state uses `StateNotifier` + `StateNotifierProvider` from Riverpod:
- State classes are immutable with `copyWith()`.
- Notifiers contain business logic and call Supabase for I/O.
- Screens are `ConsumerWidget` or `ConsumerStatefulWidget`.

### RLS (Row Level Security)
All database access is governed by RLS policies. See `docs/backend.md` Section 6 for the full RLS matrix. Key policies:
- Each user can only SELECT/INSERT their own `user_prisma_collections`.
- `social_feed` has SELECT (public) and INSERT (own) policies.
- `prismas` is SELECT map-visible for all, or own for the creator.

### Supabase Client
Access the singleton via `SupabaseConfig.client` anywhere. See `[SUPA-005]`.

### Theme System
Three modes: Light (cream/gold), Dark (black/red), Beast (red override when high intensity). Toggled via `[THEME-003]`.

---

## 6. Development Commands

```bash
make supabase-start     # Start local Supabase
make supabase-reset     # Reset DB + re-run migrations + seeds
make dev                # Run Flutter with local credentials
flutter analyze         # Static analysis
```

DB access: `ssh pc psql "postgresql://postgres:postgres@127.0.0.1:54322/postgres"`

### Version Bump Workflow

**Every time you build an IPA for iOS testing, bump the build number** in `pubspec.yaml`:

```bash
# Read current version
grep '^version:' pubspec.yaml
# Example: version: 1.0.0+2

# Increment the +N number manually:
#   version: 1.0.0+2  →  version: 1.0.0+3
```

This ensures:
1. Each installed build has a unique version, so you know which one is on the device
2. AltStore / iOS won't refuse to install over a same-version build
3. Debug logs can be correlated to a specific build

**Note about `.ipa` in Documents:** AltStore caches the `.ipa` file (~13MB) inside the app's sandboxed `Documents/` directory during installation. This is normal AltStore behavior and not a bug — the file is used for app refresh/sideload verification. It does NOT consume user-visible storage and is isolated to the app's own container.

| Command | Purpose |
|---------|---------|
| `make dev TARGET=ios` | Build IPA with LOCAL=true + dart-define (uses `.env.local`) |
| `make build-local TARGET=ios` | Same as above, without running |
| `make ipa-local` | Shorthand for `make build-local TARGET=ios` |
| `make clean` | Remove old APK/IPA from `build/` |
| `make ios-logs` | Stream iOS device logs (requires `libimobiledevice` installed) |

---

## 7. Documentation Cross-Reference

| Topic | Doc | Source Code |
|-------|-----|-------------|
| Prisma collection flow | `docs/architecture_flow.md` §6 | `[MAPD-016]`, `[MAPS-007]`, `[MAPS-008]` |
| Cooldown lifecycle | `docs/frontend.md` §6.4.1 | `[MAPD-004]`, `[MAPD-008]`, `[MAPD-014]` |
| Database schema | `docs/backend.md` §4 | `supabase/schema.sql`, migrations |
| RLS policies | `docs/backend.md` §6 | Live DB: `SELECT * FROM pg_policies` |
| Tracking engine | `docs/frontend.md` §6.3 | `[TRACK-006]` through `[TRACK-014]` |
| Shard economy | `docs/frontend.md` §5.3 | `[CONST-006]`, `[CONST-007]` |
| Authentication flow | `docs/architecture_flow.md` §3 | `[AUTH-001]` through `[AUTH-009]` |

---

## 8. Inconsistency Protocol

If you find any discrepancy between:
- What the docs say
- What the code does
- What the database contains

**Always ask.** Do not assume. Report the inconsistency so it can be resolved.

Example: If a code annotation reference (`[MAPD-016]`) points to a function that no longer exists, or if docs describe a different flow than what the code implements, flag it immediately.

---

*End of Instructions*
