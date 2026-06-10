import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:juega/generated/l10n/app_localizations.dart';
import '../../../shared/models/leaderboard_entry.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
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
    final colors = context.juegaColors;
    final l10n = AppLocalizations.of(context);
    final leaderboardAsync = ref.watch(leaderboardProvider);

    final now = DateTime.now();
    final months = [l10n.monthJanuary, l10n.monthFebruary, l10n.monthMarch, l10n.monthApril, l10n.monthMay, l10n.monthJune,
                    l10n.monthJuly, l10n.monthAugust, l10n.monthSeptember, l10n.monthOctober, l10n.monthNovember, l10n.monthDecember];
    final monthLabel = '${months[now.month - 1]} ${now.year}';

    final category = leaderboardAsync.maybeWhen(
      data: (d) => d.selectedCategory,
      orElse: () => LeaderboardCategory.speed,
    );

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.lg - 4, AppSpacing.lg - 4, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.leaderboardTitle, style: AppTypography.headlineLarge(colors.primary)),
                  Text(monthLabel, style: AppTypography.bodySmall(colors.textMuted)),
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: AppSpacing.md),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
              child: SegmentedButton<LeaderboardCategory>(
                segments: [
                  ButtonSegment(value: LeaderboardCategory.speed, label: Text(l10n.categorySpeed)),
                  ButtonSegment(value: LeaderboardCategory.distance, label: Text(l10n.categoryDistance)),
                  ButtonSegment(value: LeaderboardCategory.score, label: Text(l10n.categoryScore)),
                ],
                selected: {category},
                onSelectionChanged: (sel) {
                  ref.read(leaderboardProvider.notifier).setCategory(sel.first);
                },
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  textStyle: WidgetStatePropertyAll(AppTypography.labelSmall(colors.accent)),
                  foregroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) return colors.accent;
                    return colors.textMuted;
                  }),
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) return colors.accent.withValues(alpha: 0.15);
                    return Colors.transparent;
                  }),
                  side: WidgetStatePropertyAll(BorderSide(color: colors.accent.withValues(alpha: 0.3))),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            leaderboardAsync.when(
              loading: () => Expanded(
                child: Center(child: CircularProgressIndicator(color: colors.accent)),
              ),
              error: (e, _) => Expanded(
                child: Center(child: Text(l10n.leaderboardError(e.toAppError().message), style: AppTypography.bodyMedium(colors.textMuted))),
              ),
              data: (data) {
                final entries = data.entries;
                final category = data.selectedCategory;
                if (entries.isEmpty) {
                  return Expanded(
                    child: Center(child: Text(l10n.noRankings, style: AppTypography.bodyMedium(colors.textMuted))),
                  );
                }
                final top3 = entries.take(3).toList();
                final rest = entries.length > 3 ? entries.sublist(3) : <LeaderboardEntry>[];
                return Expanded(
                  child: Column(
                    children: [
                      if (top3.isNotEmpty)
                        _Podium(entries: top3, colors: colors, category: category)
                            .animate(delay: 100.ms).fadeIn().slideY(begin: 0.1),
                      const SizedBox(height: AppSpacing.md),
                      Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, MainShell.navBarInset(context)),
                          itemCount: rest.length,
                          itemBuilder: (context, i) {
                            final e = rest[i];
                            return _LeaderboardRow(entry: e, colors: colors, category: category)
                                .animate(delay: Duration(milliseconds: 200 + i * 50))
                                .fadeIn().slideX(begin: 0.05);
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  final JuegaColorScheme colors;
  final LeaderboardCategory category;

  const _Podium({required this.entries, required this.colors, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<_PodiumColumn> podiumColumns;
    if (entries.length == 1) {
      podiumColumns = [
        _PodiumColumn(entry: entries[0], height: 120.0, color: JuegaColors.prismaLegendary, colors: colors, category: category),
      ];
    } else if (entries.length == 2) {
      podiumColumns = [
        _PodiumColumn(entry: entries[1], height: 90.0, color: JuegaColors.prismaPlata, colors: colors, category: category),
        _PodiumColumn(entry: entries[0], height: 120.0, color: JuegaColors.prismaLegendary, colors: colors, category: category),
      ];
    } else {
      podiumColumns = [
        _PodiumColumn(entry: entries[1], height: 90.0, color: JuegaColors.prismaPlata, colors: colors, category: category),
        _PodiumColumn(entry: entries[0], height: 120.0, color: JuegaColors.prismaLegendary, colors: colors, category: category),
        _PodiumColumn(entry: entries[2], height: 70.0, color: JuegaColors.prismaBronce, colors: colors, category: category),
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
  final JuegaColorScheme colors;
  final LeaderboardCategory category;

  const _PodiumColumn({
    required this.entry, required this.height, required this.color,
    required this.colors, required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (entry.avatarUrl != null)
          ClipOval(
            child: CachedNetworkImage(
              imageUrl: entry.avatarUrl!,
              width: 40, height: 40, fit: BoxFit.cover,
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
        const SizedBox(height: AppSpacing.xs),
        Text(
          (entry.displayName?.isNotEmpty == true
              ? entry.displayName!.substring(0, entry.displayName!.length.clamp(1, 8))
              : l10n.anonymous),
          style: AppTypography.labelSmall(colors.textMuted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text('#${entry.rank}', style: AppTypography.labelLarge(color)),
        const SizedBox(height: AppSpacing.xs),
        Container(
          height: height,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            border: Border(top: BorderSide(color: color, width: 2)),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(AppRadius.sm),
              topRight: Radius.circular(AppRadius.sm),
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
                textAlign: TextAlign.center, style: AppTypography.labelSmall(color),
              ),
              Text(
                category == LeaderboardCategory.speed ? l10n.unitSpeed
                    : category == LeaderboardCategory.distance ? l10n.unitDistance : l10n.unitScore,
                style: AppTypography.labelSmall(colors.textMuted),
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
  final JuegaColorScheme colors;
  final LeaderboardCategory category;

  const _LeaderboardRow({required this.entry, required this.colors, required this.category});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text('#${entry.rank}', style: AppTypography.labelLarge(colors.textMuted)),
          ),
          const SizedBox(width: AppSpacing.sm + 4),
          if (entry.avatarUrl != null)
            ClipOval(
              child: CachedNetworkImage(
                imageUrl: entry.avatarUrl!, width: 32, height: 32, fit: BoxFit.cover,
                placeholder: (_, __) => CircleAvatar(backgroundColor: colors.accent.withValues(alpha: 0.1), radius: 16),
                errorWidget: (_, __, ___) => CircleAvatar(backgroundColor: colors.accent.withValues(alpha: 0.1), radius: 16),
              ),
            )
          else
            CircleAvatar(
              radius: 16,
              backgroundColor: colors.accent.withValues(alpha: 0.1),
              child: Text('🚴', style: TextStyle(fontSize: 14)),
            ),
          const SizedBox(width: AppSpacing.sm + 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.displayName ?? l10n.anonymous, style: AppTypography.labelLarge(colors.primary)),
                Text(
                  category == LeaderboardCategory.speed
                      ? '${(entry.totalDistanceM / 1000).toStringAsFixed(1)} ${l10n.unitDistance} • ${entry.prismaCount} prismas'
                      : '${entry.maxSpeedKmh.toStringAsFixed(1)} ${l10n.unitSpeed} • ${entry.prismaCount} prismas',
                  style: AppTypography.bodySmall(colors.textMuted),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                category == LeaderboardCategory.speed
                    ? '${entry.maxSpeedKmh.toStringAsFixed(1)} ${l10n.unitSpeed}'
                    : category == LeaderboardCategory.distance
                        ? '${(entry.totalDistanceM / 1000).toStringAsFixed(1)} ${l10n.unitDistance}'
                        : '${entry.score.toStringAsFixed(1)} ${l10n.unitScore}',
                style: AppTypography.labelMedium(colors.accent),
              ),
              Text(
                category == LeaderboardCategory.speed
                    ? '${entry.shardTotal} shards'
                    : category == LeaderboardCategory.distance
                        ? '${entry.maxSpeedKmh.toStringAsFixed(1)} ${l10n.unitSpeed}'
                        : '${entry.prismaCount} prismas',
                style: AppTypography.bodySmall(colors.textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
