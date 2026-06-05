import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../features/social/providers/friends_groups_provider.dart';
import 'premium_card.dart';

class MainShell extends ConsumerWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  /// Returns the bottom inset (system + nav bar visual height) for scrollable content
  /// to avoid being clipped behind the _FloatingNavBar.
  static double navBarInset(BuildContext context) =>
      MediaQuery.of(context).padding.bottom + 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(friendsGroupsProvider.notifier).init();
    final location = GoRouterState.of(context).matchedLocation;

    int selectedIndex(String loc) {
      if (loc.startsWith(Routes.map))         return 0;
      if (loc.startsWith(Routes.feed))        return 1;
      if (loc.startsWith(Routes.leaderboard)) return 2;
      if (loc.startsWith(Routes.profile))     return 3;
      if (loc.startsWith(Routes.settings))    return 4;
      return 0;
    }

    return Scaffold(
      extendBody: true,
      body: child.animate(key: ValueKey(location))
          .fadeIn(duration: 300.ms, curve: Curves.easeOut)
          .slideX(begin: 0.05, end: 0, duration: 300.ms, curve: Curves.easeOut),
      bottomNavigationBar: _FloatingNavBar(
        selectedIndex: selectedIndex(location),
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
    );
  }
}

class _FloatingNavBar extends ConsumerWidget {
  final int selectedIndex;
  final void Function(int) onTap;
  const _FloatingNavBar({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted    : JuegaColors.lightTextMuted;

    final friendsState = ref.watch(friendsGroupsProvider);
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
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: PremiumCard(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          borderRadius: 24,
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
                  duration: 300.ms,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? accent.withValues(alpha: 0.15) : JuegaColors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            selected ? icons[i].$2 : icons[i].$1,
                            color: selected ? accent : muted,
                            size: 24,
                          ),
                          if (isFeed && !isOnFeed && pendingCount > 0)
                            Positioned(
                              right: -8,
                              top: -4,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                decoration: BoxDecoration(
                                  color: JuegaColors.error,
                                  borderRadius: BorderRadius.circular(8),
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
                          margin: const EdgeInsets.only(top: 4),
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: accent,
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
