# Hakuy — Core Layer

> **Last Updated:** 2026-08-09 (full codebase audit)

## Routing (`lib/core/router/app_router.dart`)

The routing system is built around two key elements:

- **`Routes` abstract class** — holds all route path constants (`splash`, `login`, `onboarding`, `map`, `tracking`, `rideSummary`, `feed`, `profile`, `leaderboard`, `settings`, `plannedRouteEditor`, `forgotPassword`, `resetPassword`)
- **`routerProvider`** — `Provider<GoRouter>` that watches `authProvider` for redirect guards

### Route Constants
| Constant | Path | Access |
|----------|------|--------|
| `splash` | `/` | Public |
| `login` | `/login` | Public |
| `onboarding` | `/onboarding` | Auth-only |
| `map` | `/map` | Auth-only (shell) |
| `feed` | `/feed` | Auth-only (shell) |
| `leaderboard` | `/leaderboard` | Auth-only (shell) |
| `profile` | `/profile` | Auth-only (shell) |
| `settings` | `/settings` | Auth-only (shell) |
| `plannedRouteEditor` | `/planned-route-editor` | Auth-only |
| `tracking` | `/tracking` | Auth-only |
| `rideSummary` | `/ride-summary` | Auth-only |
| `forgotPassword` | `/forgot-password` | Public |
| `resetPassword` | `/reset-password` | Public |

### Redirect Guard Logic
- Watches `authProvider` for state changes
- While `loading == true`: no redirect (allows splash resolution)
- While `error == true`: redirects to `/login` **only when the error maps to `UnauthorizedError`** (session expired, invalid JWT — S-APP-010); transient errors (`NetworkError`, `ServerError`, `RateLimitError`…) return `null` and the user stays put
- Unauthenticated users hitting non-auth routes → `/login`
- Authenticated users are not blocked from auth routes
- **Email confirmation guard:** The router uses `isUserAuthenticated()` (`lib/core/utils/auth_check.dart:8-15` [OPT-002]) which first checks `user.emailConfirmedAt != null`. For OAuth providers (Google, Apple) that don't set `emailConfirmedAt`, it falls back to checking `user.identities` for a non‑email provider. A `User` object without confirmed email and without an OAuth identity is treated as unauthenticated — only OTP‑verified or OAuth users pass through to auth‑only routes.

### ShellRoute (`MainShell`)
Wraps `map`, `feed`, `leaderboard`, `profile`, `settings` with `MainShell` (bottom nav bar).

## Theme System

### Colors (`lib/core/theme/app_colors.dart` [COLOR-*])
`HakuyColors` [COLOR-001] defines three palettes as static `Color` constants plus trail, nation, prisma, and shared colors.

**Light Theme (Clásico/Día):** [COLOR-002] Background `#F5F0E8`, Surface `#FDFBF7`, SurfaceAlt `#EDE8DD`, Primary `#1A1A1A`, Secondary `#3D3D3D`, Accent `#C9A84C`, AccentSoft `#E8D5A3`, Border `#D4CCBB`, Text Muted `#7A7469`

**Dark Theme (Dracula/Noche):** [COLOR-003] Background `#000000`, Surface `#080808`, SurfaceAlt `#111111`, Primary `#FFFFFF`, Secondary `#999999`, Accent `#8B0000` (`darkAccentBright`), Border `#1A1A1A`, Text Muted `#666666`. Note: `accentGlow` (in `HakuyThemeExtension`) uses `#5C0000` (`darkAccent`) — a darker variant of accent used for glow effects only.

**Beast Mode (Override):** [COLOR-004] Always dark, Background `#000000`, Surface `#0A0A0A`, Accent `#FF0000`, Glow `#66FF0000`, Edge `#CC0000`

**Trail Colors:** [COLOR-005] Light (black→gold by intensity), Dark (blood red→darker blood), Beast (electric red `#FF1A00`)

**Nation Colors (V1.5):** [COLOR-006] Condor `#1A6B8A`, Puma `#B8430A`, Serpiente `#2D7A2D`, Vicuña `#8B6914` — reserved for team/nation feature

**Prisma Rarities:** [COLOR-007] Bronce `#8B4513`, Plata `#C0C0C0`, Oro `#FFD700`, Legendary `#FFC107`

**Feed Accent Colors:** [COLOR-009] Common `#9E9E9E`, Rare `#1976D2`, Epic `#7B1FA2`

**Shared:** [COLOR-008] Success `#2E7D32`, Warning `#F57F17`, Error `#B71C1C`, Transparent `Colors.transparent`

### Typography (`lib/core/theme/app_typography.dart`)
- **Space Grotesk** — Display, headlines, labels, HUD numerics
- **Inter** — Body text
- 15 style categories: `displayLarge/Medium`, `headlineLarge/Medium/Small`, `labelLarge/Medium/Small`, `bodyLarge/Medium/Small`, `hudLarge` (52px), `hudMedium` (28px), `hudUnit` (14px), `otpInputText` (30px)

### Theme Data (`lib/core/theme/app_theme.dart`)
- `HakuyThemeMode` enum with four values: `auto`, `light`, `dark`, `beast` (defined at the top of `app_theme.dart`)
- `AppTheme.light`, `AppTheme.dark`, `AppTheme.beast` (fresh call to `_buildTheme()` with Beast parameters)
- `HakuyThemeExtension` extends `ThemeExtension` for custom attributes (`trailColorLow/High`, `accentGlow`, `surfaceAlt`, `textMuted`, `isBeastMode`)

### Theme Provider (`lib/core/theme/theme_provider.dart` [THEME-*])
- **State:** `ThemeState` [THEME-001] — `userPreference` (`auto`/`light`/`dark`/`beast`) + `beastModeActive`, with `copyWith()` and an `effectiveTheme` getter (applies the Beast Mode override and resolves `auto` by hour; see below)
- **Notifier:** `ThemeNotifier` [THEME-002]
- **Effective Theme:** via `ThemeState.effectiveTheme` — `auto` resolves by hour (06:00 ≤ hour < 19:00 → light, else dark). At 19:00 sharp the theme switches to dark. Beast Mode overrides.
- **Persistence:** `SharedPreferences`
- **Methods:** `setPreference()`, `togglePreference()`, `setBeastMode()`
- **Provider:** `themeProvider [THEME-003]`, `activeThemeDataProvider [THEME-004]` — resolves to the active `ThemeData`

## App Config (`lib/core/config/app_config.dart`)

`AppConfig` holds immutable configuration constants (`static const`) for OTP behavior:

| Constant | Value | Description |
|----------|-------|-------------|
| `otpResendCooldownSec` | `120` | Resend cooldown duration (seconds) — tracked by AnimationController |
| `otpRateLimitMaxAttempts` | `5` | Max wrong OTP entries before rate-limit block |
| `otpRateLimitCooldownSec` | `300` | Rate-limit block duration (seconds) — Timer-based live countdown |
| `otpExpirySec` | `3600` | OTP code validity (seconds, reference only — actual enforcement is server-side via GoTrue `otp_expiry`) |

## Design Token System (`lib/core/design_tokens/`)

Centralized constants for UI spacing, radius, durations, elevations, and icon sizes. Eliminates hardcoded values (`EdgeInsets.all(16)`, `BorderRadius.circular(12)`) across all screen files.

### Tokens

| File | Class | Values |
|------|-------|--------|
| `app_spacing.dart` | `AppSpacing` | `none(0)`, `xs(4)`, `sm(8)`, `md(16)`, `lg(24)`, `xl(32)`, `xxl(48)`, `avatar(40)`, `avatarLarge(80)` + semantic aliases (`screenHorizontal`, `screenVertical`, `cardPadding`, `buttonPadding`, `inputPadding`, `listGap`, `sectionGap`) |
| `app_radius.dart` | `AppRadius` | `none(0)`, `xs(4)`, `sm(8)`, `md(12)`, `lg(16)`, `xl(20)`, `xxl(24)`, `full(999)` + semantic aliases (`button`, `card`, `bottomSheet`, `chip`) |
| `app_durations.dart` | `AppDurations` | `instant(50ms)`, `fast(150ms)`, `normal(300ms)`, `slow(500ms)`, `shimmer(2s)`, `splash(2200ms)`, `pageTransition`, `buttonPress`, `modalOpen`, `snackbar`, `shimmerDelay` + prisma cooldown hours (bronce 6h, plata 12h, oro 24h) `[CONST-007]` |
| `app_elevation.dart` | `AppElevation` | `none`, `card`, `bottomNav` BoxShadow definitions |
| `app_icons.dart` | `AppIconSizes` | `xs(12)`, `sm(16)`, `md(20)`, `lg(24)`, `xl(32)`, `xxl(48)`, `avatar(40)`, `avatarLarge(80)` |

### Error Hierarchy (`lib/core/errors/app_error.dart` [OPT-010])

Centralized sealed error hierarchy used by all notifiers and services:

| Error Class | Fields | Usage |
|-------------|--------|-------|
| `NetworkError` | `original` | Connectivity failures |
| `UnauthorizedError` | — | Expired/invalid sessions |
| `ServerError` | `detail` | Generic server failures |
| `ValidationError` | `field`, `issue` | Input validation |
| `PermissionError` | — | RLS/permission denials |
| `RateLimitError` | `retryAfter` | Rate-limited requests |
| `NotFoundError` | `resource` | Missing resources |

The sealed base class `AppError` declares two getters implemented by every subtype: `message` (user-facing string, Spanish) and `code` (`String?`). Concrete codes: `'network'`, `'unauthorized'`, `'server'`, `'validation'`, `'permission'`, `'rate_limit'`, `'not_found'`.

`error_mapper.dart` converts Supabase `AuthException` and Postgrest errors into the appropriate `AppError` subtype via the `ObjectX.toAppError()` extension ([S-CQ-008]: explicit switch on `AuthException.code`; unknown codes fall through to `ServerError`, never `UnauthorizedError`).

### Theme Context Extension

`HakuyThemeContext` on `BuildContext` provides:
- `context.isDark` — replaces `Theme.of(context).brightness == Brightness.dark`
- `context.isBeastMode` — checks if the custom `HakuyThemeExtension.isBeastMode` is true
- `context.hakuyColors` — returns `HakuyColorScheme` (light/dark), replaces `isDark ? HakuyColors.darkX : HakuyColors.lightX` ternaries
- `context.hakuyText` — shorthand for `Theme.of(context).textTheme`

`HakuyColorScheme` (in `app_colors.dart`) bundles all theme colors into a single object:
```dart
HakuyColorScheme.light  // background, surface, primary, accent, border, textMuted, error, success
HakuyColorScheme.dark   // same fields, dark values
```

## Constants (`lib/core/constants/app_constants.dart` [CONST-*])

`AppConstants` [CONST-000] is the centralized repository for all app-wide immutable configuration values.

| Constant | Value | Description |
|----------|-------|-------------|
| App identity (`appName`, `appTagline`, `appLocale`) | — | `Hakuy` / see `appTagline` in l10n / `es_PE`, `en`, 16 more [CONST-001] |
| `appVersion` | `'1.1.1+5'` | App version string; shown in the settings screen footer (`versionFooter` l10n string) [CONST-001] |
| `gpsIntervalSeconds` | `2` | Conceptual GPS sampling [CONST-002] |
| `minMovingSpeedKmh` | `5.0` | Threshold to consider user moving [CONST-002] |
| `minDistanceFilterMeters` | `5` | Min GPS distance between points (tracking engine) [CONST-002] |
| `mapGpsDistanceFilterMeters` | `10` | Min GPS distance between points (map screen) [CONST-002] |
| `trailExpiryDays` | `30` | Public trail TTL [CONST-003] |
| `trailPixelSizeMax/Min` | `14.0` / `2.0` | Legacy from the retired dissolve renderer; no live consumer (tail geometry uses `TailMath.minBufferMeters`/`maxBufferMeters` = 100/800) [CONST-003] |
| `trailRenderBufferMeters` | `500.0` | Legacy from the retired dissolve renderer; no live consumer [CONST-003] |
| `routeSimilarityThresholdMeters` | `100.0` | Route similarity threshold [CONST-003] |
| `defaultBeastModeSpeedKmh` | `35.0` | Fallback beast speed threshold [CONST-004] |
| `defaultBeastModeSlopePct` | `8.0` | Fallback beast slope threshold [CONST-004] |
| `pitStopCheckInRadiusMeters` | `50.0` | Pit stop check-in radius; also used as default fallback for `radius_m` in `PitStop.fromJson` [CONST-005] |
| `prismaShardsBronce/Plata/Oro` | `40` / `100` / `200` | Reference floor values — live values come from `PrismaGenerator` (bronce 40–60, plata 100–120, oro 180–200) [CONST-006] |
| `prismaViewRadius` | `1000.0` | Configurable RADIUS (m) — max distance for prismas visible on map [CONST-006B] |
| `prismaRefreshThreshold` | `prismaViewRadius / 2` | Distance (m) player must move to trigger local prisma regeneration — derived from RADIUS [CONST-006B] |
| `prismaCellSize` | `500.0` | World grid cell size (meters) for deterministic prisma cell addressing [CONST-006B] |
| `prismaCollectRadiusMeters` | `50.0` | Max distance (m) between user and prisma to trigger collection [CONST-006C] |
| `defaultMapZoom` / `trackingMapZoom` | `15.0` / `17.0` | Map zoom levels [CONST-008] |
| `defaultLatitude/Longitude` | `-16.3988` / `-71.5369` | Default map center [CONST-008] |
| `defaultTimeObfuscationMinutes` | `30` | Default time obfuscation [CONST-009] |
| `maxTeamMembers` / `totalNations` | `16` / `4` | Team/nation limits (V1.5) [CONST-010] |
| `altitudeSmoothingWindow` | `5` | Barometric altitude moving-average sample count (S-TRK-007) |
| `altitudeHysteresisMeters` | `2.0` | Elevation-gain deadband (matches Strava) (S-TRK-007) |
| `maxClimbRateMs` | `5.0` | Rejected climb rate (m/s) (S-TRK-007) |
| `maxPrivacyZoneRadiusMeters` | `5000.0` | Privacy zone radius clamp (S-APP-005) |
| `iosNativeChunkSize` | `15` | iOS native position batch size (S-TRK-011) |
| `trailSimplifyEpsilonMeters` | `3.0` | Douglas-Peucker simplification tolerance (S-TRK-012) |

> **Note:** Prisma cooldown hours are defined in `AppDurations` (`lib/core/design_tokens/app_durations.dart`), not in `AppConstants`.

## AppLogger (`lib/core/utils/app_logger.dart`)
Centralized logging utility used by all Notifiers and Screens.

**Standardized logging format (must always be used — never `debugPrint`):**
```
[2026-07-14T10:30:00Z] [LEVEL] [Tag] message | error: exception
stacktrace
```

### Conditional Compilation

| Method | Production | Debug | Use Case |
|--------|-----------|-------|----------|
| `logger.debug(...)` | ❌ Compiled out | ✅ Console + file | Per-tick data, raw sensor values |
| `logger.info(...)` | ❌ Compiled out | ✅ Console + file | Lifecycle events, user actions |
| `logger.warn(...)` | ✅ File only | ✅ Console + file | Recoverable errors |
| `logger.error(...)` | ✅ File only | ✅ Console + file | Caught exceptions |
| `logger.emergency(...)` | ✅ File only (immediate flush) | ✅ Console + file | Tracking checkpoints |

**In production:** only ERROR, WARN, and EMERGENCY persist to disk — INFO and DEBUG are zero-cost no-ops.

### Architecture
- **File output:** `<Documents>/hakuy_debug.log` via `path_provider`
- **Write strategy:** Entries written one-by-one to avoid OOM (no `join()`)
- **Flush:** Periodic every 2s; `emergency()` flushes immediately
- **Queue cap:** 200 entries max (oldest dropped)
- **Instance cap:** 50 `AppLogger` instances max (`_maxInstances`); the factory evicts the oldest cached instance when the cap is reached (tags are reused via `putIfAbsent`)
- **Crash persistence:** `markCrash()` writes a `.marker` file on crash; `init()` recovers it into `hakuy_crash.log`
- **Thread safety:** `Lock` (`synchronized` package) guards flush
- **Console output:** All levels via `debugPrint` — only in debug/profile mode

### API

| Method | Signature | Description |
|--------|-----------|-------------|
| `debug(msg, [error, stack])` | `void debug(String, [Object?, StackTrace?])` | Debugging details — compiled out in prod |
| `info(msg, [error, stack])` | `void info(String, [Object?, StackTrace?])` | Lifecycle, user actions — compiled out in prod |
| `warn(msg, [error, stack])` | `void warn(String, [Object?, StackTrace?])` | Recoverable errors |
| `error(msg, [error, stack])` | `void error(String, [Object?, StackTrace?])` | Critical failures with stack |
| `emergency(msg, [error, stack])` | `void emergency(String, [Object?, StackTrace?])` | Tracking checkpoints — immediate flush |
| `sync(msg)` | `void sync(String)` | Legacy alias for `emergency` |
| `flushSync()` | `static void flushSync()` | Force-drain pending queue |
| `dispose()` | `static void dispose()` | Shutdown: cancels the flush timer, drains pending entries to disk, closes the log file, and resets state |

### Usage Rules

```dart
// ✅ Import
import 'package:hakuy/core/utils/app_logger.dart';

// ✅ Field declaration (top of class)
final _log = AppLogger('ComponentName');

// ✅ Always include error + stack in catch blocks
} catch (e, st) {
  _log.error('Operation failed', e, st);
}

// ✅ No-op in production — safe for per-tick logs
_log.debug('Raw GPS: $lat, $lng');

// ❌ Never use debugPrint directly
debugPrint('something');  // Not in log file, not grepable

// ❌ Never concatenate exceptions into message string
_log.error('Failed: $e');  // Loses stack trace — always pass as 2nd param
```
