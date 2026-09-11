import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/models/alleycat_event.dart';
import '../providers/alleycat_admin_providers.dart';

// [ALLC-ROLE] Admin console: every AlleyCat event, drafts included.
class AdminAlleyCatScreen extends ConsumerWidget {
  const AdminAlleyCatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final eventsAsync = ref.watch(alleycatAdminEventsProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.primary,
        title: Text(l10n.alleycatAdminTitle,
            style: AppTypography.headlineSmall(colors.primary)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.adminAlleycatEventFor('new')),
        backgroundColor: colors.accent,
        foregroundColor: HakuyColors.darkPrimary,
        icon: const Icon(Icons.add),
        label: Text(l10n.alleycatAdminCreateEvent),
      ),
      body: eventsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(
              l10n.alleycatAdminEventsLoadError('$e'),
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(colors.textMuted),
            ),
          ),
        ),
        data: (events) {
          if (events.isEmpty) {
            return Center(
              child: Text(l10n.alleycatAdminNoEvents,
                  style: AppTypography.bodyMedium(colors.textMuted)),
            );
          }
          return RefreshIndicator(
            color: colors.accentForeground,
            onRefresh: () =>
                ref.read(alleycatAdminEventsProvider.notifier).refresh(),
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md,
                  AppSpacing.lg, AppSpacing.xxl * 2),
              itemCount: events.length,
              itemBuilder: (context, i) => _EventCard(
                event: events[i],
                onTap: () =>
                    context.push(Routes.adminAlleycatEventFor(events[i].id)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onTap});

  final AlleyCatEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final chip = _statusColor(event.status, colors);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: colors.border.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _chip(_statusLabel(event.status, l10n), chip),
                  const SizedBox(width: AppSpacing.sm),
                  if (event.qrEnabled) _chip(l10n.alleycatAdminQrActive, colors.accentForeground),
                  const Spacer(),
                  Icon(Icons.chevron_right, color: colors.textMuted),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(event.name,
                  style: AppTypography.headlineSmall(colors.primary)),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${_fmt(event.startsAt)} → ${_fmt(event.endsAt)}',
                style: AppTypography.labelSmall(colors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(label, style: AppTypography.labelSmall(color)),
    );
  }

  Color _statusColor(String status, HakuyColorScheme colors) {
    switch (status) {
      case 'live':
        return colors.accentForeground;
      case 'cancelled':
        return HakuyColors.error;
      case 'finished':
        return colors.textMuted;
      default:
        return HakuyColors.warning;
    }
  }

  String _statusLabel(String status, AppLocalizations l10n) {
    switch (status) {
      case 'live':
        return l10n.alleycatAdminStatusLive;
      case 'finished':
        return l10n.alleycatAdminStatusFinished;
      case 'cancelled':
        return l10n.alleycatAdminStatusCancelled;
      default:
        return l10n.alleycatAdminStatusDraft;
    }
  }

  String _fmt(DateTime dt) {
    final d = dt.toLocal();
    final mo = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '$mo/$day $h:$m';
  }
}
