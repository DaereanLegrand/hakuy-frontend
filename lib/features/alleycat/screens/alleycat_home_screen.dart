import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/alleycat_event.dart';
import '../../../shared/models/alleycat_run.dart';
import '../../../shared/services/clock_sync_service.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/alleycat_providers.dart';
import '../widgets/alleycat_bolt.dart';
import 'alleycat_event_screen.dart';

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
                  const AlleyCatBolt(size: 24),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(l10n.alleycatTitle,
                        style: AppTypography.headlineLarge(colors.primary)),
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
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text('${l10n.alleycatLoadError}\n$e',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodySmall(colors.textMuted)),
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
                    color: colors.accent,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.xl),
                      itemCount: infos.length,
                      itemBuilder: (context, i) {
                        final info = infos[i];
                        return _EventCard(
                          info: info,
                          serverNow: live,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  AlleyCatEventScreen(event: info.event),
                            ),
                          ),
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
  final VoidCallback onTap;

  const _EventCard({
    required this.info,
    required this.serverNow,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final e = info.event;
    final myRun = info.myRun;
    final live = e.isLiveAt(serverNow);

    final statusLabel = live
        ? l10n.alleycatLive
        : e.status == 'draft'
            ? l10n.alleycatNotOpen
            : l10n.alleycatFinished;

    final myRunLabel = myRun == null
        ? null
        : myRun.isActive
            ? l10n.alleycatMyRunActive
            : myRun.isFinished
                ? l10n.alleycatMyRunFinished(_fmt(myRun.totalSeconds ?? 0))
                : l10n.alleycatMyRunAbandoned;

    final chipColor = live ? colors.accent : colors.textMuted;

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
