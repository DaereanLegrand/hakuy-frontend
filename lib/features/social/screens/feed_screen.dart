import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/action_button.dart';
import '../../profile/widgets/ride_detail_sheet.dart';
import '../providers/social_feed_provider.dart';
import '../widgets/ride_route_preview.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: FeedScreen loaded');
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: FeedScreen destroyed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(socialFeedProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    // Fetch on first build only
    if (!state.initialized && state.items.isEmpty && !state.loading && state.error == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(socialFeedProvider.notifier).fetchFeed();
      });
    }

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Juega!', style: AppTypography.displayMedium(accent)),
                        Text('Actividad de la comunidad', style: AppTypography.bodySmall(muted)),
                      ],
                    ),
                    const Spacer(),
                    _NotificationBell(muted: muted),
                  ],
                ),
              ),
            ),
            if (!state.initialized || (state.loading && state.items.isEmpty))
              SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(color: accent),
                ),
              )
            else if (state.error != null && state.items.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Text('Error: ${state.error}', style: AppTypography.bodyMedium(muted)),
                ),
              )
            else if (state.items.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Text('Aún no hay actividad', style: AppTypography.bodyMedium(muted)),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) {
                      if (i >= state.items.length) {
                        // Load more trigger / loading indicator
                        if (state.hasMore) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            ref.read(socialFeedProvider.notifier).loadMore();
                          });
                        }
                        return state.hasMore
                            ? Padding(
                                padding: const EdgeInsets.all(16),
                                child: Center(child: CircularProgressIndicator(color: accent)),
                              )
                            : const SizedBox.shrink();
                      }
                      final item = state.items[i];
                      return _FeedCard(
                        item: item,
                        isDark: isDark,
                        accent: accent,
                        onTapRide: item.type == 'ride_complete'
                            ? () => showRideDetail(context, ref, item.payload['ride_id'] as String)
                            : null,
                      ).animate(delay: Duration(milliseconds: (i % 20) * 80)).fadeIn().slideY(begin: 0.1, curve: Curves.easeOutCubic);
                    },
                    childCount: state.items.length + 1,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  final Color muted;
  const _NotificationBell({required this.muted});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(Icons.notifications_outlined, color: muted, size: 28),
        Positioned(
          right: 2,
          top: 2,
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: JuegaColors.error,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    ).animate(onPlay: (c) => c.repeat(reverse: true))
     .shimmer(duration: 2.seconds, delay: 5.seconds);
  }
}

class _FeedCard extends StatelessWidget {
  final FeedItem item;
  final bool isDark;
  final Color accent;
  final VoidCallback? onTapRide;

  const _FeedCard({required this.item, required this.isDark, required this.accent, this.onTapRide});

  @override
  Widget build(BuildContext context) {
    final text    = isDark ? JuegaColors.darkPrimary   : JuegaColors.lightPrimary;
    final muted   = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final cardAccent = item.accentColor;

    final timeAgo = _formatTimeAgo(item.createdAt);

    return GestureDetector(
      onTap: onTapRide,
      child: Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: PremiumCard(
        padding: EdgeInsets.zero,
        borderRadius: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (item.avatarUrl != null)
                    ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: item.avatarUrl!,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => CircleAvatar(backgroundColor: cardAccent.withValues(alpha: 0.1), radius: 20),
                        errorWidget: (_, __, ___) => CircleAvatar(backgroundColor: cardAccent.withValues(alpha: 0.1), radius: 20, child: Text(item.emoji)),
                      ),
                    )
                  else
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: cardAccent.withValues(alpha: 0.1),
                      child: Text(item.emoji, style: const TextStyle(fontSize: 18)),
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: AppTypography.bodyMedium(text),
                            children: [
                              TextSpan(
                                text: '${item.displayName ?? 'Anónimo'} ',
                                style: AppTypography.labelLarge(accent),
                              ),
                              TextSpan(text: item.actionText),
                            ],
                          ),
                        ),
                        Text('$timeAgo • Arequipa, PE', style: AppTypography.bodySmall(muted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content Area
            if (item.type == 'prisma_earned')
              Container(
                height: 160,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: (isDark ? JuegaColors.darkSurfaceAlt : JuegaColors.lightSurfaceAlt).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        Icons.diamond_outlined,
                        color: muted.withValues(alpha: 0.3),
                        size: 48,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: RadialGradient(
                            colors: [
                              cardAccent.withValues(alpha: 0.2),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ).animate(onPlay: (c) => c.repeat())
                       .shimmer(duration: 2.seconds),
                    ),
                  ],
                ),
              )
            else if (item.type == 'minigame_won')
              Container(
                height: 120,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: (isDark ? JuegaColors.darkSurfaceAlt : JuegaColors.lightSurfaceAlt).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Icon(Icons.emoji_events, color: cardAccent.withValues(alpha: 0.5), size: 48),
                ),
              )
            else
              Container(
                height: 160,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 12),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: (isDark ? JuegaColors.darkSurfaceAlt : JuegaColors.lightSurfaceAlt).withValues(alpha: 0.5),
                ),
                child: RideRoutePreview(
                  rideId: item.payload['ride_id'] as String? ?? '',
                ),
              ),

            // Actions
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _IconButton(icon: Icons.favorite_border, label: '0', muted: muted),
                  const SizedBox(width: 16),
                  _IconButton(icon: Icons.chat_bubble_outline, label: '0', muted: muted),
                  const Spacer(),
                  if (item.type == 'prisma_earned')
                    JuegaActionButton(
                      label: 'Ver Prisma',
                      onTap: () {},
                      color: cardAccent,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }

  // [FEED-009] _formatTimeAgo — renders a relative time string ("hace X min", "hace X h") for feed item timestamps.
  String _formatTimeAgo(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inDays > 0) return 'Hace ${diff.inDays}d';
    if (diff.inHours > 0) return 'Hace ${diff.inHours}h';
    if (diff.inMinutes > 0) return 'Hace ${diff.inMinutes}m';
    return 'Ahora';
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
        Icon(icon, color: muted, size: 20),
        const SizedBox(width: 4),
        Text(label, style: AppTypography.labelSmall(muted)),
      ],
    );
  }
}
