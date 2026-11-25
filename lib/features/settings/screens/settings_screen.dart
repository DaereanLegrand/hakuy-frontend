import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/supabase_schema.dart';
import '../../auth/providers/auth_provider.dart';
import '../../map/tail/trail_style.dart';
import '../../profile/providers/profile_provider.dart';
import '../../../core/services/billing_service.dart';
import '../providers/tail_style_provider.dart';
import 'debug_log_screen.dart';
import 'eula_screen.dart';
import 'privacy_policy_screen.dart';
import 'privacy_zones_screen.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _log = AppLogger('SettingsScreen');

  @override
  void initState() {
    super.initState();
    _log.info('loaded');
  }

  @override
  void dispose() {
    _log.info('destroyed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final themeAsync = ref.watch(themeProvider);
    final tailAsync = ref.watch(tailStyleProvider);
    final ownsPack = ref.watch(tailPackOwnedProvider).asData?.value ?? false;
    final l10n = AppLocalizations.of(context);

    final themePrefLabel = switch (themeAsync.whenOrNull(data: (t) => t.userPreference) ?? HakuyThemeMode.auto) {
      HakuyThemeMode.auto  => l10n.themeAuto,
      HakuyThemeMode.light => l10n.themeLightShort,
      HakuyThemeMode.dark  => l10n.themeDarkShort,
      HakuyThemeMode.beast => l10n.themeAutoShort,
    };

    final profileAsync = ref.watch(profileProvider);
    final privacyDefault = profileAsync.whenOrNull(
      data: (p) => p.profile.defaultVisibility,
    ) ?? 'only_me';

    final privacyLabel = switch (privacyDefault) {
      'only_me' => l10n.privacyOnlyMe,
      'friends' => l10n.privacyFriends,
      'public'  => l10n.privacyPublicByDefault,
      _         => l10n.privacyOnlyMe,
    };

    // [WS3] Profile visibility controls whether the display name + avatar are
    // readable by others at all (public) or stored E2EE (only_me/friends).
    final profileVisibility = profileAsync.whenOrNull(
      data: (p) => p.profile.profileVisibility,
    ) ?? 'only_me';
    final profileVisibilityLabel = switch (profileVisibility) {
      'public'  => l10n.privacyPublicByDefault,
      'friends' => l10n.privacyFriends,
      _         => l10n.privacyOnlyMe,
    };
    final handle = profileAsync.whenOrNull(data: (p) => p.profile.handle) ?? '';

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.lg - 4, AppSpacing.lg - 4, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.settingsTitle, style: AppTypography.headlineLarge(colors.primary))
                  .animate().fadeIn(duration: 300.ms),
              const SizedBox(height: 28),

              _SectionHeader(label: l10n.sectionVisual, colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(
                  label: l10n.themeSetting,
                  value: themePrefLabel,
                  icon: Icons.palette_outlined,
                  colors: colors,
                  onTap: () => ref.read(themeProvider.notifier).togglePreference(),
                ),
                Divider(color: colors.border, height: 1),
                _SettingsRow(
                  label: l10n.trailStyleSetting,
                  value: _tailStyleLabel(
                    tailAsync.asData?.value ?? TrailStyle.fire, l10n),
                  icon: Icons.gesture,
                  colors: colors,
                  onTap: () => _openTailStyleSheet(ownsPack),
                ),
              ]).animate(delay: 50.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: l10n.sectionPrivacy, colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                if (handle.isNotEmpty) ...[
                  _SettingsRow(label: l10n.handleLabel, value: '@$handle',
                      icon: Icons.alternate_email, colors: colors, onTap: () {}),
                  Divider(color: colors.border, height: 1),
                ],
                _SettingsRow(label: l10n.profileVisibility, value: profileVisibilityLabel,
                    icon: Icons.visibility_outlined, colors: colors, onTap: () {
                  final next = switch (profileVisibility) {
                    'only_me' => 'friends',
                    'friends' => 'public',
                    _         => 'only_me',
                  };
                  ref.read(profileProvider.notifier)
                      .updateProfile({SupabaseSchema.colProfileVisibility: next});
                }),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: l10n.publicRoutesDefault, value: privacyLabel,
                    icon: Icons.lock_outline, colors: colors, onTap: () {
                  final next = switch (privacyDefault) {
                    'only_me' => 'friends',
                    'friends' => 'public',
                    _         => 'only_me',
                  };
                  ref.read(profileProvider.notifier)
                      .updateProfile({SupabaseSchema.colDefaultVisibility: next});
                }),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: l10n.timeObfuscation,
                    value: switch (profileAsync.whenOrNull(data: (p) => p.profile.timeObfuscationMinutes)) {
                      15 => l10n.obfuscation15min,
                      30 => l10n.obfuscation30min,
                      60 => l10n.obfuscation1hour,
                      _  => l10n.obfuscation30min,
                    },
                    icon: Icons.schedule_outlined, colors: colors, onTap: () {
                  final current = profileAsync.whenOrNull(data: (p) => p.profile.timeObfuscationMinutes) ?? 30;
                  final next = switch (current) {
                    15 => 30,
                    30 => 60,
                    _  => 15,
                  };
                  ref.read(profileProvider.notifier)
                      .updateProfile({SupabaseSchema.colTimeObfuscationMinutes: next});
                }),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: l10n.privacyZones, value: l10n.manage,
                    icon: Icons.shield_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyZonesScreen())),
                ),
              ]).animate(delay: 100.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: l10n.sectionAccount, colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: l10n.team, value: l10n.noTeam,
                    icon: Icons.groups_outlined, colors: colors, onTap: () {}),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: l10n.signOut, value: '',
                    icon: Icons.logout, colors: colors,
                    rowAccent: HakuyColors.error,
                    rowText: HakuyColors.error,
                    onTap: () async {
                  await ref.read(authProvider.notifier).signOut();
                  if (context.mounted) context.go('/login');
                }),
              ]).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: l10n.sectionLegal, colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: l10n.termsOfUse, value: '',
                    icon: Icons.description_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const EulaScreen())),
                ),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: l10n.privacyPolicy, value: '',
                    icon: Icons.privacy_tip_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                ),
              ]).animate(delay: 175.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: l10n.sectionDebug, colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: l10n.debugLog, value: l10n.view,
                    icon: Icons.bug_report_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const DebugLogScreen())),
                ),
              ]).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: 40),

              Center(
                child: Text(l10n.versionFooter(AppConstants.appVersion),
                    style: AppTypography.bodySmall(colors.textMuted)),
              ).animate(delay: 200.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),
            ],
          ),
        ),
      ),
    );
  }

  // ── Cosmetic tail style ────────────────────────────────────────────────────
  String _tailStyleLabel(TrailStyle style, AppLocalizations l10n) => switch (style) {
        TrailStyle.fire => l10n.trailStyleFire,
        TrailStyle.saber => l10n.trailStyleSaber,
        TrailStyle.pulse => l10n.trailStylePulse,
      };

  void _openTailStyleSheet(bool ownsPack) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.hakuyColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => _TailStyleSheet(ownsPack: ownsPack),
    );
  }
}

/// Bottom sheet listing the three tail styles. Premium styles show a lock and
/// the purchase CTA until [tailPackOwnedProvider] is true. Purchase and restore
/// go through [billingServiceProvider]; neither runs in stub mode.
class _TailStyleSheet extends ConsumerStatefulWidget {
  const _TailStyleSheet({required this.ownsPack});

  final bool ownsPack;

  @override
  ConsumerState<_TailStyleSheet> createState() => _TailStyleSheetState();
}

class _TailStyleSheetState extends ConsumerState<_TailStyleSheet> {
  bool _busy = false;

  Future<void> _buy() async {
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(billingServiceProvider).purchase();
      ref.invalidate(tailPackOwnedProvider);
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.tailPackLocked)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    setState(() => _busy = true);
    try {
      await ref.read(billingServiceProvider).restore();
      ref.invalidate(tailPackOwnedProvider);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(tailStyleProvider).asData?.value ?? TrailStyle.fire;
    final owns = ref.watch(tailPackOwnedProvider).asData?.value ?? widget.ownsPack;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.trailStyleSetting, style: AppTypography.headlineSmall(colors.primary)),
            const SizedBox(height: AppSpacing.md),
            for (final style in TrailStyle.values)
              _TailStyleOption(
                style: style,
                label: switch (style) {
                  TrailStyle.fire => l10n.trailStyleFire,
                  TrailStyle.saber => l10n.trailStyleSaber,
                  TrailStyle.pulse => l10n.trailStylePulse,
                },
                selected: style == selected,
                locked: !isTailStyleUnlocked(style, ownsPack: owns),
                colors: colors,
                onTap: () {
                  if (isTailStyleUnlocked(style, ownsPack: owns)) {
                    ref.read(tailStyleProvider.notifier).select(style);
                  }
                },
              ),
            if (!owns) ...[
              const SizedBox(height: AppSpacing.md),
              Text(l10n.tailPackLocked, style: AppTypography.bodySmall(colors.textMuted)),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _busy ? null : _buy,
                  child: Text(l10n.tailPackUnlock),
                ),
              ),
            ] else ...[
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(Icons.check_circle_outline, size: AppIconSizes.sm, color: colors.accent),
                  const SizedBox(width: AppSpacing.xs),
                  Text(l10n.tailPackOwned, style: AppTypography.bodySmall(colors.textMuted)),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.xs),
            TextButton(
              onPressed: _busy ? null : _restore,
              child: Text(l10n.restorePurchases),
            ),
          ],
        ),
      ),
    );
  }
}

class _TailStyleOption extends StatelessWidget {
  const _TailStyleOption({
    required this.style,
    required this.label,
    required this.selected,
    required this.locked,
    required this.colors,
    required this.onTap,
  });

  final TrailStyle style;
  final String label;
  final bool selected;
  final bool locked;
  final HakuyColorScheme colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.xs),
        child: Row(
          children: [
            Icon(
              switch (style) {
                TrailStyle.fire => Icons.local_fire_department_outlined,
                TrailStyle.saber => Icons.bolt_outlined,
                TrailStyle.pulse => Icons.graphic_eq,
              },
              color: locked ? colors.textMuted : colors.accent,
              size: AppIconSizes.md,
            ),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: AppTypography.bodyMedium(colors.primary))),
            if (locked)
              Icon(Icons.lock_outline, size: AppIconSizes.sm, color: colors.textMuted)
            else if (selected)
              Icon(Icons.check, size: AppIconSizes.sm, color: colors.accent),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final HakuyColorScheme colors;
  const _SectionHeader({required this.label, required this.colors});

  @override
  Widget build(BuildContext context) => Text(
        label.toUpperCase(),
        style: AppTypography.labelSmall(colors.textMuted),
      );
}

class _SettingsCard extends StatelessWidget {
  final HakuyColorScheme colors;
  final List<Widget> children;

  const _SettingsCard({
    required this.colors,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: colors.border),
        ),
        child: Column(children: children),
      );
}

class _SettingsRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final HakuyColorScheme colors;
  final VoidCallback onTap;
  final Color? rowAccent;
  final Color? rowText;

  const _SettingsRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.colors,
    required this.onTap,
    this.rowAccent,
    this.rowText,
  });

  @override
  Widget build(BuildContext context) {
    final accent = rowAccent ?? colors.accent;
    final text = rowText ?? colors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
        child: Row(
          children: [
            Icon(icon, color: accent, size: AppIconSizes.md),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: AppTypography.bodyMedium(text))),
            if (value.isNotEmpty)
              Text(value, style: AppTypography.labelMedium(colors.textMuted)),
            const SizedBox(width: AppSpacing.xs),
            if (value.isNotEmpty)
              Icon(Icons.chevron_right, color: colors.textMuted, size: AppIconSizes.xs + 6),
          ],
        ),
      ),
    );
  }
}
