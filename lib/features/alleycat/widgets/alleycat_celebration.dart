import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../generated/l10n/app_localizations.dart';

/// [ALLC-FINISH] Full-screen confetti + "congrats on finishing" overlay shown
/// when a rider completes the rally. Replaces the misleading "event closed"
/// sheet state: an event is only closed when the window ends, not when the
/// rider finishes.
Future<void> showAlleyCatFinishCelebration(BuildContext context) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'AlleyCatFinish',
    barrierColor: Colors.black.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, __, ___) => const _AlleyCatFinishCelebration(),
    transitionBuilder: (_, anim, __, child) =>
        FadeTransition(opacity: anim, child: child),
  );
}

class _AlleyCatFinishCelebration extends StatefulWidget {
  const _AlleyCatFinishCelebration();

  @override
  State<_AlleyCatFinishCelebration> createState() =>
      _AlleyCatFinishCelebrationState();
}

class _AlleyCatFinishCelebrationState extends State<_AlleyCatFinishCelebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Particle> _particles;

  @override
  void initState() {
    super.initState();
    final rng = Random(20260912);
    _particles = List.generate(90, (_) => _Particle.random(rng));
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          Navigator.of(context).maybePop();
        }
      });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    return Material(
      color: Colors.transparent,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, __) => CustomPaint(
                painter: _ConfettiPainter(
                  progress: _controller.value,
                  particles: _particles,
                  colors: [
                    colors.accent,
                    colors.accentForeground,
                    colors.success,
                    colors.error,
                    HakuyColors.warning,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  border: Border.all(
                    color: colors.accent.withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.emoji_events,
                      size: 72,
                      color: colors.accent,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.alleycatFinishedTitle,
                      textAlign: TextAlign.center,
                      style: AppTypography.headlineMedium(colors.primary),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.alleycatFinishedMessage,
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMedium(colors.textMuted),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Particle {
  const _Particle({
    required this.x,
    required this.delay,
    required this.speed,
    required this.size,
    required this.rotation,
    required this.spin,
    required this.drift,
    required this.colorIndex,
  });

  final double x;
  final double delay;
  final double speed;
  final double size;
  final double rotation;
  final double spin;
  final double drift;
  final int colorIndex;

  factory _Particle.random(Random r) {
    return _Particle(
      x: r.nextDouble(),
      delay: r.nextDouble() * 0.4,
      speed: 0.7 + r.nextDouble() * 0.7,
      size: 6 + r.nextDouble() * 8,
      rotation: r.nextDouble() * 2 * pi,
      spin: (r.nextDouble() - 0.5) * 8,
      drift: r.nextDouble() * 2 * pi,
      colorIndex: r.nextInt(5),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.progress,
    required this.particles,
    required this.colors,
  });

  final double progress;
  final List<_Particle> particles;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final p in particles) {
      final span = 1 - p.delay;
      if (span <= 0) continue;
      final t = ((progress - p.delay) / span).clamp(0.0, 1.0) * p.speed;
      if (t <= 0) continue;
      final y = t * (size.height + 120) - 60;
      final x = (p.x * size.width) + sin(t * 6 * pi + p.drift) * 48;
      paint.color = colors[p.colorIndex % colors.length];
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.rotation + t * p.spin);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset.zero,
            width: p.size,
            height: p.size * 0.55,
          ),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
