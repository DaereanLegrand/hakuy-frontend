import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/services/supabase_config.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../../tracking/providers/recovery_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: SplashScreen loaded');
    _navigate();
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: SplashScreen destroyed');
    super.dispose();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 2200));
    if (!mounted) return;

    final user = SupabaseConfig.currentUser;
    if (user == null || user.emailConfirmedAt == null) {
      if (user != null) {
        await SupabaseConfig.client.auth.signOut();
      }
      if (!mounted) return;
      context.go(Routes.login);
      return;
    }

    try {
      final profile = await SupabaseConfig.client
          .from('profiles')
          .select('onboarding_complete')
          .eq('id', user.id)
          .single();
      if (!mounted) return;
      final done = (profile['onboarding_complete'] as bool?) ?? false;

      // Check for active ride via local SharedPreferences flag
      if (done) {
        final hasActive = await TrackingNotifier.hasActiveRide();
        if (hasActive && mounted) {
          ref.read(pendingRecoveryRideIdProvider.notifier).state = 'recovery';
        }
      }

      if (!mounted) return;
      context.go(done ? Routes.map : Routes.onboarding);
    } catch (_) {
      if (!mounted) return;
      context.go(Routes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final text   = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo mark — animated geometric diamond
            _LogoMark(color: accent)
                .animate()
                .scale(begin: const Offset(0.4, 0.4), duration: 800.ms, curve: Curves.easeOutBack)
                .fadeIn(duration: 600.ms),

            const SizedBox(height: 28),

            Text(
              AppConstants.appName,
              style: AppTypography.displayLarge(text),
            )
                .animate(delay: 400.ms)
                .slideY(begin: 0.3, duration: 600.ms, curve: Curves.easeOut)
                .fadeIn(duration: 500.ms),

            const SizedBox(height: 8),

            Text(
              AppConstants.appTagline,
              style: AppTypography.bodyMedium(
                isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted,
              ),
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

    // Outer diamond
    final outer = Path()
      ..moveTo(cx, 0)
      ..lineTo(size.width, cy)
      ..lineTo(cx, size.height)
      ..lineTo(0, cy)
      ..close();

    // Inner diamond (rotated 45°)
    final inner = Path()
      ..moveTo(cx, cy * 0.45)
      ..lineTo(cx * 1.55, cy)
      ..lineTo(cx, cy * 1.55)
      ..lineTo(cx * 0.45, cy)
      ..close();

    canvas.drawPath(outer, fillPaint);
    canvas.drawPath(outer, paint);
    canvas.drawPath(inner, paint..color = color.withValues(alpha: 0.6));

    // Center dot
    canvas.drawCircle(
      Offset(cx, cy),
      3,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_DiamondPainter old) => old.color != color;
}
