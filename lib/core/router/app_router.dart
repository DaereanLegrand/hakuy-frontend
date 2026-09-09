import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../errors/app_error.dart';
import '../extensions/error_mapper.dart';
import '../utils/auth_check.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/map/screens/map_screen.dart';
import '../../features/alleycat/screens/alleycat_home_screen.dart';
import '../../features/tracking/screens/tracking_screen.dart';
import '../../features/tracking/screens/ride_summary_screen.dart';
import '../../features/social/screens/feed_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/leaderboard/screens/leaderboard_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/profile/screens/planned_route_editor_screen.dart';
import '../../shared/widgets/main_shell.dart';

// ── Route Names ───────────────────────────────────────────────────────────────
abstract class Routes {
  static const splash       = '/';
  static const login        = '/login';
  static const onboarding   = '/onboarding';
  static const map          = '/map';
  static const tracking     = '/tracking';
  static const rideSummary  = '/ride-summary';
  static const feed         = '/feed';
  static const profile      = '/profile';
  static const leaderboard  = '/leaderboard';
  static const settings     = '/settings';
  static const plannedRouteEditor    = '/planned-route-editor';
  static const alleycat              = '/alleycat';
  static const forgotPassword        = '/forgot-password';
  static const resetPassword         = '/reset-password';
}

// ── Router Provider ───────────────────────────────────────────────────────────
final routerProvider = Provider<GoRouter>((ref) {
  final listenable = ValueNotifier<bool>(false);

  ref.listen(authProvider, (previous, next) {
    listenable.value = !listenable.value;
  });

  return GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: listenable,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final authAsync = ref.read(authProvider);
      final loc = state.matchedLocation;
      debugPrint('[SplashDebug] Router redirect check loc=$loc asyncType=${authAsync.runtimeType}');

      final redirect = authAsync.when(
        data: (auth) {
          final isAuth = isUserAuthenticated(auth.user);
          final isPublicRoute = loc == Routes.splash ||
              loc == Routes.login ||
              loc == Routes.forgotPassword ||
              loc == Routes.resetPassword;
          debugPrint('[SplashDebug] Router data: isAuth=$isAuth isPublic=$isPublicRoute user=${auth.user?.id}');
          if (!isAuth && !isPublicRoute) {
            debugPrint('[SplashDebug] Router -> redirect to /login');
            return Routes.login;
          }
          return null;
        },
        loading: () {
          debugPrint('[SplashDebug] Router loading -> no redirect');
          return null;
        },
        error: (e, _) {
          final appError = e.toAppError();
          if (appError is UnauthorizedError) {
            debugPrint('[SplashDebug] Router auth error -> redirect /login: $e');
            return Routes.login;
          }
          debugPrint('[SplashDebug] Router transient error -> stay: $e');
          return null;
        },
      );
      return redirect;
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
        path: Routes.forgotPassword,
        builder: (_, __) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: Routes.resetPassword,
        builder: (_, __) => const ResetPasswordScreen(),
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
        path: Routes.plannedRouteEditor,
        builder: (context, state) => PlannedRouteEditorScreen(
          routeId: state.uri.queryParameters['routeId'],
        ),
      ),
      GoRoute(
        path: Routes.alleycat,
        builder: (_, __) => const AlleyCatHomeScreen(),
      ),
      // ── Bottom Nav Shell ──────────────────────────────────
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: Routes.map,
            pageBuilder: (_, __) => const NoTransitionPage(child: MapScreen()),
          ),
          GoRoute(
            path: Routes.feed,
            pageBuilder: (_, __) => const NoTransitionPage(child: FeedScreen()),
          ),
          GoRoute(
            path: Routes.leaderboard,
            pageBuilder: (_, __) => const NoTransitionPage(child: LeaderboardScreen()),
          ),
          GoRoute(
            path: Routes.profile,
            pageBuilder: (_, __) => const NoTransitionPage(child: ProfileScreen()),
          ),
          GoRoute(
            path: Routes.settings,
            pageBuilder: (_, __) => const NoTransitionPage(child: SettingsScreen()),
          ),
        ],
      ),
    ],
  );
});
