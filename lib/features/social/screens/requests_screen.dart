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
import '../../../shared/models/friend_request.dart';
import '../../../shared/models/group_invite.dart';
import '../providers/friends_groups_provider.dart';
import '../widgets/partial_data_banner.dart';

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
      ref.invalidate(friendsGroupsProvider);
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final friendsAsync = ref.watch(friendsGroupsProvider);
    final state = friendsAsync.asData?.value ?? const FriendsGroupsState();
    final colors = context.juegaColors;
    final bg     = colors.background;
    final accent = colors.accent;
    final muted  = colors.textMuted;
    final text   = colors.primary;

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
              padding: const EdgeInsets.fromLTRB(AppSpacing.xs, AppSpacing.sm + 4, AppSpacing.lg - 4, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: accent),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(l10n.requestsTitle, style: AppTypography.headlineMedium(text)),
                ],
              ),
            ),
            // [S-SOC-004] Non-blocking notice when some data failed to load.
            if (state.warnings.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: PartialDataBanner(warnings: state.warnings),
              ),
            ],
            const SizedBox(height: AppSpacing.sm + 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
              child: Container(
                decoration: BoxDecoration(
                  color: colors.surface.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: TabBar(
                  controller: _tabCtrl,
                  indicator: BoxDecoration(
                    color: accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.md + 2),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: accent,
                  unselectedLabelColor: muted,
                  labelStyle: AppTypography.labelLarge(accent),
                  unselectedLabelStyle: AppTypography.labelMedium(muted),
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  tabs: [
                    Tab(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Text(l10n.tabReceived, softWrap: false),
                          if (received.isNotEmpty)
                            Positioned(
                              right: -12,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(
                                  color: colors.error,
                                  borderRadius: BorderRadius.circular(AppRadius.sm),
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
                    Tab(text: l10n.tabSent),
                    Tab(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Text(l10n.tabInvitations, softWrap: false),
                          if (invites.isNotEmpty)
                            Positioned(
                              right: -12,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(
                                  color: colors.error,
                                  borderRadius: BorderRadius.circular(AppRadius.sm),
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
            const SizedBox(height: AppSpacing.sm + 4),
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
    final l10n = AppLocalizations.of(context);
    Widget content;
    if (items.isEmpty) {
      content = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [SizedBox(height: MediaQuery.of(context).size.height * 0.4, child: Center(child: Text(l10n.noPendingRequests, style: AppTypography.bodyMedium(muted))))],
      );
    } else {
      content = ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final r = items[i];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.all(AppSpacing.sm + 6),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(AppRadius.card),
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
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Text(r.username ?? l10n.user, style: AppTypography.bodyMedium(text)),
                ),
                GestureDetector(
                  onTap: ref.read(friendsGroupsProvider.notifier).isProcessing(r.friendshipId)
                      ? null
                      : () async {
                          await ref.read(friendsGroupsProvider.notifier).declineFriendRequest(r.friendshipId);
                        },
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: JuegaColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                    ),
                    child: ref.read(friendsGroupsProvider.notifier).isProcessing(r.friendshipId)
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: JuegaColors.error))
                        : const Icon(Icons.close, color: JuegaColors.error, size: AppIconSizes.md),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                GestureDetector(
                  onTap: ref.read(friendsGroupsProvider.notifier).isProcessing(r.friendshipId)
                      ? null
                      : () async {
                          await ref.read(friendsGroupsProvider.notifier).acceptFriendRequest(r.friendshipId);
                        },
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: JuegaColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                    ),
                    child: ref.read(friendsGroupsProvider.notifier).isProcessing(r.friendshipId)
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: JuegaColors.success))
                        : const Icon(Icons.check, color: JuegaColors.success, size: AppIconSizes.md),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () async { ref.invalidate(friendsGroupsProvider); },
      child: content,
    );
  }

  Widget _buildSentTab(List<FriendRequest> items, Color muted, Color text) {
    final l10n = AppLocalizations.of(context);
    Widget content;
    if (items.isEmpty) {
      content = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [SizedBox(height: MediaQuery.of(context).size.height * 0.4, child: Center(child: Text(l10n.noSentRequests, style: AppTypography.bodyMedium(muted))))],
      );
    } else {
      content = ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final r = items[i];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.all(AppSpacing.sm + 6),
            decoration: BoxDecoration(
              color: muted.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(AppRadius.card),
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
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.username ?? l10n.user, style: AppTypography.bodyMedium(text)),
                      Text(l10n.pendingDot, style: AppTypography.bodySmall(muted)),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: ref.read(friendsGroupsProvider.notifier).isProcessing(r.friendshipId)
                      ? null
                      : () async {
                          await ref.read(friendsGroupsProvider.notifier).cancelFriendRequest(r.friendshipId);
                        },
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: JuegaColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                    ),
                    child: ref.read(friendsGroupsProvider.notifier).isProcessing(r.friendshipId)
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: JuegaColors.error))
                        : const Icon(Icons.close, color: JuegaColors.error, size: AppIconSizes.md),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () async { ref.invalidate(friendsGroupsProvider); },
      child: content,
    );
  }

  Widget _buildInvitesTab(List<GroupInvite> items, Color accent, Color muted, Color text) {
    final l10n = AppLocalizations.of(context);
    Widget content;
    if (items.isEmpty) {
      content = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [SizedBox(height: MediaQuery.of(context).size.height * 0.4, child: Center(child: Text(l10n.noInvitations, style: AppTypography.bodyMedium(muted))))],
      );
    } else {
      content = ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final inv = items[i];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.all(AppSpacing.sm + 6),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.sm + 6),
                  ),
                  child: Icon(Icons.groups, color: accent, size: AppIconSizes.lg),
                ),
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Text(inv.groupName ?? '', style: AppTypography.bodyMedium(text)),
                ),
                GestureDetector(
                  onTap: ref.read(friendsGroupsProvider.notifier).isProcessing(inv.membershipId)
                      ? null
                      : () async {
                          await ref.read(friendsGroupsProvider.notifier).declineGroupInvite(inv.membershipId);
                        },
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: JuegaColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                    ),
                    child: ref.read(friendsGroupsProvider.notifier).isProcessing(inv.membershipId)
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: JuegaColors.error))
                        : const Icon(Icons.close, color: JuegaColors.error, size: AppIconSizes.md),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                GestureDetector(
                  onTap: ref.read(friendsGroupsProvider.notifier).isProcessing(inv.membershipId)
                      ? null
                      : () async {
                          await ref.read(friendsGroupsProvider.notifier).acceptGroupInvite(inv.membershipId);
                        },
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: JuegaColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                    ),
                    child: ref.read(friendsGroupsProvider.notifier).isProcessing(inv.membershipId)
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: JuegaColors.success))
                        : const Icon(Icons.check, color: JuegaColors.success, size: AppIconSizes.md),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () async { ref.invalidate(friendsGroupsProvider); },
      child: content,
    );
  }
}
