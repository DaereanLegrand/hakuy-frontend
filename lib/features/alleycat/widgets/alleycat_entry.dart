import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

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
/// with exactly one event enters it directly — the lone event behaves as if its
/// card was tapped, with no hub detour and no extra interaction. Otherwise the
/// hub opens so the rider can pick one.
///
/// The events/roles/staff providers are lazy: the map warms them when it opens,
/// but a cold tap still resolves them here (via [onResolving] feedback) instead
/// of bouncing the rider through a one-row hub. The mode is presentation only —
/// the home map/NavBar are replaced and restored, never a separate screen.
///
/// [onResolving] is invoked with `true` only when this tap has to await the
/// network, so the caller can show a loading overlay without flashing it on the
/// cached fast path.
Future<void> openEventShell(
  BuildContext context,
  WidgetRef ref, {
  void Function(bool resolving)? onResolving,
}) async {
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

    // [ALLC-ROLE] Resolve the visible events (cached or awaited) so a lone
    // event can be entered directly. A cold resolve re-fetches; the map
    // normally keeps this warm.
    var events = ref.read(alleycatEventsProvider).value;
    var eventsFresh = false;
    if (events == null) {
      onResolving?.call(true);
      try {
        events = await ref.read(alleycatEventsProvider.future);
        eventsFresh = true;
      } catch (e) {
        debugPrint('[EventShell] events resolve failed: $e');
        events = null;
      } finally {
        onResolving?.call(false);
      }
    }

    // A failed, empty or multi-event list still opens the hub (which surfaces
    // the error and lets the rider pick). Only a lone event bypasses it.
    if (events == null || events.length != 1) {
      if (!context.mounted) return;
      await _openHub(context, ref, eventsFresh: eventsFresh);
      return;
    }

    final single = events.first;
    var roles = ref.read(userRolesProvider).value;
    var staff = ref.read(myStaffEventsProvider).value;
    if (roles == null || staff == null) {
      onResolving?.call(true);
      try {
        roles ??= await ref.read(userRolesProvider.future);
        staff ??= await ref.read(myStaffEventsProvider.future);
      } catch (e) {
        debugPrint('[EventShell] roles/staff resolve failed: $e');
        roles = null;
        staff = null;
      } finally {
        onResolving?.call(false);
      }
    }

    // [ALLC-ROLE] Admin and staff keep the hub so those entry points stay
    // reachable; everyone else with exactly one event enters it directly — the
    // same end-state as tapping that event's lone card.
    if (roles != null &&
        staff != null &&
        !roles.contains(AppRole.admin) &&
        staff.isEmpty) {
      debugPrint('[EventShell] single event -> direct enter ${single.event.id}');
      ref.read(eventModeProvider.notifier).enter(single.event);
      return;
    }

    if (!context.mounted) return;
    await _openHub(context, ref, eventsFresh: eventsFresh);
  } finally {
    _opening = false;
  }
}

Future<void> _openHub(
  BuildContext context,
  WidgetRef ref, {
  required bool eventsFresh,
}) async {
  if (!context.mounted) return;
  debugPrint('[EventShell] pushing event hub');
  // Force the hub to pull the current events unless this tap already fetched
  // them: a cached-empty list must not hide a newly-created event.
  if (!eventsFresh) ref.invalidate(alleycatEventsProvider);
  await context.push(Routes.alleycat);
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
      message: AppLocalizations.of(context).alleycatTitle,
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
