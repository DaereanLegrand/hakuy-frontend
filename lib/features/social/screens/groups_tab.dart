import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_shell.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/friends_groups_provider.dart';
import '../models/social_models.dart';
import 'create_group_screen.dart';
import 'group_detail_screen.dart';

class GroupsTab extends ConsumerStatefulWidget {
  const GroupsTab({super.key});

  @override
  ConsumerState<GroupsTab> createState() => _GroupsTabState();
}

class _GroupsTabState extends ConsumerState<GroupsTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(friendsGroupsProvider.notifier).init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(friendsGroupsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;

    if (!state.initialized) {
      return Center(child: CircularProgressIndicator(color: accent));
    }

    if (state.myGroups.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.groups_outlined, size: 48, color: muted),
            const SizedBox(height: 12),
            Text('Aún no perteneces a un equipo.', style: AppTypography.bodyMedium(muted)),
            const SizedBox(height: 8),
            Text('Crea o únete a un equipo y juega en mancha.',
                style: AppTypography.bodySmall(muted)),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CreateGroupScreen()),
                );
                if (mounted) {
                  ref.read(friendsGroupsProvider.notifier).refreshAll();
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text('Crear grupo', style: AppTypography.labelLarge(isDark ? JuegaColors.darkPrimary : JuegaColors.darkPrimary)),
              ),
            ),
          ],
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: GestureDetector(
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CreateGroupScreen()),
                  );
                  if (mounted) {
                    ref.read(friendsGroupsProvider.notifier).refreshAll();
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: accent.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: accent, size: 20),
                      const SizedBox(width: 8),
                      Text('Crear grupo', style: AppTypography.labelLarge(accent)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MainShell.navBarInset(context)),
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
    );
  }
}

class _GroupCard extends StatelessWidget {
  final VGroup group;
  final VoidCallback onTap;

  const _GroupCard({required this.group, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text  = isDark ? JuegaColors.darkPrimary  : JuegaColors.lightPrimary;
    final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    final roleLabel = switch (group.myRole) {
      'group_admin' => 'Admin',
      'co_admin' => 'Co-Admin',
      _ => 'Member',
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface).withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: (isDark ? JuegaColors.darkBorder : JuegaColors.lightBorder).withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: accent.withValues(alpha: 0.1),
                image: group.coverUrl != null && group.coverUrl!.isNotEmpty
                    ? DecorationImage(image: CachedNetworkImageProvider(group.coverUrl!), fit: BoxFit.cover)
                    : null,
              ),
              child: group.coverUrl == null || group.coverUrl!.isEmpty
                  ? Icon(Icons.groups, color: accent, size: 28)
                  : null,
            ),
            const SizedBox(width: 14),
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(roleLabel, style: AppTypography.labelSmall(accent)),
            ),
          ],
        ),
      ),
    );
  }
}
