import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';

class MainShell extends ConsumerWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final location = GoRouterState.of(context).matchedLocation;

    int _selectedIndex(String loc) {
      if (loc.startsWith(Routes.map))         return 0;
      if (loc.startsWith(Routes.feed))        return 1;
      if (loc.startsWith(Routes.leaderboard)) return 2;
      if (loc.startsWith(Routes.profile))     return 3;
      if (loc.startsWith(Routes.settings))    return 4;
      return 0;
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: _JuegaNavBar(
        selectedIndex: _selectedIndex(location),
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

class _JuegaNavBar extends StatelessWidget {
  final int selectedIndex;
  final void Function(int) onTap;
  const _JuegaNavBar({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted    : JuegaColors.lightTextMuted;
    final bg     = isDark ? JuegaColors.darkSurface       : JuegaColors.lightSurface;

    const icons = [
      (Icons.map_outlined,         Icons.map),
      (Icons.people_outline,       Icons.people),
      (Icons.emoji_events_outlined, Icons.emoji_events),
      (Icons.person_outline,       Icons.person),
      (Icons.settings_outlined,    Icons.settings),
    ];

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(
          top: BorderSide(
            color: isDark ? JuegaColors.darkBorder : JuegaColors.lightBorder,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(icons.length, (i) {
              final selected = i == selectedIndex;
              return InkWell(
                onTap: () => onTap(i),
                borderRadius: BorderRadius.circular(12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: selected
                      ? BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  child: Icon(
                    selected ? icons[i].$2 : icons[i].$1,
                    color: selected ? accent : muted,
                    size: 24,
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
