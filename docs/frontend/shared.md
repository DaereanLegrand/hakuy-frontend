# Juega! — Shared Layer & State Management

## Shared Layer

### Supabase Configuration (`lib/shared/services/supabase_config.dart` [SUPA-*])
- **Environment:** `LOCAL` dart-define flag, `SUPABASE_URL` (defaults to `http://127.0.0.1:54321`), `SUPABASE_ANON_KEY` injected via dart-define
- **Initialization:** `Supabase.initialize(url, anonKey, authOptions: pkce + autoRefreshToken, realtimeClientOptions: debug logging)`
- **Accessors:** `client`, `currentUser`, `currentSession`

### Main Shell (`lib/shared/widgets/main_shell.dart`)
- Wraps ShellRoute children
- Determines selected index from `GoRouterState.matchedLocation`
- `_FloatingNavBar`: PremiumCard with blur, 5 tabs (Map, Feed, Leaderboard, Profile, Settings), animated selection indicator, `flutter_animate` page transitions

### Premium Card (`lib/shared/widgets/premium_card.dart`)
Reusable glassmorphism container: `ClipRRect` → `BackdropFilter` (Gaussian blur) → `Container` with semi-transparent surface, 1px border at 20% opacity, optional custom gradient/shadow/padding. Defaults: `blur=10`, `opacity=0.05`, `borderRadius=20`.

### Action Button (`lib/shared/widgets/action_button.dart`)
`JuegaActionButton`: Primary (filled) or secondary (outlined), optional icon, loading state with `CircularProgressIndicator`, `flutter_animate` shimmer effect.

## State Management Architecture

All state is managed via **Riverpod** using `StateNotifier` pattern.

### Provider Categories

**Global Singletons:**
- `routerProvider` — `Provider<GoRouter>`
- `authProvider` — `StateNotifierProvider<AuthNotifier, AuthState>`
- `themeProvider` — `StateNotifierProvider<ThemeNotifier, ThemeState>`
- `activeThemeDataProvider` — `Provider<ThemeData>`
- `trackingProvider` — `StateNotifierProvider<TrackingNotifier, TrackingState>`
- `profileProvider` — `StateNotifierProvider<ProfileNotifier, ProfileState>`
- `mapDataProvider` — `StateNotifierProvider<MapDataNotifier, MapDataState>`
- `socialFeedProvider` — `StateNotifierProvider<SocialFeedNotifier, SocialFeedState>`
- `leaderboardProvider` — `StateNotifierProvider<LeaderboardNotifier, LeaderboardState>`
- `currentUserProvider` — `Provider<User?>` (selects from `authProvider`)

### Dependency Rules
- Notifiers accept `Ref` to read other providers
- Screens are `ConsumerWidget` or `ConsumerStatefulWidget`; they `watch` providers and `read` notifiers
- No provider circular dependencies exist
