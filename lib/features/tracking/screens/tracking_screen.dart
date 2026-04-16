import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../tracking/engine/tracking_engine.dart';

class TrackingScreen extends ConsumerStatefulWidget {
  const TrackingScreen({super.key});

  @override
  ConsumerState<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends ConsumerState<TrackingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(trackingProvider.notifier).startTracking();
    });
  }

  Future<void> _stop() async {
    await ref.read(trackingProvider.notifier).stopTracking();
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final state  = ref.watch(trackingProvider);
    final ext    = Theme.of(context).extension<JuegaThemeExtension>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBeast = ext.isBeastMode;

    final bg     = isBeast ? JuegaColors.beastBackground
        : isDark ? JuegaColors.darkBackground
        : JuegaColors.lightBackground;
    final accent = isBeast ? JuegaColors.beastAccent
        : isDark ? JuegaColors.darkAccentBright
        : JuegaColors.lightAccent;
    final text   = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  if (isBeast)
                    Text('⚡ BEAST MODE', style: AppTypography.labelLarge(accent))
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .fadeIn(duration: 400.ms)
                        .then()
                        .fadeOut(duration: 400.ms),
                  const Spacer(),
                  Text(
                    TrackingNotifier.formatDuration(state.elapsed),
                    style: AppTypography.hudMedium(text),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // ── Speed HUD ────────────────────────────────────
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.currentSpeedKmh.toStringAsFixed(1),
                  style: AppTypography.hudLarge(
                    isBeast ? JuegaColors.beastAccent : accent,
                  ),
                ).animate(key: ValueKey(state.currentSpeedKmh.toInt()))
                    .scale(begin: const Offset(0.95, 0.95), duration: 200.ms),

                Text('km/h', style: AppTypography.hudUnit(muted)),
                const SizedBox(height: 32),

                // ── Stats row ─────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _StatChip(
                      label: 'Distancia',
                      value: TrackingNotifier.formatDistance(state.distanceMeters),
                      isDark: isDark,
                      accent: accent,
                    ),
                    const SizedBox(width: 16),
                    _StatChip(
                      label: 'Pendiente',
                      value: '${state.currentSlopePct.toStringAsFixed(1)}%',
                      isDark: isDark,
                      accent: accent,
                    ),
                    const SizedBox(width: 16),
                    _StatChip(
                      label: 'Intensidad',
                      value: '${(state.currentIntensity * 100).toInt()}%',
                      isDark: isDark,
                      accent: accent,
                    ),
                  ],
                ),
              ],
            ),

            const Spacer(),

            // ── Intensity bar ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Intensidad', style: AppTypography.labelSmall(muted)),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      height: 6,
                      child: LinearProgressIndicator(
                        value: state.currentIntensity,
                        backgroundColor: muted.withValues(alpha: 0.2),
                        valueColor: AlwaysStoppedAnimation(accent),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            // ── Stop Button (only when 0 km/h) ────────────────
            AnimatedOpacity(
              opacity: state.isMoving ? 0.3 : 1.0,
              duration: const Duration(milliseconds: 400),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: state.isMoving ? null : _stop,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: JuegaColors.error,
                      side: const BorderSide(color: JuegaColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: Text(
                      state.isMoving
                          ? 'Detente para finalizar'
                          : 'Finalizar actividad',
                      style: AppTypography.labelLarge(JuegaColors.error),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  final Color accent;

  const _StatChip({
    required this.label,
    required this.value,
    required this.isDark,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final bg     = isDark ? JuegaColors.darkSurface   : JuegaColors.lightSurface;
    final border = isDark ? JuegaColors.darkBorder     : JuegaColors.lightBorder;
    final text   = isDark ? JuegaColors.darkPrimary    : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted  : JuegaColors.lightTextMuted;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          Text(value, style: AppTypography.headlineSmall(text)),
          const SizedBox(height: 2),
          Text(label, style: AppTypography.labelSmall(muted)),
        ],
      ),
    );
  }
}
