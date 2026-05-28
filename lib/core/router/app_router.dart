import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/verify_email_screen.dart';
import '../../features/map/screens/map_screen.dart';
import '../../features/tracking/screens/tracking_screen.dart';
import '../../features/tracking/screens/ride_summary_screen.dart';
import '../../features/social/screens/feed_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/leaderboard/screens/leaderboard_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/minigames/screens/minigame_lobby_screen.dart';
import '../../shared/widgets/main_shell.dart';

// ── Route Names ───────────────────────────────────────────────────────────────
abstract class Routes {
  static const splash       = '/';
  static const login        = '/login';
  static const verifyEmail  = '/verify-email';
  static const onboarding   = '/onboarding';
  static const map          = '/map';
  static const tracking     = '/tracking';
  static const rideSummary  = '/ride-summary';
  static const feed         = '/feed';
  static const profile      = '/profile';
  static const leaderboard  = '/leaderboard';
  static const settings     = '/settings';
  static const minigame     = '/minigame/:gameType';
}

// ── Router Provider ───────────────────────────────────────────────────────────
final routerProvider = Provider<GoRouter>((ref) {
  // Watch auth state so the router refreshes whenever login/logout happens.
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: Routes.splash,
    debugLogDiagnostics: false,
    // Redirect guard: unauthenticated users → /login, authenticated users
    // cannot access auth-only routes (splash/login/onboarding).
    redirect: (context, state) {
      final isAuth = authState.isAuthenticated;
      final isLoading = authState.loading;

      // Don't redirect while the auth state is still resolving.
      if (isLoading) return null;

      final loc = state.matchedLocation;
      final isPublicRoute = loc == Routes.splash ||
          loc == Routes.login ||
          loc == Routes.verifyEmail;

      if (!isAuth && !isPublicRoute) return Routes.login;

      // If authenticated but email not confirmed, force verify-email
      // (except if already on a public route to allow sign-out).
      if (isAuth && !authState.isEmailConfirmed && loc != Routes.verifyEmail) {
        return Routes.verifyEmail;
      }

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
        path: Routes.verifyEmail,
        builder: (_, __) => const VerifyEmailScreen(),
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
        path: Routes.rideSummary,
        builder: (_, __) => const RideSummaryScreen(),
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
