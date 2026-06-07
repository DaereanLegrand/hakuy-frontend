import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../auth/providers/auth_provider.dart';
import 'debug_log_screen.dart';
import 'eula_screen.dart';
import 'privacy_policy_screen.dart';
import 'privacy_zones_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: SettingsScreen loaded');
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: SettingsScreen destroyed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;
    final themeState = ref.watch(themeProvider);

    final themePrefLabel = switch (themeState.userPreference) {
      JuegaThemeMode.auto  => 'Automático (día/noche)',
      JuegaThemeMode.light => 'Siempre Clásico',
      JuegaThemeMode.dark  => 'Siempre Oscuro',
      JuegaThemeMode.beast => 'Automático',
    };

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.lg - 4, AppSpacing.lg - 4, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ajustes', style: AppTypography.headlineLarge(colors.primary))
                  .animate().fadeIn(duration: 300.ms),
              const SizedBox(height: 28),

              _SectionHeader(label: 'Visual', colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(
                  label: 'Tema',
                  value: themePrefLabel,
                  icon: Icons.palette_outlined,
                  colors: colors,
                  onTap: () => ref.read(themeProvider.notifier).togglePreference(),
                ),
              ]).animate(delay: 50.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: 'Privacidad', colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: 'Rutas públicas por defecto', value: 'Desactivado',
                    icon: Icons.lock_outline, colors: colors, onTap: () {}),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: 'Difuminar tiempos', value: '±30 min',
                    icon: Icons.schedule_outlined, colors: colors, onTap: () {}),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: 'Zonas de privacidad', value: 'Gestionar',
                    icon: Icons.shield_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyZonesScreen())),
                ),
              ]).animate(delay: 100.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: 'Cuenta', colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: 'Equipo', value: 'Sin equipo',
                    icon: Icons.groups_outlined, colors: colors, onTap: () {}),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: 'Cerrar sesión', value: '',
                    icon: Icons.logout, colors: colors,
                    rowAccent: JuegaColors.error,
                    rowText: JuegaColors.error,
                    onTap: () async {
                  await ref.read(authProvider.notifier).signOut();
                  if (context.mounted) context.go('/login');
                }),
              ]).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: 'Legal', colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: 'Términos de uso', value: '',
                    icon: Icons.description_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const EulaScreen())),
                ),
                Divider(color: colors.border, height: 1),
                _SettingsRow(label: 'Política de privacidad', value: '',
                    icon: Icons.privacy_tip_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                ),
              ]).animate(delay: 175.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),

              _SectionHeader(label: 'Depuración', colors: colors),
              const SizedBox(height: AppSpacing.sm),
              _SettingsCard(colors: colors, children: [
                _SettingsRow(label: 'Registro de depuración', value: 'Ver',
                    icon: Icons.bug_report_outlined, colors: colors,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const DebugLogScreen())),
                ),
              ]).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: 40),

              Center(
                child: Text('Juega! v1.0.1 — Arequipa, Perú 🦅',
                    style: AppTypography.bodySmall(colors.textMuted)),
              ).animate(delay: 200.ms).fadeIn(),

              const SizedBox(height: AppSpacing.md + 4),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final JuegaColorScheme colors;
  const _SectionHeader({required this.label, required this.colors});

  @override
  Widget build(BuildContext context) => Text(
        label.toUpperCase(),
        style: AppTypography.labelSmall(colors.textMuted),
      );
}

class _SettingsCard extends StatelessWidget {
  final JuegaColorScheme colors;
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
  final JuegaColorScheme colors;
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
