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

/// Opens AlleyCat on the home screen. An active run resumes straight into its
/// rally (the home map gains the AlleyCat chrome). A non-admin, non-staff rider
/// with exactly one event enters it directly — the hub would be a pointless
/// one-row detour. Otherwise the hub opens so the rider can pick one. The mode
/// is presentation only — the home map/NavBar are replaced and restored, never
/// a separate screen.
Future<void> openEventShell(BuildContext context, WidgetRef ref) async {
  final run = ref.read(alleycatRunProvider);
  debugPrint('[EventShell] open: run=${run?.runId} event=${run?.eventId} '
      'finished=${run?.finished} abandoned=${run?.abandoned} '
      'canPop=${context.canPop()}');
  if (run != null && !run.finished && !run.abandoned && run.eventId.isNotEmpty) {
    for (final info in ref.read(alleycatEventsProvider).value ?? const []) {
      if (info.event.id == run.eventId) {
        debugPrint('[EventShell] resuming active run -> enter + go(/map)');
        ref.read(eventModeProvider.notifier).enter(info.event);
        context.go(Routes.map);
        return;
      }
    }
  }

  // [ALLC-ROLE] Skip the hub when there is exactly one event to show. The map
  // is already mounted under this call, so entering the mode is enough.
  final single = await _singleEventToEnter(ref);
  if (single != null) {
    debugPrint('[EventShell] single event -> direct enter ${single.event.id}');
    ref.read(eventModeProvider.notifier).enter(single.event);
    return;
  }

  if (!context.mounted) return;
  debugPrint('[EventShell] pushing event hub');
  context.push(Routes.alleycat);
}

// Resolves roles (awaiting the first fetch) and staff grants, then returns the
// one visible event to enter directly, or null when the hub should open. Admin
// or any staff grant keeps the hub so those entry points stay reachable. A
// roles or events failure returns null so the hub can surface the error.
Future<AlleyCatEventInfo?> _singleEventToEnter(WidgetRef ref) async {
  final rolesAsync = ref.read(userRolesProvider);
  final roles = rolesAsync.value ?? await _rolesOrNull(ref);
  if (roles == null || roles.contains(AppRole.admin)) return null;

  final staff = await ref.read(myStaffEventsProvider.future);
  if (staff.isNotEmpty) return null;

  final List<AlleyCatEventInfo> events;
  try {
    events = await ref.read(alleycatEventsProvider.future);
  } catch (_) {
    return null;
  }
  return events.length == 1 ? events.first : null;
}

Future<Set<AppRole>?> _rolesOrNull(WidgetRef ref) async {
  try {
    return await ref.read(userRolesProvider.future);
  } catch (_) {
    return null;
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
