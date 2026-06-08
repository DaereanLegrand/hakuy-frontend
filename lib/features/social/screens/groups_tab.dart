import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_shell.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/vgroup.dart';
import '../providers/friends_groups_provider.dart';
import 'create_group_screen.dart';
import 'group_detail_screen.dart';

class GroupsTab extends ConsumerStatefulWidget {
  const GroupsTab({super.key});

  @override
  ConsumerState<GroupsTab> createState() => _GroupsTabState();
}

class _GroupsTabState extends ConsumerState<GroupsTab> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final friendsAsync = ref.watch(friendsGroupsProvider);
    final colors = context.juegaColors;
    final accent = colors.accent;
    final muted  = colors.textMuted;

    return friendsAsync.when(
      loading: () => Center(child: CircularProgressIndicator(color: accent)),
      error: (e, _) => Center(child: Text('Error', style: AppTypography.bodyMedium(muted))),
      data: (state) {
        if (state.myGroups.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => ref.read(friendsGroupsProvider.notifier).refreshGroups(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.groups_outlined, size: AppIconSizes.xxl, color: muted),
                        const SizedBox(height: AppSpacing.sm + 4),
                        Text(l10n.noGroups, style: AppTypography.bodyMedium(muted)),
                        const SizedBox(height: AppSpacing.sm),
                        Text(l10n.noGroupsHint,
                            style: AppTypography.bodySmall(muted)),
                        const SizedBox(height: AppSpacing.lg - 4),
                        GestureDetector(
                          onTap: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const CreateGroupScreen()),
                            );
                            if (mounted) {
                              ref.invalidate(friendsGroupsProvider);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm + 6),
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(AppRadius.card),
                            ),
                            child: Text(l10n.createTeam, style: AppTypography.labelLarge(JuegaColors.darkPrimary)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => ref.read(friendsGroupsProvider.notifier).refreshGroups(),
          child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: GestureDetector(
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const CreateGroupScreen()),
                    );
                    if (mounted) {
                      ref.invalidate(friendsGroupsProvider);
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 6),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      border: Border.all(color: accent.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, color: accent, size: AppIconSizes.md),
                        const SizedBox(width: AppSpacing.sm),
                        Text(l10n.createTeam, style: AppTypography.labelLarge(accent)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, MainShell.navBarInset(context)),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final group = state.myGroups[i];
                  return _GroupCard(
                    group: group,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => GroupDetailScreen(groupId: group.id, groupName: group.name),
                        ),
                      );
                    },
                  );
                },
                childCount: state.myGroups.length,
              ),
            ),
          ),
        ],
      ),
        );
      },
    );
  }
}

class _GroupCard extends StatelessWidget {
  final VGroup group;
  final VoidCallback onTap;

  const _GroupCard({required this.group, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.juegaColors;
    final text  = colors.primary;
    final muted = colors.textMuted;
    final accent = colors.accent;

    final roleLabel = switch (group.myRole) {
      'group_admin' => l10n.roleAdmin,
      'co_admin' => l10n.roleCoAdmin,
      _ => l10n.roleMember,
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color: colors.border.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.card),
                color: accent.withValues(alpha: 0.1),
                image: group.coverUrl != null && group.coverUrl!.isNotEmpty
                    ? DecorationImage(image: CachedNetworkImageProvider(group.coverUrl!), fit: BoxFit.cover)
                    : null,
              ),
              child: group.coverUrl == null || group.coverUrl!.isEmpty
                  ? Icon(Icons.groups, color: accent, size: 28)
                  : null,
            ),
            const SizedBox(width: AppSpacing.sm + 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(group.name, style: AppTypography.headlineSmall(text), maxLines: 1, overflow: TextOverflow.ellipsis),
                  if (group.description != null && group.description!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(group.description!, style: AppTypography.bodySmall(muted), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2, vertical: AppSpacing.xs + 2),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm + 4),
              ),
              child: Text(roleLabel, style: AppTypography.labelSmall(accent)),
            ),
          ],
        ),
      ),
    );
  }
}
