import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme_extension.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../alleycat/providers/alleycat_run_provider.dart';

// [TRACK-023]
class TrackingScreen extends ConsumerStatefulWidget {
  const TrackingScreen({super.key});

  @override
  ConsumerState<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends ConsumerState<TrackingScreen> {
  final _log = AppLogger('TrackingScreen');
  bool _isStopping = false;

  @override
  void initState() {
    super.initState();
    _log.info('loaded');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final trackingState = ref.read(trackingProvider);
      if (trackingState.whenOrNull(data: (s) => s.status == TrackingStatus.idle) ?? false) {
        ref.read(trackingProvider.notifier).startTracking();
      }
    });
  }

  // [TRACK-025]
  Future<void> _stop() async {
    // [ALLC-ABANDON] This route view is shared with AlleyCat. Finishing here
    // while a rally is running means quitting the race, so warn first and
    // abandon (the recorded ride is deleted; visited stations are kept).
    final run = ref.read(alleycatRunProvider);
    if (run != null && !run.finished && !run.abandoned) {
      final l10n = AppLocalizations.of(context);
      final confirmed = await HakuyAlertDialog.show(
        context,
        title: l10n.alleycatFinishRouteTitle,
        message: l10n.alleycatFinishRouteMessage,
        confirmText: l10n.alleycatAbandonConfirm,
        cancelText: l10n.cancel,
        isDestructive: true,
      );
      if (confirmed != true || !mounted) return;
      setState(() => _isStopping = true);
      final ok = await ref.read(alleycatRunProvider.notifier).abandon();
      if (!ok) {
        if (mounted) {
          setState(() => _isStopping = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.alleycatAbandonFailed)),
          );
        }
        return;
      }
      await ref.read(trackingProvider.notifier).stopTracking();
      ref.read(trackingProvider.notifier).discardRide();
      if (!mounted) return;
      setState(() => _isStopping = false);
      context.pop();
      return;
    }

    setState(() => _isStopping = true);
    await ref.read(trackingProvider.notifier).stopTracking();
    if (!mounted) return;

    ref.read(trackingProvider).when(
      data: (state) {
        if (state.lastRide != null) {
          _log.info('Navigating to ride-summary');
          context.pushReplacement('/ride-summary');
        } else {
          _log.info('No lastRide, popping to map');
          context.pop();
        }
      },
      error: (_, __) => null,
      loading: () => null,
    );
  }

  @override
  void dispose() {
    _log.info('destroyed');
    super.dispose();
  }

  // [TRACK-026]
  void _retrySave() {
    ref.read(trackingProvider.notifier).stopTracking();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final trackingAsync = ref.watch(trackingProvider);
    final state = trackingAsync.whenOrNull(data: (s) => s);
    final ext    = Theme.of(context).extension<HakuyThemeExtension>()!;
    final isBeast = ext.isBeastMode;

    final bg     = isBeast ? HakuyColors.beastBackground : colors.background;
    final accent = isBeast ? HakuyColors.beastAccent : colors.accent;
    final muted  = colors.textMuted;
    final l10n   = AppLocalizations.of(context);



    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          if (isBeast)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      HakuyColors.beastAccent.withValues(alpha: 0.1),
                      Colors.transparent,
                    ],
                    radius: 0.8,
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true))
               .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: AppDurations.shimmer),
            ),

          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                  child: Row(
                    children: [
                      _StatItemSmall(label: l10n.altitude, value: '${(state?.currentAltitude ?? 0).toStringAsFixed(0)}m', accent: accent, muted: muted),
                      const Spacer(),
                      PremiumCard(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                        borderRadius: AppRadius.md,
                        child: Text(
                          TrackingNotifier.formatDuration(state?.elapsed ?? Duration.zero),
                          style: AppTypography.hudMedium(colors.primary),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                Column(
                  children: [
                    Text(
                      (state?.currentSpeedKmh ?? 0).toStringAsFixed(1),
                      style: AppTypography.hudLarge(
                        isBeast ? HakuyColors.beastAccent : accent,
                      ),
                    ).animate(key: ValueKey((state?.currentSpeedKmh ?? 0).toInt()))
                        .scale(begin: const Offset(0.9, 0.9), duration: AppDurations.buttonPress, curve: Curves.easeOutBack)
                        .shimmer(duration: AppDurations.fast + 850.ms, color: (isBeast ? HakuyColors.beastAccent : accent).withValues(alpha: 0.2)),
                    Text(l10n.speedUnit, style: AppTypography.hudUnit(muted)),
                  ],
                ),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
                  child: PremiumCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    borderRadius: 32,
                    opacity: isBeast ? 0.15 : 0.05,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _StatBox(
                              label: l10n.distance,
                              value: TrackingNotifier.formatDistance(state?.distanceMeters ?? 0),
                              accent: accent,
                              text: colors.primary,
                            ),
                            Container(width: 1, height: 40, color: muted.withValues(alpha: 0.2)),
                            _StatBox(
                              label: l10n.slope,
                              value: '${(state?.currentSlopePct ?? 0).toStringAsFixed(1)}%',
                              accent: accent,
                              text: colors.primary,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(l10n.intensity, style: AppTypography.labelSmall(muted)),
                                const Spacer(),
                                Text('${((state?.currentIntensity ?? 0) * 100).toInt()}%', style: AppTypography.labelSmall(accent)),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm + 4),
                            Stack(
                              children: [
                                Container(
                                  height: 8,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: muted.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(AppRadius.xs),
                                  ),
                                ),
                                AnimatedContainer(
                                  duration: AppDurations.slow + 100.ms,
                                  height: 8,
                                  width: MediaQuery.of(context).size.width * 0.7 * (state?.currentIntensity ?? 0),
                                  decoration: BoxDecoration(
                                    color: accent,
                                    borderRadius: BorderRadius.circular(AppRadius.xs),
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

                if (trackingAsync.error != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        PremiumCard(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          borderRadius: AppRadius.card,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.warning_amber_rounded, color: HakuyColors.warning, size: 20),
                                  const SizedBox(width: AppSpacing.sm + 4),
                                  Expanded(
                                    child: Text(trackingAsync.error!.toAppError().message, style: AppTypography.bodySmall(HakuyColors.warning)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm + 4),
                              SizedBox(
                                width: double.infinity,
                                child: GestureDetector(
                                  onTap: _retrySave,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 4),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: HakuyColors.warning),
                                      borderRadius: BorderRadius.circular(AppRadius.md),
                                    ),
                                    child: Center(
                                      child: Text(l10n.retryLabel,
                                        style: AppTypography.labelMedium(HakuyColors.warning)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                    ),
                  ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
                  child: GestureDetector(
                    onTap: _isStopping ? null : _stop,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md + 4),
                      decoration: BoxDecoration(
                        color: HakuyColors.error,
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        border: Border.all(color: HakuyColors.error, width: 2),
                      ),
                      child: Center(
                        child: _isStopping
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: HakuyColors.darkPrimary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Text(
                                    l10n.finishing,
                                    style: AppTypography.labelLarge(HakuyColors.darkPrimary),
                                  ),
                                ],
                              )
                            : Text(
                                l10n.finishRoute,
                                style: AppTypography.labelLarge(HakuyColors.darkPrimary),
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
  final Color accent;
  final Color muted;

  const _StatItemSmall({required this.label, required this.value, required this.accent, required this.muted});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelSmall(muted)),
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
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTypography.labelSmall(accent)),
      ],
    );
  }
}
