# Hakuy — Frontend Overview

> **Version:** 1.1.1+5
> **Dart SDK:** ^3.8.0
> **Last Updated:** 2026-08-09 (full codebase audit)

## Overview

Hakuy is a cross-platform mobile app built with **Flutter** for cyclists and runners worldwide. Features include real-time GPS tracking, interactive maps with three cosmetic trail styles (Ember, Saber, Pulse), gamified prisma collection, and a dynamic theme system with intensity-reactive **Beast Mode**.

The codebase follows a **feature-first** structure with a shared core layer. State management uses **Flutter Riverpod** (v3, `AsyncNotifier` patterns). Navigation uses **GoRouter** (v17). Backend is consumed through **Supabase Flutter** (v2.8.x).

## Tech Stack & Dependencies

### Core Framework
| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | SDK ^3.5.0 | UI framework |
| `flutter_riverpod` | ^3.3.2 | Reactive state management & DI |
| `riverpod_annotation` | ^4.0.3 | Code-generation annotations for Riverpod |
| `go_router` | ^17.3.0 | Declarative routing |
| `flutter_localizations` | SDK | Localization & i18n support |

### Backend & Auth
| Package | Version | Purpose |
|---------|---------|---------|
| `supabase_flutter` | ^2.8.4 | Supabase client |


### Maps & Location
| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_map` | ^7.0.2 | OpenStreetMap-based map widget |
| `vector_map_tiles` | ^8.0.0 | Vector tile rendering (MVT) |
| `vector_map_tiles_pmtiles` | ^1.5.0 | Protomaps themes for vector tiles |
| `latlong2` | ^0.9.1 | Latitude/longitude utilities |
| `geolocator` | ^14.0.3 | GPS positioning & permission handling |
| `sensors_plus` | ^7.1.0 | Barometer for altitude/slope |
| `permission_handler` | ^12.0.3 | Runtime permission requests |

### Audio, Haptics & Animation
| Package | Version | Purpose |
|---------|---------|---------|
| `audioplayers` | ^6.4.0 | Sound effects |
| `vibration` | ^3.2.0 | Haptic feedback |
| `lottie` | ^3.3.1 | Complex vector animations |
| `flutter_animate` | ^4.5.2 | Declarative widget animations |

### UI, Fonts & Images
| Package | Version | Purpose |
|---------|---------|---------|
| `google_fonts` | ^8.2.0 | Space Grotesk & Inter font loading |
| `cached_network_image` | ^3.4.1 | Avatar image caching |
| `shimmer` | ^3.0.0 | Skeleton loading placeholders |

### Storage & Utilities
| Package | Version | Purpose |
|---------|---------|---------|
| `shared_preferences` | ^2.5.5 | Local theme persistence |
| `flutter_secure_storage` | ^10.3.1 | Encrypted prefs for tracking session state |
| `path_provider` | ^2.1.5 | Application documents directory |
| `file_picker` | ^12.0.0-beta.7 | Image selection (API: `FilePicker.pickFiles`) |
| `intl` | ^0.20.2 | Internationalization & formatting |
| `url_launcher` | ^6.3.2 | External link handling |
| `uuid` | ^4.5.1 | UUID generation |
| `image` | ^4.5.3 | Image processing (HEIC conversion, resize) |
| `flutter_background_service` | ^5.0.0 | Android foreground service for background tracking |
| `equatable` | ^2.0.7 | Value equality |
| `freezed_annotation` | ^3.1.0 | Immutable data classes |
| `json_annotation` | ^4.9.0 | JSON serialization |
| `cupertino_icons` | ^1.0.8 | iOS-style icons (default Flutter asset) |
| `vector_tile` | ^2.0.1 | Vector tile decoding for MVT rendering |
| `http` | ^1.4.0 | HTTP client |
| `synchronized` | ^3.3.0 | Lock for thread-safe file writes (AppLogger) |
| `crypto` | ^3.0.7 | SHA-256 (hashed OTP rate-limit prefs keys) |
| `unorm_dart` | ^0.3.2 | Unicode NFKC normalization (`InputSanitizer`) |
| `retry` | ^3.1.2 | Exponential-backoff retry for uploads |

### Dev Dependencies
| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_test` | SDK | Unit & widget testing |
| `flutter_lints` | ^6.0.0 | Dart/Flutter lint rules |
| `build_runner` | ^2.4.13 | Code generation runner |
| `riverpod_generator` | ^4.0.4 | Riverpod provider codegen |
| `freezed` | ^3.2.6-dev.1 | Immutable class codegen |
| `json_serializable` | ^6.9.2 | JSON serde codegen |
| `flutter_launcher_icons` | ^0.14.3 | App launcher icon generation |

> **Note:** `integration_test` is **not declared** in `pubspec.yaml` dev_dependencies (nor in `pubspec.lock`) and the `integration_test/` harness was removed — verification is the backend suite (`test/opt-*.sh` in the backend repo) plus the static Makefile gate (`make test`).

## Directory Structure

```
lib/
├── main.dart                          # App entry point
├── core/                              # Cross-cutting concerns
│   ├── config/
│   │   └── app_config.dart            # App configuration (OTP cooldowns, rate limits)
│   ├── constants/
│   │   ├── app_constants.dart         # App-wide constants [CONST-*]
│   │   ├── supabase_schema.dart       # Supabase table schemas [OPT-016]
│   │   └── shared_prefs_keys.dart     # SharedPreferences key constants [OPT-016]
│   ├── design_tokens/
│   │   ├── app_spacing.dart           # Spacing tokens
│   │   ├── app_radius.dart            # Radius tokens
│   │   ├── app_durations.dart         # Duration tokens
│   │   ├── app_elevation.dart         # Elevation tokens
│   │   └── app_icons.dart             # Icon size tokens
│   ├── errors/
│   │   └── app_error.dart              # Custom error types
│   ├── extensions/
│   │   ├── hakuy_theme_context.dart   # BuildContext theme extensions
│   │   └── error_mapper.dart          # Error mapping utilities
│   ├── router/
│   │   └── app_router.dart            # GoRouter + auth guards
│   ├── theme/
│   │   ├── app_colors.dart            # Color palettes [COLOR-*]
│   │   ├── app_theme.dart             # ThemeData builders
│   │   ├── app_typography.dart        # Text styles
│   │   ├── app_theme_extension.dart   # HakuyThemeExtension
│   │   └── theme_provider.dart        # Theme state + persistence [THEME-*]
│   └── utils/
│       ├── app_logger.dart            # Centralized logging
│       └── auth_check.dart            # isUserAuthenticated() [OPT-002]
├── features/                          # Vertical feature slices
│   ├── auth/
│   │   ├── providers/auth_provider.dart   # [AUTH-*]
│   │   └── screens/ (splash, login, verify_email, onboarding, forgot_password, reset_password)
│   ├── leaderboard/
│   │   ├── providers/leaderboard_provider.dart # [LEAD-*]
│   │   └── screens/leaderboard_screen.dart
│   ├── map/
│   │   ├── painters/trail_painter.dart
│   │   ├── providers/map_data_provider.dart # [MAPD-*]
│   │   ├── providers/seed_provider.dart     # dailySeedProvider
│   │   ├── utils/prisma_generator.dart      # Client-side prisma generation
│   │   ├── screens/map_screen.dart          # [MAPS-*]
│   ├── minigames/ (removed)
│   ├── profile/
│   │   ├── providers/profile_provider.dart  # [PROF-*]
│   │   ├── providers/planned_route_provider.dart  # Planned route CRUD
│   │   ├── screens/profile_screen.dart
│   │   ├── screens/planned_route_editor_screen.dart
│   │   └── widgets/ (ride_detail_sheet, ride_list_tile, planned_route_list_tile)
│   ├── settings/
│   │   ├── providers/privacy_zone_provider.dart   # [PRIV-*]
│   │   └── screens/ (settings, debug_log, eula, legal_text, privacy_policy, privacy_zones)
│   ├── social/
│   │   ├── providers/
│   │   │   ├── social_feed_provider.dart     # [FEED-*]
│   │   │   ├── friends_groups_provider.dart  # [SOC-PRV-*]
│   │   │   └── friend_profile_provider.dart  # autoDispose family profile cache
│   │   ├── screens/ (feed, friends_tab, groups_tab, group_detail, create_group, search, requests, blocked_users, public_profile, invite)
│   │   ├── services/
│   │   │   ├── social_service.dart     # Friendships, groups, user search
│   │   │   └── social_feed_validator.dart    # Pre-insert feed payload validation
│   │   └── widgets/ (ride_route_preview, partial_data_banner)
│   │   # Note: Social models are in lib/shared/models/
│   ├── tracking/
│   │   ├── engine/tracking_engine.dart     # [TRACK-*]
│   │   ├── providers/
│   │   │   └── recovery_provider.dart   # Crash recovery [TRACK-024]
│   │   └── screens/ (tracking, ride_summary)
│   │   # Note: TrackPoint model is in lib/shared/models/track_point.dart
└── shared/
    ├── services/
    │   ├── supabase_config.dart             # [SUPA-*]
    │   ├── location_permission_service.dart # Location permission handling
    │   ├── ios_location_service.dart        # iOS native location bridge
    │   ├── tracking_secure_store.dart       # flutter_secure_storage session state [TRACK-030]
    │   ├── retry_vector_tile_provider.dart  # Tile provider: 3 retries + 5min cooldown
    │   └── reverse_geocode_service.dart     # Protomaps reverse geocoding
    ├── utils/
    │   ├── projection.dart                 # Web Mercator latLng ↔ meters
    │   ├── geography_parser.dart           # PostGIS GeoJSON/EWKB → LatLng? (never 0,0)
    │   ├── elevation_accumulator.dart      # 5-sample MA + 2m hysteresis + climb-rate cap
    │   ├── fnv1a.dart                      # FNV-1a 32-bit canonical hash
    │   ├── image_processor.dart            # Isolate-first image decode/resize
    │   ├── input_sanitizer.dart            # NFKC + control-char strip + length clamp
    │   ├── line_simplifier.dart            # Douglas-Peucker 3m trail simplification
    │   ├── time_obfuscation.dart           # Display-time ride timestamp obfuscation [PRIV-010]
    │   └── upload_validator.dart           # Magic-byte validation for uploads
    └── widgets/
        ├── main_shell.dart                  # Shell route with bottom nav
        ├── premium_card.dart                # Glassmorphism container
        ├── action_button.dart               # Primary/secondary button
        ├── hakuy_alert_dialog.dart          # Styled alert dialog
        ├── hakuy_bottom_sheet.dart          # Styled bottom sheet
        ├── hakuy_error_banner.dart          # Inline error banner
        ├── hakuy_error_view.dart            # Full-page error view
        └── hakuy_loading_overlay.dart       # Loading overlay widget
```

---

*Contents: `entry.md` (main.dart), `core.md` (routing, theme, constants), `features.md` (all feature layers), `shared.md` (shared layer + state management), `misc.md` (assets, build, logger, implementation details)*
