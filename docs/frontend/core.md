# Juega! — Core Layer

## Routing (`lib/core/router/app_router.dart`)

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
| `tracking` | `/tracking` | Auth-only |
| `ride-summary` | `/ride-summary` | Auth-only |
| `minigame` | `/minigame/:gameType` | Auth-only |

### Redirect Guard Logic
- Watches `authProvider` for state changes
- While `loading == true`: no redirect (allows splash resolution)
- Unauthenticated users hitting non-auth routes → `/login`
- Authenticated users are not blocked from auth routes

### ShellRoute (`MainShell`)
Wraps `map`, `feed`, `leaderboard`, `profile`, `settings` with `MainShell` (bottom nav bar + animated transitions).

## Theme System

### Colors (`lib/core/theme/app_colors.dart`)
Three palettes as static `Color` constants:

**Light Theme (Clásico/Día):** Background `#F5F0E8`, Surface `#FDFBF7`, Primary `#1A1A1A`, Accent `#C9A84C`, Border `#D4CCBB`, Text Muted `#7A7469`

**Dark Theme (Dracula/Noche):** Background `#000000`, Surface `#080808`, Primary `#FFFFFF`, Accent `#8B0000`, Border `#1A1A1A`, Text Muted `#666666`

**Beast Mode (Override):** Always dark, Accent `#FF0000`, Glow `#66FF0000`, Edge `#CC0000`

**Trail Colors:** Light (black→gold by intensity), Dark (blood red→darker blood), Beast (electric red `#FF1A00`)

**Prisma Rarities:** Bronce `#8B4513`, Plata `#C0C0C0`, Oro `#FFD700`, Legendary accent `#FFC107`

### Typography (`lib/core/theme/app_typography.dart`)
- **Space Grotesk** — Display, headlines, labels, HUD numerics
- **Inter** — Body text
- Nine style categories + `hudLarge` (52px), `hudMedium` (28px), `hudUnit` (14px)

### Theme Data (`lib/core/theme/app_theme.dart`)
- `AppTheme.light`, `AppTheme.dark`, `AppTheme.beast` (`.copyWith` override on dark)
- `JuegaThemeExtension` extends `ThemeExtension` for custom attributes (`trailColorLow/High`, `accentGlow`, `surfaceAlt`, `textMuted`, `isBeastMode`)

### Theme Provider (`lib/core/theme/theme_provider.dart` [THEME-*])
- **State:** `ThemeState` — `userPreference` (`auto`/`light`/`dark`/`beast`) + `beastModeActive`
- **Effective Theme:** `auto` resolves by hour (06:00–19:00 → light, else dark). Beast Mode overrides.
- **Persistence:** `SharedPreferences`
- **Methods:** `setPreference()`, `togglePreference()`, `setBeastMode()`

## Constants (`lib/core/constants/app_constants.dart` [CONST-*])

| Constant | Value | Description |
|----------|-------|-------------|
| `gpsIntervalSeconds` | `2` | Conceptual GPS sampling |
| `minMovingSpeedKmh` | `5.0` | Threshold to consider user moving |
| `minDistanceFilterMeters` | `5` | Min GPS distance between points (tracking engine) |
| `mapGpsDistanceFilterMeters` | `10` | Min GPS distance between points (map screen) |
| `trailExpiryDays` | `30` | Public trail TTL |
| `trailPixelSizeMax/Min` | `14.0` / `2.0` | Pixel size for dissolve effect |
| `defaultBeastModeSpeedKmh` | `35.0` | Fallback beast speed threshold |
| `defaultBeastModeSlopePct` | `8.0` | Fallback beast slope threshold |
| `prismaShardsBronce/Plata/Oro/Legendary` | `10` / `50` / `200` / `1000` | Shard values by rarity |
| `prismaCooldownBronce/Plata/OroHours` | `6` / `12` / `24` | Cooldown by rarity |
| `defaultMapZoom` / `trackingMapZoom` | `15.0` / `17.0` | Map zoom levels |
| `defaultLatitude/Longitude` | `-16.3988` / `-71.5369` | Plaza de Armas, Arequipa |
| `trailRenderBufferMeters` | `500.0` | Trail render buffer distance |
| `routeSimilarityThresholdMeters` | `100.0` | Route similarity threshold |
| `pitStopCheckInRadiusMeters` | `50.0` | Pit stop check-in radius |
| `defaultTimeObfuscationMinutes` | `30` | Default time obfuscation |
| `maxTeamMembers` / `totalNations` | `16` / `4` | Team/nation limits |

## AppLogger (`lib/core/utils/app_logger.dart`)
Centralized logging utility used by all Notifiers and Screens.

### Architecture
- **Console output:** `print()` for all levels (tree-shaken in release builds)
- **File output:** `<Documents>/juega_debug.log` via `path_provider`
- **Dual write strategy:**
  - INFO/WARN: Enqueued, flushed to disk every 2s via `Timer.periodic` + `IOSink.write()`
  - SYNC/ERROR: Written directly via `File.writeAsStringSync()` — survives native iOS kills
- **Queue cap:** 200 entries max
- **Crash recovery:** `init()` checks for `juega_crash.marker` from previous session

### API
| Method | Level | Write Path | Use Case |
|--------|-------|-----------|----------|
| `info(msg)` | INFO | Enqueued | Normal operations |
| `warn(msg)` | WARN | Enqueued | Recoverable errors |
| `error(msg)` | ERROR | Sync + flush | Critical failures |
| `sync(msg)` | SYNC | Sync + flush | `startTracking()` checkpoints |
| `flushSync()` | — | Drains queue | After critical operations |

### Usage
```dart
final _log = AppLogger('ComponentName');
_log.info('Something happened');
_log.error('Something failed: $e');
_log.sync('startTracking() entry');
```
