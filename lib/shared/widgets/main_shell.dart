import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/router/app_router.dart';
import '../../features/alleycat/providers/alleycat_mode_provider.dart';
import '../../features/social/providers/friends_groups_provider.dart';
import 'premium_card.dart';

// [ALLC-SHELL] Mode-transition choreography. Both motions run [_eventMotion]
// and are strictly sequential: the carousel (map chrome) animates first, then
// the NavBar follows with no overlap, so the two never cross the same edge at
// the same time. The NavBar is held back [_navStagger] inside a [_navSlot].
const _eventMotion = Duration(milliseconds: 300);
const _navStagger = Duration(milliseconds: 300);
const _navSlot = Duration(milliseconds: 600);

class MainShell extends ConsumerWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  static double navBarInset(BuildContext context) =>
      MediaQuery.of(context).padding.bottom + AppSpacing.md + 4;

  static int _selectedIndex(String loc) {
    if (loc.startsWith(Routes.map))         return 0;
    if (loc.startsWith(Routes.feed))        return 1;
    if (loc.startsWith(Routes.leaderboard)) return 2;
    if (loc.startsWith(Routes.profile))     return 3;
    if (loc.startsWith(Routes.settings))    return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).matchedLocation;
    final currentIndex = _selectedIndex(location);

    // [ALLC-SHELL] While a rally is active its carousel replaces the NavBar.
    final alleyCatActive = ref.watch(eventModeProvider).active;

    // Respect reduced-motion accessibility preference
    final prefersReducedMotion = MediaQuery.of(context).disableAnimations;

    // Minimal fade — peer destinations snap in with barely perceptible
    // opacity cross-fade. No spatial motion (no slide, no scale) — tabs
    // have no directional relationship.
    final body = prefersReducedMotion
        ? child
        : child.animate(key: ValueKey(location))
            .fadeIn(duration: 150.ms, curve: Curves.easeOut);

    // [ALLC-SHELL] The carousel animates over [_eventMotion] first; the NavBar
    // then waits [_navStagger] before easing in/out over its own [_eventMotion]
    // — sequential, no intersection. Reduced motion snaps.
    final navMotion = prefersReducedMotion ? Duration.zero : _navSlot;
    final staggerFraction =
        _navStagger.inMilliseconds / _navSlot.inMilliseconds;
    // The NavBar and the rally carousel never animate at the same time: the
    // NavBar plays its half of the slot, the carousel plays the other half.
    // Incoming (forward): stay put for the first half, then ease up into place.
    // Outgoing (reverse): leave over the first half, then stay gone.
    final navCurve = prefersReducedMotion
        ? Curves.linear
        : Interval(staggerFraction, 1.0, curve: Curves.easeOutCubic);

    return Scaffold(
      extendBody: true,
      body: body,
      bottomNavigationBar: AnimatedSwitcher(
        duration: navMotion,
        reverseDuration: navMotion,
        switchInCurve: navCurve,
        switchOutCurve: navCurve,
        transitionBuilder: (child, animation) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        ),
        layoutBuilder: (currentChild, previousChildren) => Stack(
          alignment: Alignment.bottomCenter,
          children: [
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        ),
        child: alleyCatActive
            ? const SizedBox.shrink(key: ValueKey('nav-none'))
            : _FloatingNavBar(
                key: const ValueKey('nav'),
                selectedIndex: currentIndex,
                onTap: (i) {
                  switch (i) {
                    case 0: context.go(Routes.map);
                    case 1: context.go(Routes.feed);
                    case 2: context.go(Routes.leaderboard);
                    case 3: context.go(Routes.profile);
                    case 4: context.go(Routes.settings);
                  }
                },
              ),
      ),
    );
  }
}

class _FloatingNavBar extends ConsumerWidget {
  final int selectedIndex;
  final void Function(int) onTap;
  const _FloatingNavBar({super.key, required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hakuyColors;

    final friendsState = ref.watch(friendsGroupsProvider).when(
      data: (s) => s,
      loading: () => const FriendsGroupsState(),
      error: (_, __) => const FriendsGroupsState(),
    );
    final pendingCount = friendsState.friendRequests.where((r) => r.isReceived).length + friendsState.groupInvites.length;

    final icons = [
      (Icons.map_outlined,         Icons.map),
      (Icons.explore_outlined,     Icons.explore),
      (Icons.emoji_events_outlined, Icons.emoji_events),
      (Icons.person_outline,       Icons.person),
      (Icons.settings_outlined,    Icons.settings),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md + 4),
        child: PremiumCard(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 2),
          borderRadius: AppRadius.xxl,
          blur: 20,
          opacity: 0.1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(icons.length, (i) {
              final selected = i == selectedIndex;
              final isFeed = i == 1;
              final isOnFeed = selectedIndex == 1;
              return GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: AppDurations.normal,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: selected ? colors.accent.withValues(alpha: 0.15) : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            selected ? icons[i].$2 : icons[i].$1,
                            color: selected ? colors.accent : colors.textMuted,
                            size: AppSpacing.lg,
                          ),
                          if (isFeed && !isOnFeed && pendingCount > 0)
                            Positioned(
                              right: -AppSpacing.sm,
                              top: -AppSpacing.xs,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 1),
                                decoration: BoxDecoration(
                                  color: colors.error,
                                  borderRadius: BorderRadius.circular(AppRadius.sm),
                                ),
                                child: Text(
                                  '$pendingCount',
                                  style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (selected)
                        Container(
                          margin: const EdgeInsets.only(top: AppSpacing.xs),
                          width: AppSpacing.xs,
                          height: AppSpacing.xs,
                          decoration: BoxDecoration(
                            color: colors.accent,
                            shape: BoxShape.circle,
                          ),
                        ).animate().scale().fadeIn(),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
