import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/router/app_router.dart';
import '../providers/alleycat_mode_provider.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';
import 'alleycat_bolt.dart';

// [ALLC-SHELL] AlleyCat's entry point and immersive-mode helpers. The map owns
// the *placement* of the entry button; every AlleyCat-specific decision (where
// the rally opens, whether the shell is currently owned by a rally) lives here
// so the map screen stays free of AlleyCat branch logic.

/// Opens AlleyCat on the home screen. An active run resumes straight into its
/// rally (the home map gains the AlleyCat chrome); otherwise the hub opens so
/// the rider can pick one. The mode is presentation only — the home map/NavBar
/// are replaced and restored, never a separate screen.
void openAlleyCatShell(BuildContext context, WidgetRef ref) {
  final run = ref.read(alleycatRunProvider);
  if (run != null && !run.finished && !run.abandoned && run.eventId.isNotEmpty) {
    for (final info in ref.read(alleycatEventsProvider).value ?? const []) {
      if (info.event.id == run.eventId) {
        ref.read(alleycatModeProvider.notifier).enter(info.event);
        context.go(Routes.map);
        return;
      }
    }
  }
  context.push(Routes.alleycat);
}

// [ALLC-024] AlleyCatEntryButton — round ⚡ button that opens the AlleyCat
// chrome. Mirrors the Start/Stop circle language but floats top-right under the
// HUD with the same edge inset (AppSpacing.lg - 4).
class AlleyCatEntryButton extends StatelessWidget {
  final VoidCallback onTap;
  const AlleyCatEntryButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Tooltip(
      message: 'AlleyCat',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: 0.9),
            shape: BoxShape.circle,
            border:
                Border.all(color: colors.accent.withValues(alpha: 0.5), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: colors.accent.withValues(alpha: 0.18),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: const Center(child: AlleyCatBolt(size: 26)),
        ),
      ),
    );
  }
}
