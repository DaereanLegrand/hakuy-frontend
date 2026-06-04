import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/main_shell.dart';
import '../providers/leaderboard_provider.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: LeaderboardScreen loaded');
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: LeaderboardScreen destroyed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(leaderboardProvider);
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

    // Fetch on first build
    if (!state.initialized && !state.loading && state.error == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(leaderboardProvider.notifier).fetchMonthlyLeaderboard();
      });
    }

    final category = state.selectedCategory;
    final entries = state.entries;
    final top3 = entries.take(3).toList();
    final rest = entries.length > 3 ? entries.sublist(3) : <LeaderboardEntry>[];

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

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SegmentedButton<LeaderboardCategory>(
                segments: const [
                  ButtonSegment(value: LeaderboardCategory.speed, label: Text('Velocidad')),
                  ButtonSegment(value: LeaderboardCategory.distance, label: Text('Distancia')),
                  ButtonSegment(value: LeaderboardCategory.score, label: Text('Puntaje')),
                ],
                selected: {category},
                onSelectionChanged: (sel) {
                  ref.read(leaderboardProvider.notifier).setCategory(sel.first);
                },
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  textStyle: WidgetStatePropertyAll(AppTypography.labelSmall(accent)),
                  foregroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) return accent;
                    return muted;
                  }),
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) return accent.withValues(alpha: 0.15);
                    return JuegaColors.transparent;
                  }),
                  side: WidgetStatePropertyAll(BorderSide(color: accent.withValues(alpha: 0.3))),
                ),
              ),
            ),

            const SizedBox(height: 16),

            if (state.loading)
              Expanded(
                child: Center(
                  child: CircularProgressIndicator(color: accent),
                ),
              )
            else if (state.error != null)
              Expanded(
                child: Center(
                  child: Text('Error: ${state.error}', style: AppTypography.bodyMedium(muted)),
                ),
              )
            else if (entries.isEmpty)
              Expanded(
                child: Center(
                  child: Text('Aún no hay rankings este mes', style: AppTypography.bodyMedium(muted)),
                ),
              )
            else ...[
              // ── Podium ──────────────────────────────────────
              if (top3.isNotEmpty)
                _Podium(entries: top3, isDark: isDark, accent: accent, category: category)
                    .animate(delay: 100.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 16),

              // ── Rest of leaderboard ─────────────────────────
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, MainShell.navBarInset(context)),
                  itemCount: rest.length,
                  itemBuilder: (context, i) {
                    final e = rest[i];
                    return _LeaderboardRow(entry: e, isDark: isDark, accent: accent, category: category)
                        .animate(delay: Duration(milliseconds: 200 + i * 50))
                        .fadeIn().slideX(begin: 0.05);
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  final bool isDark;
  final Color accent;
  final LeaderboardCategory category;

  const _Podium({required this.entries, required this.isDark, required this.accent, required this.category});

  @override
  Widget build(BuildContext context) {
    final text = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;

    // Build podium columns based on number of entries
    final List<_PodiumColumn> podiumColumns;
    if (entries.length == 1) {
      // Single entry: centered, gold
      podiumColumns = [
        _PodiumColumn(entry: entries[0], height: 120.0, color: JuegaColors.prismaLegendary, isDark: isDark, textColor: text, category: category),
      ];
    } else if (entries.length == 2) {
      // Two entries: 2nd on left (silver), 1st in center (gold)
      podiumColumns = [
        _PodiumColumn(entry: entries[1], height: 90.0, color: JuegaColors.prismaPlata, isDark: isDark, textColor: text, category: category),
        _PodiumColumn(entry: entries[0], height: 120.0, color: JuegaColors.prismaLegendary, isDark: isDark, textColor: text, category: category),
      ];
    } else {
      // Three or more: show 2nd, 1st, 3rd
      podiumColumns = [
        _PodiumColumn(entry: entries[1], height: 90.0, color: JuegaColors.prismaPlata, isDark: isDark, textColor: text, category: category),
        _PodiumColumn(entry: entries[0], height: 120.0, color: JuegaColors.prismaLegendary, isDark: isDark, textColor: text, category: category),
        _PodiumColumn(entry: entries[2], height: 70.0, color: JuegaColors.prismaBronce, isDark: isDark, textColor: text, category: category),
      ];
    }

    return SizedBox(
      height: 220,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: podiumColumns.map((col) => Expanded(child: col)).toList(),
      ),
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  final LeaderboardEntry entry;
  final double height;
  final Color color;
  final bool isDark;
  final Color textColor;
  final LeaderboardCategory category;

  const _PodiumColumn({
    required this.entry,
    required this.height,
    required this.color,
    required this.isDark,
    required this.textColor,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Avatar
        if (entry.avatarUrl != null)
          ClipOval(
            child: CachedNetworkImage(
              imageUrl: entry.avatarUrl!,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
              placeholder: (_, __) => CircleAvatar(backgroundColor: color.withValues(alpha: 0.2), radius: 20),
              errorWidget: (_, __, ___) => CircleAvatar(backgroundColor: color.withValues(alpha: 0.2), radius: 20, child: Text('🏆')),
            ),
          )
        else
          CircleAvatar(
            radius: 20,
            backgroundColor: color.withValues(alpha: 0.2),
            child: Text('🏆', style: TextStyle(fontSize: 18)),
          ),
        const SizedBox(height: 4),
        Text(
          (entry.displayName?.isNotEmpty == true
              ? entry.displayName!.substring(0, entry.displayName!.length.clamp(1, 8))
              : 'Anónimo'),
          style: AppTypography.labelSmall(muted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text('#${entry.rank}', style: AppTypography.labelLarge(color)),
        const SizedBox(height: 4),
        Container(
          height: height,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            border: Border(top: BorderSide(color: color, width: 2)),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  category == LeaderboardCategory.speed
                      ? entry.maxSpeedKmh.toStringAsFixed(1)
                      : category == LeaderboardCategory.distance
                          ? (entry.totalDistanceM / 1000).toStringAsFixed(1)
                          : entry.score.toStringAsFixed(1),
                  textAlign: TextAlign.center,
                  style: AppTypography.labelSmall(color),
                ),
                Text(
                  category == LeaderboardCategory.speed
                      ? 'km/h'
                      : category == LeaderboardCategory.distance
                          ? 'km'
                          : 'pts',
                  style: AppTypography.labelSmall(muted),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final LeaderboardEntry entry;
  final bool isDark;
  final Color accent;
  final LeaderboardCategory category;

  const _LeaderboardRow({required this.entry, required this.isDark, required this.accent, required this.category});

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
          // Avatar
          if (entry.avatarUrl != null)
            ClipOval(
              child: CachedNetworkImage(
                imageUrl: entry.avatarUrl!,
                width: 32,
                height: 32,
                fit: BoxFit.cover,
                placeholder: (_, __) => CircleAvatar(backgroundColor: accent.withValues(alpha: 0.1), radius: 16),
                errorWidget: (_, __, ___) => CircleAvatar(backgroundColor: accent.withValues(alpha: 0.1), radius: 16),
              ),
            )
          else
            CircleAvatar(
              radius: 16,
              backgroundColor: accent.withValues(alpha: 0.1),
              child: Text('🚴', style: TextStyle(fontSize: 14)),
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.displayName ?? 'Anónimo', style: AppTypography.labelLarge(text)),
                Text(
                  category == LeaderboardCategory.speed
                      ? '${(entry.totalDistanceM / 1000).toStringAsFixed(1)} km • ${entry.prismaCount} prismas'
                      : '${entry.maxSpeedKmh.toStringAsFixed(1)} km/h • ${entry.prismaCount} prismas',
                  style: AppTypography.bodySmall(muted),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                category == LeaderboardCategory.speed
                    ? '${entry.maxSpeedKmh.toStringAsFixed(1)} km/h'
                    : category == LeaderboardCategory.distance
                        ? '${(entry.totalDistanceM / 1000).toStringAsFixed(1)} km'
                        : '${entry.score.toStringAsFixed(1)} pts',
                style: AppTypography.labelMedium(accent),
              ),
              Text(
                category == LeaderboardCategory.speed
                    ? '${entry.shardTotal} shards'
                    : category == LeaderboardCategory.distance
                        ? '${entry.maxSpeedKmh.toStringAsFixed(1)} km/h'
                        : '${entry.prismaCount} prismas',
                style: AppTypography.bodySmall(muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
