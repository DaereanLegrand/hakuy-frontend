import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/constants/supabase_schema.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/main_shell.dart';
import '../../../shared/utils/time_obfuscation.dart';
import '../../profile/widgets/ride_detail_sheet.dart';
import '../../../shared/models/feed_item.dart';
import '../providers/social_feed_provider.dart';
import '../providers/friends_groups_provider.dart';
import '../providers/friend_profile_provider.dart';
import '../widgets/ride_route_preview.dart';
import 'friends_tab.dart';
import 'groups_tab.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> with TickerProviderStateMixin {
  final _log = AppLogger('FeedScreen');
  static const _tabCount = 3;

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabCount, vsync: this, initialIndex: 0);
    _tabController.addListener(_onTabChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(friendsGroupsProvider);
    });
    _log.info('loaded');
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    _log.info('destroyed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    final bg     = colors.background;
    final muted  = colors.textMuted;
    final accent = colors.accent;

    final friendsState = ref.watch(friendsGroupsProvider).asData?.value ?? const FriendsGroupsState();
    final pendingCount = friendsState.friendRequests.where((r) => r.isReceived).length + friendsState.groupInvites.length;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.lg - 4, AppSpacing.lg - 4, 0),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.feedTitle, style: AppTypography.displayMedium(accent)),
                      Text(l10n.feedSubtitle, style: AppTypography.bodySmall(muted)),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
              child: Container(
                decoration: BoxDecoration(
                  color: colors.surface.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: TabBar(
                  controller: _tabController,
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
                    Tab(text: l10n.tabFeed),
                    Tab(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Text(l10n.tabFriends, softWrap: false),
                          if (pendingCount > 0 && _tabController.index != 1)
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
                                  '$pendingCount',
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Tab(text: l10n.tabGroups),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 4),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _FeedContent(muted: muted, accent: accent),
                  FriendsTab(),
                  GroupsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedContent extends ConsumerWidget {
  final Color muted;
  final Color accent;
  const _FeedContent({required this.muted, required this.accent});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final feedAsync = ref.watch(socialFeedProvider);

    return feedAsync.when(
      loading: () => Center(child: CircularProgressIndicator(color: accent)),
      error: (e, _) => Center(child: Text(l10n.feedError(e.toAppError().message), style: AppTypography.bodyMedium(muted))),
      data: (feed) {
        final items = feed.items;
        final hasMore = feed.hasMore;

        if (items.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(socialFeedProvider.notifier).refresh();
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: Center(
                    child: Text(l10n.noActivity, style: AppTypography.bodyMedium(muted)),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await ref.read(socialFeedProvider.notifier).refresh();
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, MainShell.navBarInset(context)),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) {
                      if (i >= items.length) {
                        if (hasMore) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            ref.read(socialFeedProvider.notifier).loadMore();
                          });
                        }
                        return hasMore
                            ? Padding(
                                padding: const EdgeInsets.all(AppSpacing.md),
                                child: Center(child: CircularProgressIndicator(color: accent)),
                              )
                            : const SizedBox.shrink();
                      }
                      final item = items[i];
                      final colors = context.hakuyColors;
                      return _FeedCard(
                        item: item,
                        colors: colors,
                        accent: accent,
                        onTapRide: item.type == 'ride_complete'
                            ? () => showRideDetail(context, ref, item.payload['ride_id'] as String)
                            : null,
                      ).animate(delay: Duration(milliseconds: (i % 20) * 80)).fadeIn().slideY(begin: 0.1, curve: Curves.easeOutCubic);
                    },
                    childCount: items.length + 1,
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

class _FeedCard extends ConsumerWidget {
  final FeedItem item;
  final HakuyColorScheme colors;
  final Color accent;
  final VoidCallback? onTapRide;

  const _FeedCard({required this.item, required this.colors, required this.accent, this.onTapRide});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n    = AppLocalizations.of(context);
    final text    = colors.primary;
    final muted   = colors.textMuted;
    final cardAccent = item.accentColor;

    // [PRIV-010] Feed is a public view: obfuscate the post time by the POST
    // AUTHOR's timeObfuscationMinutes setting (deterministic per item.id seed).
    // Defaults to the app default when the author's profile cannot be loaded.
    final authorObfuscationMinutes =
        ref.watch(friendProfileProvider(item.userId)).value
                ?.timeObfuscationMinutes ??
            AppConstants.defaultTimeObfuscationMinutes;

    final obfuscatedTime = TimeObfuscation.obfuscate(
      original: item.createdAt,
      obfuscationMinutes: authorObfuscationMinutes,
      stabilitySeed: item.id,
    );
    final timeAgo = _formatTimeAgo(obfuscatedTime, l10n);

    return GestureDetector(
      onTap: onTapRide,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: PremiumCard(
          padding: EdgeInsets.zero,
          borderRadius: AppRadius.xxl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    if (item.avatarUrl != null)
                      ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: item.avatarUrl!,
                          width: AppSpacing.avatar,
                          height: AppSpacing.avatar,
                          fit: BoxFit.cover,
                          placeholder: (_, _) => CircleAvatar(backgroundColor: cardAccent.withValues(alpha: 0.1), radius: 20),
                          errorWidget: (_, _, _) => CircleAvatar(backgroundColor: cardAccent.withValues(alpha: 0.1), radius: 20, child: Text(item.emoji)),
                        ),
                      )
                    else
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: cardAccent.withValues(alpha: 0.1),
                        child: Text(item.emoji, style: const TextStyle(fontSize: 18)),
                      ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: AppTypography.bodyMedium(text),
                              children: [
                                TextSpan(
                                  text: '${item.displayName ?? (item.handle != null && item.handle!.isNotEmpty ? '@${item.handle}' : l10n.anonymous)} ',
                                  style: AppTypography.labelLarge(accent),
                                ),
                                TextSpan(text: item.buildActionText(l10n)),
                              ],
                            ),
                          ),
                          Text(timeAgo, style: AppTypography.bodySmall(muted)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (item.type == 'ride_complete' &&
                  (item.payload['ride_id'] as String? ?? '').isNotEmpty)
                // [E2EE-D5] Only public routes are renderable for others. A
                // friends/only_me ride is E2EE and only the owner/friend can
                // decrypt it, so non-public feed items show a non-geographic
                // card instead of a map preview.
                if (item.visibility == SupabaseSchema.visibilityPublic)
                  Container(
                    height: 160,
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      color: colors.surface.withValues(alpha: 0.3),
                    ),
                    child: RideRoutePreview(
                      rideId: item.payload['ride_id'] as String,
                    ),
                  )
                else
                  Container(
                    height: 72,
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      color: colors.surface.withValues(alpha: 0.3),
                      border: Border.all(color: colors.border),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock_outline, size: AppIconSizes.md, color: muted),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            l10n.feedPrivateRoute,
                            style: AppTypography.bodySmall(muted),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    _IconButton(icon: Icons.favorite_border, label: '0', muted: muted),
                    const SizedBox(width: AppSpacing.md),
                    _IconButton(icon: Icons.chat_bubble_outline, label: '0', muted: muted),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // [FEED-009]
  String _formatTimeAgo(DateTime dt, AppLocalizations l10n) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inDays > 0) return l10n.timeAgoDays('${diff.inDays}');
    if (diff.inHours > 0) return l10n.timeAgoHours('${diff.inHours}');
    if (diff.inMinutes > 0) return l10n.timeAgoMinutes('${diff.inMinutes}');
    return l10n.timeAgoNow;
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color muted;

  const _IconButton({required this.icon, required this.label, required this.muted});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: muted, size: AppIconSizes.md),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTypography.labelSmall(muted)),
      ],
    );
  }
}
