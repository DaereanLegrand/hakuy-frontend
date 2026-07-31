import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/main_shell.dart';
import '../providers/friends_groups_provider.dart';
import '../services/social_service.dart';
import '../widgets/partial_data_banner.dart';
import '../../../shared/models/profile.dart';
import 'search_screen.dart';
import 'requests_screen.dart';
import 'public_profile_screen.dart';
import 'blocked_users_screen.dart';

class FriendsTab extends ConsumerStatefulWidget {
  const FriendsTab({super.key});

  @override
  ConsumerState<FriendsTab> createState() => _FriendsTabState();
}

class _FriendsTabState extends ConsumerState<FriendsTab> {
  final Map<String, Profile?> _profileCache = {};

  Future<Profile?> _getProfile(String userId) async {
    if (_profileCache.containsKey(userId)) return _profileCache[userId];
    final profile = await SocialService().getUserProfile(userId);
    _profileCache[userId] = profile;
    return profile;
  }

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
        final pendingCount = state.friendRequests.where((r) => r.isReceived).length + state.groupInvites.length;

        return RefreshIndicator(
          onRefresh: () => ref.read(friendsGroupsProvider.notifier).refreshFriends(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // [S-SOC-004] Non-blocking notice when some data failed to load.
              if (state.warnings.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, AppSpacing.sm),
                  sliver: SliverToBoxAdapter(
                    child: PartialDataBanner(warnings: state.warnings),
                  ),
                ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _ActionTile(
                              icon: Icons.search,
                              label: l10n.search,
                              accent: accent,
                              muted: muted,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm + 4),
                          Expanded(
                            child: _ActionTile(
                              icon: Icons.people,
                              label: l10n.requests,
                              accent: accent,
                              muted: muted,
                              badge: pendingCount > 0 ? pendingCount : null,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const RequestsScreen()),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm + 4),
                          Expanded(
                            child: _ActionTile(
                              icon: Icons.block,
                              label: l10n.blocked,
                              accent: accent,
                              muted: muted,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const BlockedUsersScreen()),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
              ),
              if (state.friends.isEmpty)
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.people_outline, size: AppIconSizes.xxl, color: muted),
                        const SizedBox(height: AppSpacing.sm + 4),
                        Text(l10n.noFriends, style: AppTypography.bodyMedium(muted)),
                        const SizedBox(height: AppSpacing.sm),
                        Text(l10n.noFriendsHint,
                            style: AppTypography.bodySmall(muted)),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, MainShell.navBarInset(context)),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) {
                        final friend = state.friends[i];
                        final userId = friend.userId;
                        final friendshipId = friend.friendshipId;
                        return _FriendListTile(
                          userId: userId,
                          friendshipId: friendshipId,
                          getProfile: _getProfile,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => PublicProfileScreen(userId: userId),
                              ),
                            );
                          },
                          onRemove: () async {
                            await ref.read(friendsGroupsProvider.notifier).removeFriend(friendshipId);
                          },
                        );
                      },
                      childCount: state.friends.length,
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

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final Color muted;
  final VoidCallback? onTap;
  final int? badge;

  const _ActionTile({
    required this.icon,
    required this.label,
    required this.accent,
    required this.muted,
    this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 6),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: accent, size: AppSpacing.lg - 2),
                const SizedBox(height: AppSpacing.xs + 2),
                Text(label, style: AppTypography.labelMedium(accent)),
              ],
            ),
            if (badge != null)
              Positioned(
                right: 6,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: JuegaColors.error,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$badge',
                    style: AppTypography.labelSmall(JuegaColors.darkPrimary),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FriendListTile extends StatelessWidget {
  final String userId;
  final String friendshipId;
  final Future<Profile?> Function(String) getProfile;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _FriendListTile({
    required this.userId,
    required this.friendshipId,
    required this.getProfile,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.juegaColors;
    final accent = colors.accent;
    final text  = colors.primary;
    final muted = colors.textMuted;

    return FutureBuilder<Profile?>(
      future: getProfile(userId),
      builder: (context, snapshot) {
        final profile = snapshot.data;
        final displayName = profile?.displayName ?? l10n.user;
        final avatarUrl = profile?.avatarUrl;

        return GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.all(AppSpacing.sm + 4),
            decoration: BoxDecoration(
              color: colors.surface.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: accent.withValues(alpha: 0.15),
                  backgroundImage: avatarUrl != null && avatarUrl.isNotEmpty
                      ? CachedNetworkImageProvider(avatarUrl)
                      : null,
                  child: avatarUrl == null || avatarUrl.isEmpty
                      ? Text(displayName.isNotEmpty ? displayName[0].toUpperCase() : '?',
                            style: AppTypography.labelLarge(accent))
                      : null,
                ),
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Text(displayName, style: AppTypography.bodyMedium(text)),
                ),
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_horiz, color: muted),
                  onSelected: (v) {
                    if (v == 'remove') onRemove();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(value: 'remove', child: Text(l10n.removeFriend, style: AppTypography.bodyMedium(JuegaColors.error))),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


