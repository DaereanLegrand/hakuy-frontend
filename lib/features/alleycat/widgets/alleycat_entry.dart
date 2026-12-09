import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/models/app_role.dart';
import '../providers/alleycat_mode_provider.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';
import '../providers/alleycat_staff_providers.dart';
import '../providers/roles_provider.dart';
import 'alleycat_bolt.dart';

// [ALLC-SHELL] AlleyCat's entry point and immersive-mode helpers. The map owns
// the *placement* of the entry button; every AlleyCat-specific decision (where
// the rally opens, whether the shell is currently owned by a rally) lives here
// so the map screen stays free of AlleyCat branch logic.

/// Re-entrancy guard: opening is async (navigation + lazy fetch), so a rapid
/// double-tap used to push the hub twice (screens stacking). While a hub is on
/// top the guard stays set, so only one shell ever opens.
bool _opening = false;

/// Opens AlleyCat on the home screen. An active run resumes straight into its
/// rally (the home map gains the AlleyCat chrome). A non-admin, non-staff rider
/// with exactly one cached event enters it directly. Otherwise the hub opens
/// and fetches the events from the server lazily. The mode is presentation
/// only — the home map/NavBar are replaced and restored, never a separate
/// screen.
Future<void> openEventShell(BuildContext context, WidgetRef ref) async {
  if (_opening) return;
  _opening = true;
  try {
    final run = ref.read(alleycatRunProvider);
    debugPrint('[EventShell] open: run=${run?.runId} event=${run?.eventId} '
        'finished=${run?.finished} abandoned=${run?.abandoned} '
        'canPop=${context.canPop()}');

    // Resume an active run from the cached event list — never await the network
    // here, that was the tap-lag source.
    if (run != null &&
        !run.finished &&
        !run.abandoned &&
        run.eventId.isNotEmpty) {
      for (final info in ref.read(alleycatEventsProvider).value ?? const []) {
        if (info.event.id == run.eventId) {
          debugPrint('[EventShell] resuming active run -> enter + go(/map)');
          ref.read(eventModeProvider.notifier).enter(info.event);
          context.go(Routes.map);
          return;
        }
      }
    }

    // [ALLC-ROLE] Direct-entry only when roles, staff and events are already
    // cached: the hub is a pointless one-row detour for a lone event, but the
    // tap must never block on those fetches.
    final events = ref.read(alleycatEventsProvider).value;
    final roles = ref.read(userRolesProvider).value;
    final staff = ref.read(myStaffEventsProvider).value;
    if (events != null &&
        roles != null &&
        staff != null &&
        !roles.contains(AppRole.admin) &&
        staff.isEmpty &&
        events.length == 1) {
      debugPrint('[EventShell] single cached event -> direct enter '
          '${events.first.event.id}');
      ref.read(eventModeProvider.notifier).enter(events.first.event);
      return;
    }

    if (!context.mounted) return;
    debugPrint('[EventShell] pushing event hub (lazy server fetch)');
    // Force the hub to pull the current events: a cached-empty list must not
    // hide a newly-created event, and nothing is fetched until this tap.
    ref.invalidate(alleycatEventsProvider);
    await context.push(Routes.alleycat);
  } finally {
    _opening = false;
  }
}

// [ALLC-024] EventEntryButton — round cat button that opens the AlleyCat
// chrome. Mirrors the Start/Stop circle language but floats top-right under the
// HUD with the same edge inset (AppSpacing.lg - 4).
class EventEntryButton extends StatelessWidget {
  final VoidCallback onTap;
  const EventEntryButton({super.key, required this.onTap});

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
