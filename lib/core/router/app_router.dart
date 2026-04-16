import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/map/screens/map_screen.dart';
import '../../features/tracking/screens/tracking_screen.dart';
import '../../features/social/screens/feed_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/leaderboard/screens/leaderboard_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/minigames/screens/minigame_lobby_screen.dart';
import '../../shared/widgets/main_shell.dart';

// ── Route Names ───────────────────────────────────────────────────────────────
abstract class Routes {
  static const splash      = '/';
  static const login       = '/login';
  static const onboarding  = '/onboarding';
  static const map         = '/map';
  static const tracking    = '/tracking';
  static const feed        = '/feed';
  static const profile     = '/profile';
  static const leaderboard = '/leaderboard';
  static const settings    = '/settings';
  static const minigame    = '/minigame/:gameType';
}

// ── Router Provider ───────────────────────────────────────────────────────────
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.splash,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final session = Supabase.instance.client.auth.currentSession;
      final isAuth = session != null;
      final isAuthRoute = state.matchedLocation == Routes.login ||
          state.matchedLocation == Routes.splash;

      // Not authenticated → go to login (unless already going there)
      if (!isAuth && !isAuthRoute) return Routes.login;
      // Already authenticated → skip splash/login
      if (isAuth && isAuthRoute) return Routes.map;
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.tracking,
        builder: (_, __) => const TrackingScreen(),
      ),
      GoRoute(
        path: Routes.minigame,
        builder: (context, state) => MinigameLobbyScreen(
          gameType: state.pathParameters['gameType'] ?? 'basketball',
        ),
      ),
      // ── Bottom Nav Shell ──────────────────────────────────
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(path: Routes.map,         builder: (_, __) => const MapScreen()),
          GoRoute(path: Routes.feed,        builder: (_, __) => const FeedScreen()),
          GoRoute(path: Routes.leaderboard, builder: (_, __) => const LeaderboardScreen()),
          GoRoute(path: Routes.profile,     builder: (_, __) => const ProfileScreen()),
          GoRoute(path: Routes.settings,    builder: (_, __) => const SettingsScreen()),
        ],
      ),
    ],
  );
});
