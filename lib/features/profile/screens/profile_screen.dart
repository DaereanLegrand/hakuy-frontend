import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../shared/widgets/premium_card.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(
        slivers: [
          // ── Premium Header ────────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            backgroundColor: bg,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Abstract Background Pattern
                  Positioned(
                    top: -40,
                    right: -40,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                    ).animate(onPlay: (c) => c.repeat(reverse: true))
                     .scale(begin: const Offset(1, 1), end: const Offset(1.5, 1.5), duration: 10.seconds),
                  ),
                  
                  SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        Hero(
                          tag: 'profile_avatar',
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: accent, width: 2),
                            ),
                            child: CircleAvatar(
                              radius: 44,
                              backgroundColor: accent.withValues(alpha: 0.15),
                              child: Text(
                                (user?.email?.substring(0, 1) ?? 'J').toUpperCase(),
                                style: AppTypography.displayLarge(accent),
                              ),
                            ),
                          ),
                        ).animate().fadeIn().scale(duration: 400.ms, curve: Curves.easeOutBack),
                        const SizedBox(height: 12),
                        Text(
                          user?.email?.split('@').first ?? 'Jugador',
                          style: AppTypography.headlineLarge(text),
                        ).animate().fadeIn(delay: 200.ms),
                        Text(
                          'Mecánico de Élite • Rango V',
                          style: AppTypography.labelMedium(accent),
                        ).animate().fadeIn(delay: 300.ms),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),


          // ── Stats Section ─────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  _StatCard(label: 'km / mes', value: '142', isDark: isDark, accent: accent),
                  const SizedBox(width: 12),
                  _StatCard(label: 'Shards', value: '450 🔮', isDark: isDark, accent: accent),
                  const SizedBox(width: 12),
                  _StatCard(label: 'Nivel', value: '12 🔥', isDark: isDark, accent: accent),
                ],
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // ── Prisma Gallery Header ─────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Text('Colección de Prismas', style: AppTypography.headlineMedium(text)),
                  const Spacer(),
                  Text('7 / 24', style: AppTypography.labelSmall(muted)),
                ],
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // ── Prisma Grid ──────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => _PrismaItem(index: i, isDark: isDark),
                childCount: 6,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // ── Recent Activity ──────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Text('Actividad reciente', style: AppTypography.headlineMedium(text))
                  .animate(delay: 600.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PremiumCard(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.directions_bike, color: accent, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Ruta de la Cerveza', style: AppTypography.labelLarge(text)),
                              Text('12.4 km • 45m', style: AppTypography.bodySmall(muted)),
                            ],
                          ),
                        ),
                        Text('+12 XP', style: AppTypography.labelSmall(accent)),
                      ],
                    ),
                  ),
                ).animate(delay: Duration(milliseconds: 700 + (i * 100))).fadeIn().slideX(begin: 0.1),
                childCount: 3,
              ),
            ),
          ),

        ],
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
    return Expanded(
      child: PremiumCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppTypography.headlineMedium(accent)),
            const SizedBox(height: 4),
            Text(label, style: AppTypography.labelSmall(isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted)),
          ],
        ),
      ),
    );
  }
}

class _PrismaItem extends StatelessWidget {
  final int index;
  final bool isDark;

  const _PrismaItem({required this.index, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final colors = [
      JuegaColors.prismaCommon,
      JuegaColors.prismaRare,
      JuegaColors.prismaEpic,
      JuegaColors.prismaLegendary,
      JuegaColors.nationCondor,
      JuegaColors.nationPuma,
    ];
    final color = colors[index % colors.length];
    
    return PremiumCard(
      padding: EdgeInsets.zero,
      borderRadius: 16,
      opacity: 0.08,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.diamond_rounded, color: color, size: 32)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .shimmer(duration: 2.seconds)
              .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 2.seconds),
          const SizedBox(height: 8),
          Text(
            'Prisma #${index + 1}',
            style: AppTypography.labelSmall(isDark ? Colors.white : Colors.black87),
          ),
        ],
      ),
    );
  }
}
