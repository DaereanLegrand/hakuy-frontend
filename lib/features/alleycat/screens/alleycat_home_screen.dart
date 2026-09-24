import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/alleycat_event.dart';
import '../../../shared/models/alleycat_run.dart';
import '../../../shared/services/clock_sync_service.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/widgets/hakuy_error_view.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/alleycat_config_providers.dart';
import '../providers/alleycat_mode_provider.dart';
import '../providers/alleycat_providers.dart';
import '../providers/roles_provider.dart';
import '../widgets/alleycat_bolt.dart';

final _log = AppLogger('AlleyCatHome');

// [ALLC-ROLE] Staff events for the caller — powers the header entry when the
// user is not an admin. RLS returns only the caller's own staff rows.
class AlleyCatStaffEventEntry {
  const AlleyCatStaffEventEntry({required this.eventId, required this.name});

  final String eventId;
  final String name;
}

final myStaffEventsProvider =
    FutureProvider.autoDispose<List<AlleyCatStaffEventEntry>>((ref) async {
  final uid = SupabaseConfig.currentUser?.id;
  if (uid == null) return const [];

  try {
    final rows = (await SupabaseConfig.client
        .from(SupabaseSchema.alleycatEventStaff)
        .select('${SupabaseSchema.colEventId}, '
            '${SupabaseSchema.alleycatEvents}(${SupabaseSchema.colName})')
        .eq(SupabaseSchema.colUserId, uid)) as List<dynamic>?;

    final entries = <AlleyCatStaffEventEntry>[];
    for (final row in rows ?? []) {
      if (row is! Map<String, dynamic>) continue;
      final eventId = row[SupabaseSchema.colEventId] as String?;
      if (eventId == null || eventId.isEmpty) continue;
      final event = row[SupabaseSchema.alleycatEvents];
      final name =
          event is Map ? (event[SupabaseSchema.colName] as String? ?? '') : '';
      entries.add(AlleyCatStaffEventEntry(eventId: eventId, name: name));
    }
    return entries;
  } catch (e, st) {
    _log.error('my staff events fetch error', e, st);
    return const [];
  }
});

// [ALLC-018]
class AlleyCatHomeScreen extends ConsumerWidget {
  const AlleyCatHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final eventsAsync = ref.watch(alleycatEventsProvider);
    // [ALLC-SEC-005] Status uses the server-synced clock, never the device's.
    final live = ref.watch(clockSyncProvider).serverNow();
    // [ALLC-QR] Backend-open window starts `activationMinutes` before
    // `starts_at`. Null while app_config loads, so a live pre-start event is
    // never mislabeled "finished" during the load.
    final activationMinutes =
        ref.watch(alleycatActivationMinutesProvider).value;
    // [ALLC-ROLE] Admin console / staff scanner entry points.
    final isAdmin = ref.watch(isAdminProvider);
    final staffEvents = ref.watch(myStaffEventsProvider).value ??
        const <AlleyCatStaffEventEntry>[];

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, AppSpacing.lg, AppSpacing.md, 0),
              child: Row(
                children: [
                  const AlleyCatBolt(size: AppIconSizes.lg),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(l10n.alleycatTitle,
                        style: AppTypography.headlineLarge(colors.primary)),
                  ),
                  if (isAdmin)
                    IconButton(
                      tooltip: l10n.alleycatAdminEntry,
                      icon: Icon(Icons.admin_panel_settings_outlined,
                          color: colors.accentForeground),
                      onPressed: () => context.push(Routes.adminAlleycat),
                    )
                  else if (staffEvents.isNotEmpty)
                    IconButton(
                      tooltip: l10n.alleycatStaffEntry,
                      icon: Icon(Icons.qr_code_scanner,
                          color: colors.accentForeground),
                      onPressed: () => _openStaffEntry(context, staffEvents),
                    ),
                  IconButton(
                    icon: Icon(Icons.close, color: colors.textMuted),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text(l10n.alleycatTagline,
                  style: AppTypography.bodySmall(colors.textMuted)),
            ).animate().fadeIn().slideY(begin: 0.05),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: eventsAsync.when(
                loading: () => Center(
                  child: CircularProgressIndicator(
                    color: colors.accentForeground,
                  ),
                ),
                error: (e, _) => Center(
                  child: HakuyErrorView(
                    message: e.toAppError().message,
                    onRetry: () => ref.invalidate(alleycatEventsProvider),
                  ),
                ),
                data: (infos) {
                  if (infos.isEmpty) {
                    return Center(
                      child: Text(l10n.alleycatNoEvents,
                          style: AppTypography.bodyMedium(colors.textMuted)),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async =>
                        ref.invalidate(alleycatEventsProvider),
                    color: colors.accentForeground,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.xl),
                      itemCount: infos.length,
                      itemBuilder: (context, i) {
                        final info = infos[i];
                        return _EventCard(
                          info: info,
                          serverNow: live,
                          activationMinutes: activationMinutes,
                          // [ALLC-SHELL] Selecting an event enters AlleyCat mode
                          // on the home map instead of a standalone map screen.
                          // Pop back to the map that is already mounted under
                          // this hub — `go('/map')` rebuilt the shell/map and
                          // re-fetched every tile.
                          onTap: () {
                            debugPrint('[EventShell] select event=${info.event.id} '
                                'canPop=${context.canPop()}');
                            ref
                                .read(eventModeProvider.notifier)
                                .enter(info.event);
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              context.go(Routes.map);
                            }
                          },
                        )
                            .animate(delay: Duration(milliseconds: i * 60))
                            .fadeIn()
                            .slideY(begin: 0.05);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final AlleyCatEventInfo info;
  final DateTime serverNow;
  final int? activationMinutes;
  final VoidCallback onTap;

  const _EventCard({
    required this.info,
    required this.serverNow,
    required this.activationMinutes,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final e = info.event;
    final myRun = info.myRun;
    // Only a terminal status or a passed `ends_at` is "finished". Before the
    // activation config loads, a live event that is not over is treated as
    // open rather than blocked/mislabeled.
    final isDraft = e.status == 'draft';
    final isTerminal = e.status == 'finished' || e.status == 'cancelled';
    final isOver = !serverNow.isBefore(e.endsAt);
    final activation = activationMinutes;
    final bool live;
    final String statusLabel;
    if (isDraft) {
      live = false;
      statusLabel = l10n.alleycatNotOpen;
    } else if (isTerminal || isOver) {
      live = false;
      statusLabel = l10n.alleycatFinished;
    } else if (activation == null) {
      live = true;
      statusLabel = l10n.alleycatLive;
    } else {
      live = e.isOpenAt(serverNow, activationMinutes: activation);
      statusLabel = live ? l10n.alleycatLive : l10n.alleycatNotOpen;
    }

    final myRunLabel = myRun == null
        ? null
        : myRun.isFinished
            ? l10n.alleycatMyRunFinished(_fmt(myRun.totalSeconds ?? 0))
            : l10n.alleycatMyRunActive;

    final chipColor = live ? colors.accentForeground : colors.textMuted;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: GestureDetector(
        onTap: onTap,
        child: PremiumCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          borderRadius: AppRadius.xl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: chipColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(statusLabel,
                        style: AppTypography.labelSmall(chipColor)),
                  ),
                  const Spacer(),
                  if (myRunLabel != null)
                    Flexible(
                      child: Text(myRunLabel,
                          style: AppTypography.labelSmall(colors.textMuted),
                          overflow: TextOverflow.ellipsis),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm + 4),
              Text(e.name, style: AppTypography.headlineSmall(colors.primary)),
              if (e.description?.isNotEmpty == true) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(e.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySmall(colors.textMuted)),
              ],
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${l10n.alleycatStations(info.checkpointCount)} • '
                '${_window(e, l10n)}',
                style: AppTypography.labelSmall(colors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _window(AlleyCatEvent e, AppLocalizations l10n) {
    final from = e.startsAt.toLocal();
    final to = e.endsAt.toLocal();
    return '${_d(from)} → ${_d(to)}';
  }

  String _d(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final day = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$m/$day $h:$min';
  }
}

String _fmt(int totalSeconds) {
  final h = totalSeconds ~/ 3600;
  final m = (totalSeconds % 3600) ~/ 60;
  final s = totalSeconds % 60;
  final mm = m.toString().padLeft(2, '0');
  final ss = s.toString().padLeft(2, '0');
  return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
}

// [ALLC-ROLE] One staff event opens the scanner directly; several are listed in
// a small sheet so the caller picks where they are working.
void _openStaffEntry(
    BuildContext context, List<AlleyCatStaffEventEntry> events) {
  if (events.length == 1) {
    context.push(Routes.alleycatStaffFor(events.first.eventId));
    return;
  }
  final l10n = AppLocalizations.of(context);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.hakuyColors.background,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(
              l10n.alleycatStaffEvents,
              style: AppTypography.headlineSmall(context.hakuyColors.primary),
            ),
          ),
          for (final event in events)
            ListTile(
              leading: Icon(Icons.qr_code_scanner,
                  color: context.hakuyColors.accentForeground),
              title: Text(
                  event.name.isEmpty ? l10n.alleycatEventFallback : event.name,
                  style: AppTypography.bodyMedium(context.hakuyColors.primary)),
              onTap: () {
                Navigator.of(ctx).pop();
                context.push(Routes.alleycatStaffFor(event.eventId));
              },
            ),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    ),
  );
}
