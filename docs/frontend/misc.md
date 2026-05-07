# Juega! — Assets, Build & Implementation Details

## Assets

```yaml
assets:
  - assets/audio/
  - assets/animations/
  - assets/images/
```

Audio and Lottie animations are referenced in code but actual asset files are not present in the repository yet (directories do not exist).

## Build & Development Workflow

| Target | Description |
|--------|-------------|
| `make supabase-start` | Starts local Supabase Docker stack |
| `make supabase-stop` | Stops local stack |
| `make supabase-status` | Show Supabase service URLs and keys |
| `make supabase-reset` | Resets DB and re-applies migrations + seeds |
| `make dev` | Runs Flutter against local Supabase (reads `.env.local`) |
| `make dev TARGET=ios` | Builds unsigned IPA for AltStore sideloading |
| `make build-local TARGET=ios` | Same as above, without running |
| `make prod` | Run Flutter against production Supabase (requires `PROD_ANON_KEY`) |
| `make run` | Runs Flutter without credential injection |
| `make build-local` | Debug APK with local credentials |
| `make install` | `adb install -r` release APK |
| `make ios-install` | Build IPA on macvm, pull back, sideload via AltServer |
| `make test` | Launch app via ADB monkey |
| `make clean` | Deletes APK/IPA outputs |
| `make android-logs` | Stream Android logs filtered to Flutter + crashes |
| `make ios-logs` | Stream iOS device system logs (requires `libimobiledevice`) |
| `make android-debug` | Run Android debug with DevTools and local credentials |
| `make ipa-local` | Shorthand for `make build-local TARGET=ios` |

**PREVIOUS=X flag:** The `build-local`, `install`, and `ios-install` targets accept `PREVIOUS=X` to checkout `HEAD~X`, build/install from that commit, then restore to the original HEAD. Example: `make build-local PREVIOUS=3` builds the debug APK from 3 commits ago.

**Dart Defines:**
- `LOCAL=true`
- `SUPABASE_URL=http://127.0.0.1:54321`
- `SUPABASE_ANON_KEY=<from .env.local>`

## Notable Implementation Details

### Kalman Filter
The tracking engine implements a **1D Kalman filter** independently for latitude and longitude. Reduces GPS noise without a full geodesic model.

### Beast Mode Coupling
The tracking engine directly calls `themeProvider.notifier.setBeastMode()` through its `Ref`. Physical intensity drives UI theme — intentional for immediate visual feedback but creates a cross-feature dependency.

### Trail Painter Projection
`ThanosaTrailPainter` accepts `latLngToPixel`/`pixelToLatLng` callbacks. `_TrailLayer` wires them to `MapCamera.project`/`unproject` from `flutter_map`.

### Placeholder Data
- ProfileScreen: prisma gallery and recent activity sections await future implementation
- SettingsScreen: routes public default toggle and time obfuscation are placeholder UI; privacy zones are fully implemented with a dedicated screen, provider, and database-backed fog-of-war filtering

### Text Scale Clamping
`JuegaApp` wraps the child in `MediaQuery` with `textScaler` (`0.85`–`1.15`) to prevent layout breakage on extreme accessibility font sizes.
