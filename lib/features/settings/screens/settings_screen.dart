import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
    final isDark  = Theme.of(context).brightness == Brightness.dark;
    final bg      = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text    = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted   = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent  = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final surface = isDark ? JuegaColors.darkSurface     : JuegaColors.lightSurface;
    final border  = isDark ? JuegaColors.darkBorder      : JuegaColors.lightBorder;

    final themeState = ref.watch(themeProvider);

    final themePrefLabel = switch (themeState.userPreference) {
      JuegaThemeMode.auto  => 'Automático (día/noche)',
      JuegaThemeMode.light => 'Siempre Clásico',
      JuegaThemeMode.dark  => 'Siempre Oscuro',
      JuegaThemeMode.beast => 'Automático',
    };

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ajustes', style: AppTypography.headlineLarge(text))
                  .animate().fadeIn(duration: 300.ms),
              const SizedBox(height: 28),

              // ── Visual ─────────────────────────────────────
              _SectionHeader(label: 'Visual', muted: muted),
              const SizedBox(height: 8),
              _SettingsCard(
                isDark: isDark,
                surface: surface,
                border: border,
                children: [
                  _SettingsRow(
                    label: 'Tema',
                    value: themePrefLabel,
                    icon: Icons.palette_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () => ref.read(themeProvider.notifier).togglePreference(),
                  ),
                ],
              ).animate(delay: 50.ms).fadeIn(),

              const SizedBox(height: 20),

              // ── Privacidad ─────────────────────────────────
              _SectionHeader(label: 'Privacidad', muted: muted),
              const SizedBox(height: 8),
              _SettingsCard(
                isDark: isDark,
                surface: surface,
                border: border,
                children: [
                  _SettingsRow(
                    label: 'Rutas públicas por defecto',
                    value: 'Desactivado',
                    icon: Icons.lock_outline,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () {},
                  ),
                  Divider(color: border, height: 1),
                  _SettingsRow(
                    label: 'Difuminar tiempos',
                    value: '±30 min',
                    icon: Icons.schedule_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () {},
                  ),
                  Divider(color: border, height: 1),
                  _SettingsRow(
                    label: 'Zonas de privacidad',
                    value: 'Gestionar',
                    icon: Icons.shield_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyZonesScreen()),
                    ),
                  ),
                ],
              ).animate(delay: 100.ms).fadeIn(),

              const SizedBox(height: 20),

              // ── Cuenta ─────────────────────────────────────
              _SectionHeader(label: 'Cuenta', muted: muted),
              const SizedBox(height: 8),
              _SettingsCard(
                isDark: isDark,
                surface: surface,
                border: border,
                children: [
                  _SettingsRow(
                    label: 'Equipo',
                    value: 'Sin equipo',
                    icon: Icons.groups_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () {},
                  ),
                  Divider(color: border, height: 1),
                  _SettingsRow(
                    label: 'Cerrar sesión',
                    value: '',
                    icon: Icons.logout,
                    accent: JuegaColors.error,
                    text: JuegaColors.error,
                    muted: muted,
                    onTap: () async {
                      await ref.read(authProvider.notifier).signOut();
                      if (context.mounted) context.go('/login');
                    },
                  ),
                ],
              ).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: 20),

              // ── Legal ──────────────────────────────────────
              _SectionHeader(label: 'Legal', muted: muted),
              const SizedBox(height: 8),
              _SettingsCard(
                isDark: isDark,
                surface: surface,
                border: border,
                children: [
                  _SettingsRow(
                    label: 'Términos de uso',
                    value: '',
                    icon: Icons.description_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const EulaScreen()),
                    ),
                  ),
                  Divider(color: border, height: 1),
                  _SettingsRow(
                    label: 'Política de privacidad',
                    value: '',
                    icon: Icons.privacy_tip_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
                    ),
                  ),
                ],
              ).animate(delay: 175.ms).fadeIn(),

              const SizedBox(height: 20),

              // ── Depuración ─────────────────────────────────
              _SectionHeader(label: 'Depuración', muted: muted),
              const SizedBox(height: 8),
              _SettingsCard(
                isDark: isDark,
                surface: surface,
                border: border,
                children: [
                  _SettingsRow(
                    label: 'Registro de depuración',
                    value: 'Ver',
                    icon: Icons.bug_report_outlined,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const DebugLogScreen()),
                    ),
                  ),
                ],
              ).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: 40),

              // ── Version ────────────────────────────────────
              Center(
                child: Text('Juega! v1.0.1 — Arequipa, Perú 🦅',
                    style: AppTypography.bodySmall(muted)),
              ).animate(delay: 200.ms).fadeIn(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final Color muted;
  const _SectionHeader({required this.label, required this.muted});

  @override
  Widget build(BuildContext context) => Text(
        label.toUpperCase(),
        style: AppTypography.labelSmall(muted),
      );
}

class _SettingsCard extends StatelessWidget {
  final bool isDark;
  final Color surface;
  final Color border;
  final List<Widget> children;

  const _SettingsCard({
    required this.isDark,
    required this.surface,
    required this.border,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
        ),
        child: Column(children: children),
      );
}

class _SettingsRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color accent;
  final Color text;
  final Color muted;
  final VoidCallback onTap;

  const _SettingsRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    required this.text,
    required this.muted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Icon(icon, color: accent, size: 20),
              const SizedBox(width: 14),
              Expanded(child: Text(label, style: AppTypography.bodyMedium(text))),
              if (value.isNotEmpty)
                Text(value, style: AppTypography.labelMedium(muted)),
              const SizedBox(width: 4),
              if (value.isNotEmpty)
                Icon(Icons.chevron_right, color: muted, size: 18),
            ],
          ),
        ),
      );
}
