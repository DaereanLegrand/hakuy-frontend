import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/friends_groups_provider.dart';
import '../models/social_models.dart';

class RequestsScreen extends ConsumerStatefulWidget {
  const RequestsScreen({super.key});

  @override
  ConsumerState<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends ConsumerState<RequestsScreen> with TickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(friendsGroupsProvider.notifier).refreshAll();
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(friendsGroupsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;

    final received = state.friendRequests.where((r) => r.isReceived).toList();
    final sent = state.friendRequests.where((r) => !r.isReceived).toList();
    final invites = state.groupInvites;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 12, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: accent),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text('Solicitudes', style: AppTypography.headlineMedium(text)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TabBar(
                  controller: _tabCtrl,
                  indicator: BoxDecoration(
                    color: accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: JuegaColors.transparent,
                  labelColor: accent,
                  unselectedLabelColor: muted,
                  labelStyle: AppTypography.labelLarge(accent),
                  unselectedLabelStyle: AppTypography.labelMedium(muted),
                  padding: const EdgeInsets.all(4),
                  tabs: [
                    Tab(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Text('Recibidas', softWrap: false),
                          if (received.isNotEmpty)
                            Positioned(
                              right: -12,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(
                                  color: JuegaColors.error,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${received.length}',
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const Tab(text: 'Enviadas'),
                    Tab(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Text('Invitaciones', softWrap: false),
                          if (invites.isNotEmpty)
                            Positioned(
                              right: -12,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(
                                  color: JuegaColors.error,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${invites.length}',
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  _buildReceivedTab(received, accent, muted, text),
                  _buildSentTab(sent, muted, text),
                  _buildInvitesTab(invites, accent, muted, text),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceivedTab(List<FriendRequest> items, Color accent, Color muted, Color text) {
    if (items.isEmpty) {
      return Center(child: Text('No tienes solicitudes pendientes', style: AppTypography.bodyMedium(muted)));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final r = items[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: accent.withValues(alpha: 0.15),
                backgroundImage: r.avatarUrl != null && r.avatarUrl!.isNotEmpty
                    ? CachedNetworkImageProvider(r.avatarUrl!)
                    : null,
                child: r.avatarUrl == null || r.avatarUrl!.isEmpty
                    ? Text((r.username ?? '?')[0].toUpperCase(), style: AppTypography.labelLarge(accent))
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(r.username ?? 'Usuario', style: AppTypography.bodyMedium(text)),
              ),
              GestureDetector(
                onTap: () => ref.read(friendsGroupsProvider.notifier).declineFriendRequest(r.friendshipId),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: JuegaColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.close, color: JuegaColors.error, size: 20),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => ref.read(friendsGroupsProvider.notifier).acceptFriendRequest(r.friendshipId),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: JuegaColors.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.check, color: JuegaColors.success, size: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSentTab(List<FriendRequest> items, Color muted, Color text) {
    if (items.isEmpty) {
      return Center(child: Text('No tienes solicitudes enviadas', style: AppTypography.bodyMedium(muted)));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final r = items[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: muted.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: muted.withValues(alpha: 0.15),
                backgroundImage: r.avatarUrl != null && r.avatarUrl!.isNotEmpty
                    ? CachedNetworkImageProvider(r.avatarUrl!)
                    : null,
                child: r.avatarUrl == null || r.avatarUrl!.isEmpty
                    ? Text((r.username ?? '?')[0].toUpperCase(), style: AppTypography.labelLarge(muted))
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.username ?? 'Usuario', style: AppTypography.bodyMedium(text)),
                    Text('Pendiente...', style: AppTypography.bodySmall(muted)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => ref.read(friendsGroupsProvider.notifier).cancelFriendRequest(r.friendshipId),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: JuegaColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.close, color: JuegaColors.error, size: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInvitesTab(List<GroupInvite> items, Color accent, Color muted, Color text) {
    if (items.isEmpty) {
      return Center(child: Text('No tienes invitaciones', style: AppTypography.bodyMedium(muted)));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final inv = items[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.groups, color: accent, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(inv.groupName, style: AppTypography.bodyMedium(text)),
                    Text('Rol: ${inv.role}', style: AppTypography.bodySmall(muted)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => ref.read(friendsGroupsProvider.notifier).declineGroupInvite(inv.membershipId),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: JuegaColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.close, color: JuegaColors.error, size: 20),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => ref.read(friendsGroupsProvider.notifier).acceptGroupInvite(inv.membershipId),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: JuegaColors.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.check, color: JuegaColors.success, size: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
