import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    // Month label
    final now = DateTime.now();
    final months = ['Enero','Febrero','Marzo','Abril','Mayo','Junio',
                    'Julio','Agosto','Septiembre','Octubre','Noviembre','Diciembre'];
    final monthLabel = '${months[now.month - 1]} ${now.year}';

    // Mock data
    final entries = List.generate(10, (i) => (
      rank: i + 1,
      name: 'Corredor${i + 1}',
      speed: (45.0 - i * 2.3),
      distance: (580.0 - i * 42),
      isBeast: i < 3,
    ));

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Rankings', style: AppTypography.headlineLarge(text)),
                  Text(monthLabel, style: AppTypography.bodySmall(muted)),
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 16),

            // ── Podium ──────────────────────────────────────
            _Podium(entries: entries.take(3).toList(), isDark: isDark, accent: accent)
                .animate(delay: 100.ms).fadeIn().slideY(begin: 0.1),

            const SizedBox(height: 16),

            // ── Rest of leaderboard ─────────────────────────
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: entries.length - 3,
                itemBuilder: (context, i) {
                  final e = entries[i + 3];
                  return _LeaderboardRow(entry: e, isDark: isDark, accent: accent)
                      .animate(delay: Duration(milliseconds: 200 + i * 50))
                      .fadeIn().slideX(begin: 0.05);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  final List<dynamic> entries;
  final bool isDark;
  final Color accent;

  const _Podium({required this.entries, required this.isDark, required this.accent});

  @override
  Widget build(BuildContext context) {
    final text = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final podiumColors = [JuegaColors.prismaLegendary, Colors.grey.shade400, Colors.brown.shade300];

    return SizedBox(
      height: 140,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd
          _PodiumColumn(entry: entries[1], height: 90, color: podiumColors[1], isDark: isDark),
          // 1st
          _PodiumColumn(entry: entries[0], height: 120, color: podiumColors[0], isDark: isDark),
          // 3rd
          _PodiumColumn(entry: entries[2], height: 70, color: podiumColors[2], isDark: isDark),
        ],
      ),
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  final dynamic entry;
  final double height;
  final Color color;
  final bool isDark;

  const _PodiumColumn({
    required this.entry,
    required this.height,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final text  = isDark ? JuegaColors.darkPrimary   : JuegaColors.lightPrimary;
    final bg    = isDark ? JuegaColors.darkSurface   : JuegaColors.lightSurface;

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(entry.name.substring(0, 8), style: AppTypography.labelSmall(muted)),
          const SizedBox(height: 4),
          Text('#${entry.rank}', style: AppTypography.labelLarge(color)),
          const SizedBox(height: 4),
          Container(
            height: height,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              border: Border(top: BorderSide(color: color, width: 2)),
            ),
            alignment: Alignment.center,
            child: Text(
              '${entry.speed.toStringAsFixed(1)}\nkm/h',
              textAlign: TextAlign.center,
              style: AppTypography.labelSmall(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final dynamic entry;
  final bool isDark;
  final Color accent;

  const _LeaderboardRow({required this.entry, required this.isDark, required this.accent});

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? JuegaColors.darkSurface   : JuegaColors.lightSurface;
    final border  = isDark ? JuegaColors.darkBorder    : JuegaColors.lightBorder;
    final text    = isDark ? JuegaColors.darkPrimary   : JuegaColors.lightPrimary;
    final muted   = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text('#${entry.rank}', style: AppTypography.labelLarge(muted)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(entry.name, style: AppTypography.labelLarge(text)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${entry.speed.toStringAsFixed(1)} km/h',
                  style: AppTypography.labelMedium(accent)),
              Text('${(entry.distance as double).toStringAsFixed(0)} km ',
                  style: AppTypography.bodySmall(muted)),
            ],
          ),
        ],
      ),
    );
  }
}
