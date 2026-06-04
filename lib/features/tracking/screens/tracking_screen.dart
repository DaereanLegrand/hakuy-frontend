import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../../../shared/widgets/premium_card.dart';

// [TRACK-023] TrackingScreen — full-screen HUD showing altitude, elapsed timer, speedometer with shimmer, cockpit card (distance, slope, intensity meter), error banner with retry, and stop button.
class TrackingScreen extends ConsumerStatefulWidget {
  const TrackingScreen({super.key});

  @override
  ConsumerState<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends ConsumerState<TrackingScreen> {
  final _log = AppLogger('TrackingScreen');

  // [TRACK-024] initState — auto-starts tracking on first frame, guarded to prevent restart on back-nav (checks status != active).
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: TrackingScreen loaded');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(trackingProvider);
      if (state.status != TrackingStatus.active) {
        ref.read(trackingProvider.notifier).startTracking();
      }
    });
  }

  // [TRACK-025] _stop — stops tracking, then navigates to /ride-summary (if lastRide exists) or pops to map.
  Future<void> _stop() async {
    await ref.read(trackingProvider.notifier).stopTracking();
    if (!mounted) return;

    final state = ref.read(trackingProvider);

    if (state.error != null) {
      // Save failed — show error, let user retry
      return;
    }

    // Only navigate to summary if a ride was actually saved
    if (state.lastRide != null) {
      _log.info('Navigating to ride-summary');
      context.pushReplacement('/ride-summary');
    } else {
      _log.info('No lastRide, popping to map');
      context.pop();
    }
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: TrackingScreen destroyed');
    super.dispose();
  }

  // [TRACK-026] _retrySave — retries stopTracking after a previous error.
  void _retrySave() {
    ref.read(trackingProvider.notifier).stopTracking();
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
      body: Stack(
        children: [
          // ── Background Glow ──────────────────────────────
          if (isBeast)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      JuegaColors.beastAccent.withValues(alpha: 0.1),
                      JuegaColors.transparent,
                    ],
                    radius: 0.8,
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true))
               .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: 2.seconds),
            ),

          SafeArea(
            child: Column(
              children: [
                // ── Top HUD Bar ────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    children: [
                      _StatItemSmall(label: 'ALTITUD', value: '${state.currentAltitude.toStringAsFixed(0)}m', isDark: isDark, accent: accent),
                      const Spacer(),
                      PremiumCard(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        borderRadius: 12,
                        child: Text(
                          TrackingNotifier.formatDuration(state.elapsed),
                          style: AppTypography.hudMedium(text),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // ── Speed Display ─────────────────────────────
                Column(
                  children: [
                    Text(
                      state.currentSpeedKmh.toStringAsFixed(1),
                      style: AppTypography.hudLarge(
                        isBeast ? JuegaColors.beastAccent : accent,
                      ),
                    ).animate(key: ValueKey(state.currentSpeedKmh.toInt()))
                        .scale(begin: const Offset(0.9, 0.9), duration: 200.ms, curve: Curves.easeOutBack)
                        .shimmer(duration: 1.seconds, color: (isBeast ? JuegaColors.beastAccent : accent).withValues(alpha: 0.2)),
                    Text('KM/H', style: AppTypography.hudUnit(muted)),
                  ],
                ),

                const Spacer(),

                // ── Main Cockpit Card ─────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: PremiumCard(
                    padding: const EdgeInsets.all(24),
                    borderRadius: 32,
                    opacity: isBeast ? 0.15 : 0.05,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _StatBox(
                              label: 'DISTANCIA',
                              value: TrackingNotifier.formatDistance(state.distanceMeters),
                              accent: accent,
                              text: text,
                            ),
                            Container(width: 1, height: 40, color: muted.withValues(alpha: 0.2)),
                            _StatBox(
                              label: 'PENDIENTE',
                              value: '${state.currentSlopePct.toStringAsFixed(1)}%',
                              accent: accent,
                              text: text,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Intensity Meter
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('INTENSIDAD', style: AppTypography.labelSmall(muted)),
                                const Spacer(),
                                Text('${(state.currentIntensity * 100).toInt()}%', style: AppTypography.labelSmall(accent)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Stack(
                              children: [
                                Container(
                                  height: 8,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: muted.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                AnimatedContainer(
                                  duration: 600.ms,
                                  height: 8,
                                  width: MediaQuery.of(context).size.width * 0.7 * state.currentIntensity,
                                  decoration: BoxDecoration(
                                    color: accent,
                                    borderRadius: BorderRadius.circular(4),
                                    boxShadow: [
                                      BoxShadow(color: accent.withValues(alpha: 0.4), blurRadius: 8),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),

                const SizedBox(height: 48),

                // ── Error Banner ──────────────────────────────
                if (state.error != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        PremiumCard(
                          padding: const EdgeInsets.all(16),
                          borderRadius: 16,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.warning_amber_rounded, color: JuegaColors.warning, size: 20),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(state.error!, style: AppTypography.bodySmall(JuegaColors.warning)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: GestureDetector(
                                  onTap: _retrySave,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: JuegaColors.warning),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: Text('REINTENTAR',
                                        style: AppTypography.labelMedium(JuegaColors.warning)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),

                // ── Bottom Action ─────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
                  child: AnimatedOpacity(
                    opacity: state.saving ? 0.4 : 1.0,
                    duration: 400.ms,
                    child: GestureDetector(
                      onTap: state.saving ? null : _stop,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: state.saving ? JuegaColors.transparent : JuegaColors.error,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: JuegaColors.error, width: 2),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (state.saving) ...[
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: JuegaColors.error,
                                  ),
                                ).animate(onPlay: (c) => c.repeat())
                                  .rotate(duration: 1.seconds),
                                const SizedBox(width: 12),
                              ],
                              Text(
                                state.saving
                                    ? 'FINALIZANDO...'
                                    : 'FINALIZAR RUTA',
                                style: AppTypography.labelLarge(
                                  state.saving
                                      ? JuegaColors.error
                                      : JuegaColors.darkPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: 600.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItemSmall extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  final Color accent;

  const _StatItemSmall({required this.label, required this.value, required this.isDark, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelSmall(isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted)),
        Text(value, style: AppTypography.labelLarge(accent)),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;
  final Color text;

  const _StatBox({required this.label, required this.value, required this.accent, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTypography.headlineLarge(text)),
        const SizedBox(height: 4),
        Text(label, style: AppTypography.labelSmall(accent)),
      ],
    );
  }
}
