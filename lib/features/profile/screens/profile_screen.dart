import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final surface = isDark ? JuegaColors.darkSurface    : JuegaColors.lightSurface;
    final border  = isDark ? JuegaColors.darkBorder     : JuegaColors.lightBorder;
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // ── Avatar + Name ─────────────────────────────
              Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: accent.withValues(alpha: 0.15),
                    child: Text(
                      (user?.email?.substring(0, 1) ?? 'J').toUpperCase(),
                      style: AppTypography.headlineLarge(accent),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.email?.split('@').first ?? 'Jugador',
                          style: AppTypography.headlineMedium(text),
                        ),
                        Text(
                          user?.email ?? '',
                          style: AppTypography.bodySmall(muted),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),

              const SizedBox(height: 28),

              // ── Stats Row ─────────────────────────────────
              Row(
                children: [
                  _StatCard(label: 'km este mes', value: '—', isDark: isDark, accent: accent),
                  const SizedBox(width: 12),
                  _StatCard(label: 'Prisma Shards', value: '0 🔮', isDark: isDark, accent: accent),
                  const SizedBox(width: 12),
                  _StatCard(label: 'Seguidores', value: '0', isDark: isDark, accent: accent),
                ],
              ).animate(delay: 100.ms).fadeIn(),

              const SizedBox(height: 28),

              // ── Prisma Collection header ───────────────────
              Text('Mis Prismas', style: AppTypography.headlineSmall(text))
                  .animate(delay: 150.ms).fadeIn(),
              const SizedBox(height: 12),

              // ── Empty state ────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: border),
                ),
                child: Column(
                  children: [
                    Text('💎', style: const TextStyle(fontSize: 40)),
                    const SizedBox(height: 12),
                    Text('Aún no tienes Prismas.', style: AppTypography.bodyMedium(muted)),
                    const SizedBox(height: 4),
                    Text('¡Completa tu primera ruta pública!',
                        style: AppTypography.bodySmall(muted)),
                  ],
                ),
              ).animate(delay: 200.ms).fadeIn(),

              const SizedBox(height: 28),

              // ── Recent Rides ──────────────────────────────
              Text('Actividad reciente', style: AppTypography.headlineSmall(text))
                  .animate(delay: 250.ms).fadeIn(),
              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: border),
                ),
                child: Center(
                  child: Text('Sin actividad aún. ¡Sal a rodar!',
                      style: AppTypography.bodyMedium(muted)),
                ),
              ).animate(delay: 300.ms).fadeIn(),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  final Color accent;

  const _StatCard({
    required this.label,
    required this.value,
    required this.isDark,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? JuegaColors.darkSurface  : JuegaColors.lightSurface;
    final border  = isDark ? JuegaColors.darkBorder   : JuegaColors.lightBorder;
    final text    = isDark ? JuegaColors.darkPrimary  : JuegaColors.lightPrimary;
    final muted   = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppTypography.headlineSmall(accent)),
            const SizedBox(height: 2),
            Text(label, style: AppTypography.labelSmall(muted)),
          ],
        ),
      ),
    );
  }
}
