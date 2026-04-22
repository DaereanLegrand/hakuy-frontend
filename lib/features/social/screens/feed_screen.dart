import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/action_button.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Juega!', style: AppTypography.displayMedium(accent)),
                        Text('Actividad de la comunidad', style: AppTypography.bodySmall(muted)),
                      ],
                    ),
                    const Spacer(),
                    _NotificationBell(muted: muted),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => _FeedCard(
                    index: i,
                    isDark: isDark,
                    accent: accent,
                  ).animate(delay: Duration(milliseconds: i * 80)).fadeIn().slideY(begin: 0.1, curve: Curves.easeOutCubic),
                  childCount: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  final Color muted;
  const _NotificationBell({required this.muted});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(Icons.notifications_outlined, color: muted, size: 28),
        Positioned(
          right: 2,
          top: 2,
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: JuegaColors.error,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    ).animate(onPlay: (c) => c.repeat(reverse: true))
     .shimmer(duration: 2.seconds, delay: 5.seconds);
  }
}

class _FeedCard extends StatelessWidget {
  final int index;
  final bool isDark;
  final Color accent;

  const _FeedCard({required this.index, required this.isDark, required this.accent});

  @override
  Widget build(BuildContext context) {
    final text    = isDark ? JuegaColors.darkPrimary   : JuegaColors.lightPrimary;
    final muted   = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    final isChallenge = index % 5 == 2;
    final isPrisma    = index % 4 == 1;
    final isLevelUp   = index % 7 == 0;
    
    String emoji = '🚴';
    String action = 'completó una ruta de ${(index + 2) * 4}.$index km';
    Color? specialColor;

    if (isChallenge) {
      emoji = '⚽';
      action = 'te desafió a un Duelo de Penales';
      specialColor = JuegaColors.error;
    } else if (isPrisma) {
      emoji = '💎';
      action = 'encontró un Prisma Legendario en Yanahuara';
      specialColor = JuegaColors.prismaLegendary;
    } else if (isLevelUp) {
      emoji = '🔥';
      action = 'subió al Nivel ${index + 5}!';
      specialColor = accent;
    }

    final cardAccent = specialColor ?? accent;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: PremiumCard(
        padding: EdgeInsets.zero,
        borderRadius: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: accent.withValues(alpha: 0.1),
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
                                text: 'Rider_${index + 100} ',
                                style: AppTypography.labelLarge(accent),
                              ),
                              TextSpan(text: action),
                            ],
                          ),
                        ),
                        Text('Hace ${index + 1}h • Arequipa, PE', style: AppTypography.bodySmall(muted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content Area (Image or Map Placeholder)
            if (!isChallenge && !isLevelUp)
              Container(
                height: 160,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: (isDark ? JuegaColors.darkSurfaceAlt : JuegaColors.lightSurfaceAlt).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        isPrisma ? Icons.diamond_outlined : Icons.map_outlined,
                        color: muted.withValues(alpha: 0.3),
                        size: 48,
                      ),
                    ),
                    if (isPrisma)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: RadialGradient(
                              colors: [
                                JuegaColors.prismaLegendary.withValues(alpha: 0.2),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ).animate(onPlay: (c) => c.repeat())
                         .shimmer(duration: 2.seconds),
                      ),
                  ],
                ),
              ),

            // Actions
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _IconButton(icon: Icons.favorite_border, label: '${index * 3}', muted: muted),
                  const SizedBox(width: 16),
                  _IconButton(icon: Icons.chat_bubble_outline, label: '$index', muted: muted),
                  const Spacer(),
                  if (isChallenge)
                    JuegaActionButton(
                      label: 'Aceptar Duelo',
                      onTap: () {},
                      color: JuegaColors.error,
                    )
                  else if (isPrisma)
                    JuegaActionButton(
                      label: 'Ver Prisma',
                      onTap: () {},
                      color: JuegaColors.prismaLegendary,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color muted;

  const _IconButton({required this.icon, required this.label, required this.muted});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: muted, size: 20),
        const SizedBox(width: 4),
        Text(label, style: AppTypography.labelSmall(muted)),
      ],
    );
  }
}
