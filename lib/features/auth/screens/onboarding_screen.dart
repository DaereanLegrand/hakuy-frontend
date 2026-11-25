import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/app_logger.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../profile/providers/profile_provider.dart';
import '../../../core/constants/supabase_schema.dart';

// ── Onboarding Steps ──────────────────────────────────────────────────────────
List<_OnboardingStep> _buildSteps(AppLocalizations l10n) => [
  _OnboardingStep(
    emoji: '🚴',
    title: l10n.onboardingStep1Title,
    description: l10n.onboardingStep1Desc,
    options: [l10n.activityCyclist, l10n.activityRunner, l10n.activityBoth],
    field: SupabaseSchema.colActivityType,
  ),
  _OnboardingStep(
    emoji: '🎨',
    title: l10n.onboardingStep2Title,
    description: l10n.onboardingStep2Desc,
    options: [l10n.themeAuto, l10n.themeLight, l10n.themeDark],
    field: SupabaseSchema.colThemePreference,
  ),
  _OnboardingStep(
    emoji: '🔒',
    title: l10n.onboardingStep3Title,
    description: l10n.onboardingStep3Desc,
    options: [l10n.privacyOnlyMe, l10n.privacyFriends, l10n.privacyPublicByDefault],
    field: 'privacy_default',
  ),
  _OnboardingStep(
    emoji: '⏱️',
    title: l10n.onboardingStep4Title,
    description: l10n.onboardingStep4Desc,
    options: [l10n.obfuscation15min, l10n.obfuscation30min, l10n.obfuscation1hour],
    field: 'time_obfuscation',
  ),
];

class _OnboardingStep {
  final String emoji;
  final String title;
  final String description;
  final List<String> options;
  final String field;
  const _OnboardingStep({
    required this.emoji,
    required this.title,
    required this.description,
    required this.options,
    required this.field,
  });
}

// ── Screen ─────────────────────────────────────────────────────────────────────
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _log = AppLogger('OnboardingScreen');
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final Map<String, int> _answers = {};
  bool _saving = false;

  List<_OnboardingStep> get _steps => _buildSteps(AppLocalizations.of(context));

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _select(String field, int index) {
    setState(() => _answers[field] = index);
    if (field == SupabaseSchema.colThemePreference) {
      const modes = [HakuyThemeMode.auto, HakuyThemeMode.light, HakuyThemeMode.dark];
      ref.read(themeProvider.notifier).setPreference(modes[index]);
    }
  }

  void _next() {
    if (_currentPage < _steps.length - 1) {
      _pageController.nextPage(
        duration: AppDurations.normal + 100.ms,
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    const activityMap = ['bike', 'run', 'both'];
    const themeMap = ['auto', 'light', 'dark'];
    const privacyMap = [
      SupabaseSchema.visibilityOnlyMe,
      SupabaseSchema.visibilityFriends,
      SupabaseSchema.visibilityPublic,
    ];
    const obfuscationMap = [15, 30, 60];

    final updates = <String, dynamic>{
      SupabaseSchema.colActivityType: activityMap[_answers['activity_type'] ?? 0],
      SupabaseSchema.colThemePreference: themeMap[_answers['theme_preference'] ?? 0],
      SupabaseSchema.colDefaultVisibility: privacyMap[_answers['privacy_default'] ?? 0],
      SupabaseSchema.colTimeObfuscationMinutes: obfuscationMap[_answers['time_obfuscation'] ?? 1],
      SupabaseSchema.colOnboardingComplete: true,
    };

    setState(() => _saving = true);
    _log.info('Saving onboarding: activity=${updates[SupabaseSchema.colActivityType]} theme=${updates[SupabaseSchema.colThemePreference]}');

    try {
      await ref.read(profileProvider.future);
    } catch (e, st) {
      _log.error('Profile provider future failed', e, st);
      if (mounted) {
        setState(() => _saving = false);
        _showSaveError();
      }
      return;
    }

    final success = await ref.read(profileProvider.notifier).updateProfile(updates);

    if (!mounted) return;
    setState(() => _saving = false);

    if (success) {
      _log.info('Onboarding complete — navigating to map');
      context.go(Routes.map);
    } else {
      _log.warn('Onboarding save returned false');
      _showSaveError();
    }
  }

  void _showSaveError() {
    final l10n = AppLocalizations.of(context);
    _log.error('Onboarding save failed');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.onboardingSaveError)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final bg     = colors.background;
    final accent = colors.accent;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Progress ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg + 4, vertical: AppSpacing.lg - 4),
              child: Row(
                children: List.generate(_steps.length, (i) {
                  final active = i <= _currentPage;
                  return Expanded(
                    child: AnimatedContainer(
                      duration: AppDurations.normal,
                      height: 3,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: active ? accent : accent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // ── Pages ─────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _steps.length,
                itemBuilder: (context, i) {
                  final step = _steps[i];
                  return _OnboardingPage(
                    step: step,
                    selectedIndex: _answers[step.field],
                    onSelect: (idx) => _select(step.field, idx),
                    colors: colors,
                    accent: accent,
                  );
                },
              ),
            ),

            // ── CTA Button ────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg + 4, 0, AppSpacing.lg + 4, AppSpacing.xl),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _answers[_steps[_currentPage].field] != null && !_saving
                      ? _next
                      : null,
                  child: _saving && _currentPage == _steps.length - 1
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          _currentPage < _steps.length - 1
                              ? AppLocalizations.of(context).next
                              : AppLocalizations.of(context).startPlaying,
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

class _OnboardingPage extends StatelessWidget {
  final _OnboardingStep step;
  final int? selectedIndex;
  final void Function(int) onSelect;
  final HakuyColorScheme colors;
  final Color accent;

  const _OnboardingPage({
    required this.step,
    required this.selectedIndex,
    required this.onSelect,
    required this.colors,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final text  = colors.primary;
    final muted = colors.textMuted;
    final surface = colors.surface;
    final border  = colors.border;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg + 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text(step.emoji, style: const TextStyle(fontSize: 52))
              .animate().scale(begin: const Offset(0.5, 0.5), duration: AppDurations.slow, curve: Curves.easeOut),
          const SizedBox(height: AppSpacing.lg),
          Text(step.title, style: AppTypography.headlineLarge(text))
              .animate(delay: 100.ms).fadeIn().slideX(begin: -0.05),
          const SizedBox(height: AppSpacing.sm),
          Text(step.description, style: AppTypography.bodyMedium(muted))
              .animate(delay: 150.ms).fadeIn(),
          const SizedBox(height: AppSpacing.xl + 8),

          // ── Options ──────────────────────────────────────
          ...List.generate(step.options.length, (i) {
            final selected = selectedIndex == i;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
              child: GestureDetector(
                onTap: () => onSelect(i),
                child: AnimatedContainer(
                  duration: AppDurations.fast + 50.ms,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4, vertical: AppSpacing.lg - 6),
                  decoration: BoxDecoration(
                    color: selected ? accent.withValues(alpha: 0.12) : surface,
                    borderRadius: BorderRadius.circular(AppRadius.md + 2),
                    border: Border.all(
                      color: selected ? accent : border,
                      width: selected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          step.options[i],
                          style: AppTypography.labelLarge(
                            selected ? accent : text,
                          ),
                        ),
                      ),
                      AnimatedOpacity(
                        opacity: selected ? 1 : 0,
                        duration: AppDurations.fast + 50.ms,
                        child: Icon(Icons.check_circle, color: accent, size: AppIconSizes.md),
                      ),
                    ],
                  ),
                ),
              ).animate(delay: Duration(milliseconds: 200 + i * 80)).fadeIn().slideX(begin: 0.05),
            );
          }),
        ],
      ),
    );
  }
}
