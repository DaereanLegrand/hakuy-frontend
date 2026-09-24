import 'package:flutter/foundation.dart' show debugPrint;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../core/utils/auth_check.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/services/tracking_secure_store.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../../tracking/providers/recovery_provider.dart';
import '../../../core/constants/supabase_schema.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _navigate() async {
    debugPrint('[SplashDebug] _navigate started');
    await Future.delayed(AppDurations.splash);
    debugPrint('[SplashDebug] splash delay done, mounted=$mounted');
    if (!mounted) return;

    final supabaseUrl = SupabaseConfig.effectiveUrl;
    final hasAnonKey = SupabaseConfig.supabaseAnonKey.isNotEmpty;
    debugPrint('[SplashDebug] effectiveUrl=$supabaseUrl hasAnonKey=$hasAnonKey');

    User? user;
    try {
      user = SupabaseConfig.currentUser;
      debugPrint('[SplashDebug] currentUser=${user?.id} email=${user?.email} confirmedAt=${user?.emailConfirmedAt}');
    } catch (e, st) {
      debugPrint('[SplashDebug] currentUser threw: $e\n$st');
    }

    final authenticated = isUserAuthenticated(user);
    debugPrint('[SplashDebug] isUserAuthenticated=$authenticated');

    if (!authenticated) {
      if (user != null) {
        debugPrint('[SplashDebug] calling signOut...');
        try {
          await SupabaseConfig.client.auth.signOut();
          debugPrint('[SplashDebug] signOut succeeded');
        } catch (e, st) {
          debugPrint('[SplashDebug] signOut threw: $e\n$st');
        }
      }
      if (!mounted) return;
      debugPrint('[SplashDebug] navigating to /login (not authenticated)');
      context.go(Routes.login);
      return;
    }

    if (user == null) {
      debugPrint('[SplashDebug] user is null, navigating to /login');
      if (!mounted) return;
      context.go(Routes.login);
      return;
    }

    debugPrint('[SplashDebug] fetching profile for user ${user.id}');
    bool done;
    try {
      final profile = await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .select(SupabaseSchema.colOnboardingComplete)
          .eq(SupabaseSchema.colId, user.id)
          .single()
          .timeout(const Duration(seconds: 10));
      debugPrint('[SplashDebug] profile fetched: $profile');
      done = (profile[SupabaseSchema.colOnboardingComplete] as bool?) ?? false;
      debugPrint('[SplashDebug] onboarding_complete=$done');
    } catch (e, st) {
      // [AUTH-012] A failed profile query is a stale/unusable session — clear it
      // and send the user to login. Never fall back to onboarding.
      debugPrint('[SplashDebug] profile query failed: $e\n$st');
      await _clearSessionAndGoToLogin();
      return;
    }

    if (!mounted) return;

    try {
      if (done) {
        debugPrint('[SplashDebug] checking for active ride...');
        final hasActive = await TrackingNotifier.hasActiveRide();
        debugPrint('[SplashDebug] hasActiveRide=$hasActive');
        if (hasActive) {
          // [TRACK-031] Offer recovery only to the account that owns the run.
          final owner = await TrackingSecureStore.readOwnerId();
          if (owner == user.id) {
            // [TRACK-030] Differentiate paused vs active for recovery UX
            final wasPaused = await TrackingSecureStore.wasPaused();
            ref.read(pendingRecoveryRideIdProvider.notifier).state =
                wasPaused ? 'recovery_paused' : 'recovery';
          } else {
            debugPrint('[SplashDebug] stale recovery owner=$owner != user=${user.id} — clearing');
            await TrackingSecureStore.clearAll();
            await TrackingPointStore.clearPoints();
          }
        }
      }
    } catch (e, st) {
      debugPrint('[SplashDebug] recovery check failed: $e\n$st');
      await _clearSessionAndGoToLogin();
      return;
    }

    if (!mounted) return;
    final route = done ? Routes.map : Routes.onboarding;
    debugPrint('[SplashDebug] navigating to $route');
    context.go(route);
  }

  Future<void> _clearSessionAndGoToLogin() async {
    try {
      await SupabaseConfig.client.auth.signOut();
    } catch (e, st) {
      debugPrint('[SplashDebug] signOut threw: $e\n$st');
    }
    if (!mounted) return;
    debugPrint('[SplashDebug] navigating to /login (session cleared)');
    context.go(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LogoMark(color: colors.accent)
                .animate()
                .scale(begin: const Offset(0.4, 0.4), duration: AppDurations.slow + 300.ms, curve: Curves.easeOutBack)
                .fadeIn(duration: AppDurations.slow + 100.ms),

            const SizedBox(height: 28),

            Text(
              AppConstants.appName,
              style: AppTypography.displayLarge(colors.primary),
            )
                .animate(delay: 400.ms)
                .slideY(begin: 0.3, duration: AppDurations.slow + 100.ms, curve: Curves.easeOut)
                .fadeIn(duration: 500.ms),

            const SizedBox(height: 8),

            Text(
              AppLocalizations.of(context).appTagline,
              style: AppTypography.bodyMedium(colors.textMuted),
            )
                .animate(delay: 700.ms)
                .fadeIn(duration: 500.ms),
          ],
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  final Color color;
  const _LogoMark({required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 80,
      child: CustomPaint(painter: _DiamondPainter(color: color)),
    );
  }
}

class _DiamondPainter extends CustomPainter {
  final Color color;
  _DiamondPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;

    final outer = Path()
      ..moveTo(cx, 0)
      ..lineTo(size.width, cy)
      ..lineTo(cx, size.height)
      ..lineTo(0, cy)
      ..close();

    final inner = Path()
      ..moveTo(cx, cy * 0.45)
      ..lineTo(cx * 1.55, cy)
      ..lineTo(cx, cy * 1.55)
      ..lineTo(cx * 0.45, cy)
      ..close();

    canvas.drawPath(outer, fillPaint);
    canvas.drawPath(outer, paint);
    canvas.drawPath(inner, paint..color = color.withValues(alpha: 0.6));

    canvas.drawCircle(
      Offset(cx, cy),
      3,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_DiamondPainter old) => old.color != color;
}
