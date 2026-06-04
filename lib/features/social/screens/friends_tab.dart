import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/main_shell.dart';
import '../providers/friends_groups_provider.dart';
import '../services/social_service.dart';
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
  final Map<String, Map<String, dynamic>?> _profileCache = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(friendsGroupsProvider.notifier).init();
    });
  }

  Future<Map<String, dynamic>?> _getProfile(String userId) async {
    if (_profileCache.containsKey(userId)) return _profileCache[userId];
    final profile = await SocialService().getUserProfile(userId);
    _profileCache[userId] = profile;
    return profile;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(friendsGroupsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final pendingCount = state.friendRequests.where((r) => r.isReceived).length + state.groupInvites.length;

    if (!state.initialized) {
      return Center(child: CircularProgressIndicator(color: accent));
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _ActionTile(
                        icon: Icons.search,
                        label: 'Buscar',
                        accent: accent,
                        muted: muted,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const SearchScreen()),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ActionTile(
                        icon: Icons.people,
                        label: 'Solicitudes',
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
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ActionTile(
                        icon: Icons.block,
                        label: 'Bloqueados',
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
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        if (state.friends.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 48, color: muted),
                const SizedBox(height: 12),
                Text('Aún no tienes amigos', style: AppTypography.bodyMedium(muted)),
                const SizedBox(height: 8),
                Text('Buscar por nombre de usuario y enviar solicitud',
                    style: AppTypography.bodySmall(muted)),
              ],
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, MainShell.navBarInset(context)),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final friend = state.friends[i];
                  final userId = friend['user_id'] as String;
                  final friendshipId = friend['friendship_id'] as String;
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
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: accent, size: 22),
                const SizedBox(height: 6),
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
  final Future<Map<String, dynamic>?> Function(String) getProfile;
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final text  = isDark ? JuegaColors.darkPrimary  : JuegaColors.lightPrimary;
    final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    return FutureBuilder<Map<String, dynamic>?>(
      future: getProfile(userId),
      builder: (context, snapshot) {
        final profile = snapshot.data;
        final displayName = profile?['display_name'] as String? ?? 'Usuario';
        final avatarUrl = profile?['avatar_url'] as String?;

        return GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16),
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
                const SizedBox(width: 12),
                Expanded(
                  child: Text(displayName, style: AppTypography.bodyMedium(text)),
                ),
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_horiz, color: muted),
                  onSelected: (v) {
                    if (v == 'remove') onRemove();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(value: 'remove', child: Text('Eliminar amigo', style: AppTypography.bodyMedium(JuegaColors.error))),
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


