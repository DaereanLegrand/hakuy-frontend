import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Row(
                children: [
                  Text('Feed', style: AppTypography.headlineLarge(text)),
                  const Spacer(),
                  Icon(Icons.notifications_outlined, color: muted, size: 24),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: 8,
                itemBuilder: (context, i) => _FeedCard(
                  index: i,
                  isDark: isDark,
                  accent: accent,
                ).animate(delay: Duration(milliseconds: i * 60)).fadeIn().slideY(begin: 0.08),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedCard extends StatelessWidget {
  final int index;
  final bool isDark;
  final Color accent;

  const _FeedCard({required this.index, required this.isDark, required this.accent});

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? JuegaColors.darkSurface   : JuegaColors.lightSurface;
    final border  = isDark ? JuegaColors.darkBorder    : JuegaColors.lightBorder;
    final text    = isDark ? JuegaColors.darkPrimary   : JuegaColors.lightPrimary;
    final muted   = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    final isChallenge = index % 3 == 2;
    final isPrisma    = index % 4 == 1;
    final emoji = isChallenge ? '🏀' : isPrisma ? '💎' : '🚴';
    final action = isChallenge
        ? 'te desafió a un minijuego'
        : isPrisma
            ? 'ganó un Prisma Épico'
            : 'completó una ruta de ${(index + 1) * 3}.${index} km';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: accent.withValues(alpha: 0.15),
            child: Text(emoji, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: AppTypography.bodyMedium(text),
                    children: [
                      TextSpan(
                        text: 'Usuario${index + 1} ',
                        style: AppTypography.labelLarge(accent),
                      ),
                      TextSpan(text: action),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text('Hace ${index + 1}h', style: AppTypography.bodySmall(muted)),
                if (isChallenge) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: JuegaColors.error,
                            side: const BorderSide(color: JuegaColors.error),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Rechazar'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accent,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Jugar'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
