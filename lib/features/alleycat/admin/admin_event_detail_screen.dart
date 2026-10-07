import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/models/alleycat_event_stats.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../../shared/widgets/hakuy_error_view.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/alleycat_admin_providers.dart';
import '../providers/alleycat_run_provider.dart' show formatElapsed;
import 'widgets/checkpoint_editor_sheet.dart';
import 'widgets/staff_picker_sheet.dart';

/// [ALLC-009] Read-only admin view of a single event. Every value is rendered
/// as text; edit affordances (header + checkpoints) only exist while the event
/// is a `draft`, while staff add/remove stays available in `draft` and `live`.
class AdminAlleyCatEventDetailScreen extends ConsumerWidget {
  const AdminAlleyCatEventDetailScreen({super.key, required this.eventId});

  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final statsAsync = ref.watch(alleycatEventStatsProvider(eventId));
    final stats = statsAsync.value;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.primary,
        title: Text(l10n.alleycatAdminEventDetailTitle),
        actions: _appBarActions(context, ref, stats),
      ),
      body: statsAsync.when(
        loading: () => Center(
          child: CircularProgressIndicator(color: colors.accentForeground),
        ),
        error: (e, _) => Center(
          child: HakuyErrorView(
            message: e.toAppError().message,
            onRetry: () => ref.invalidate(alleycatEventStatsProvider(eventId)),
          ),
        ),
        data: (stats) => _body(context, ref, stats),
      ),
    );
  }

  List<Widget> _appBarActions(
    BuildContext context,
    WidgetRef ref,
    AlleyCatEventStats? stats,
  ) {
    if (stats == null || !stats.isOk) return const [];
    final event = stats.event;
    if (event == null) return const [];
    final l10n = AppLocalizations.of(context);
    return [
      if (event.qrEnabled)
        IconButton(
          tooltip: l10n.alleycatScanTitle,
          icon: const Icon(Icons.qr_code_scanner),
          onPressed: () => context.push(Routes.alleycatStaffFor(eventId)),
        ),
      if (event.status == 'draft')
        IconButton(
          tooltip: l10n.alleycatAdminEditEvent,
          icon: const Icon(Icons.edit_outlined),
          onPressed: () => context.push(Routes.adminAlleycatEventFor(eventId)),
        ),
    ];
  }

  Widget _body(BuildContext context, WidgetRef ref, AlleyCatEventStats stats) {
    final l10n = AppLocalizations.of(context);

    if (!stats.isOk || stats.event == null) {
      final message = switch (stats.status) {
        'not_found' => l10n.alleycatEventNotFound,
        'not_staff' => l10n.alleycatStaffNotStaff,
        _ => l10n.alleycatAdminEventsLoadError(''),
      };
      return Center(
        child: HakuyErrorView(
          message: message,
          onRetry: () => ref.invalidate(alleycatEventStatsProvider(eventId)),
        ),
      );
    }

    final event = stats.event!;
    final isDraft = event.status == 'draft';
    final canManageStaff = isDraft || event.status == 'live';

    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.xxl),
      children: [
        _eventMeta(context, event),
        const SizedBox(height: AppSpacing.xl),
        _staffSection(context, ref, stats, canManageStaff),
        const SizedBox(height: AppSpacing.xl),
        _registeredSection(context, stats),
        const SizedBox(height: AppSpacing.xl),
        _standingsSection(context, stats),
        const SizedBox(height: AppSpacing.xl),
        _checkpointsSection(context, ref, stats, isDraft),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }

  // ── Event meta (text only) ──────────────────────────────────────────────────

  Widget _eventMeta(BuildContext context, AlleyCatStatsEvent event) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return PremiumCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppRadius.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(event.name, style: AppTypography.headlineSmall(colors.primary)),
          if (event.description != null && event.description!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(event.description!,
                style: AppTypography.bodyMedium(colors.textMuted)),
          ],
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Icon(Icons.schedule, size: 16, color: colors.textMuted),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  '${_fmt(event.startsAt, l10n)} → ${_fmt(event.endsAt, l10n)}',
                  style: AppTypography.bodySmall(colors.textMuted),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              _chip(_statusLabel(event.status, l10n),
                  _statusColor(event.status, colors)),
              _chip(
                event.qrEnabled
                    ? l10n.alleycatAdminQrActive
                    : l10n.alleycatAdminQrInactive,
                event.qrEnabled ? colors.accentForeground : colors.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Staff ───────────────────────────────────────────────────────────────────

  Widget _staffSection(
    BuildContext context,
    WidgetRef ref,
    AlleyCatEventStats stats,
    bool canManageStaff,
  ) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final checkpointNames = {
      for (final cp in stats.checkpoints) cp.id: cp.name,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          title: l10n.alleycatAdminStaffSection,
          addTooltip: l10n.alleycatAdminAdd,
          onAdd: canManageStaff ? () => _addStaff(context, ref, stats) : null,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (stats.staff.isEmpty)
          Text(l10n.alleycatAdminNoStaff,
              style: AppTypography.bodySmall(colors.textMuted))
        else
          for (final member in stats.staff)
            _StaffTile(
              member: member,
              checkpointName: member.checkpointId == null
                  ? null
                  : checkpointNames[member.checkpointId],
              canRemove: canManageStaff,
              onRemove: () => _removeStaff(context, ref, member),
            ),
      ],
    );
  }

  // ── Registered ──────────────────────────────────────────────────────────────

  Widget _registeredSection(BuildContext context, AlleyCatEventStats stats) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(title: l10n.alleycatAdminRegisteredSection),
        const SizedBox(height: AppSpacing.sm),
        if (stats.registered.isEmpty)
          Text(l10n.alleycatAdminNoRegistered,
              style: AppTypography.bodySmall(colors.textMuted))
        else
          for (final player in stats.registered)
            _PlayerTile(
              name: player.displayName ?? player.userId,
              avatarUrl: player.avatarUrl,
              trailing: player.isAbandoned
                  ? l10n.alleycatAdminStatusAbandoned
                  : player.totalSeconds != null
                      ? formatElapsed(Duration(seconds: player.totalSeconds!))
                      : l10n.alleycatAdminInProgress,
              finished: player.totalSeconds != null,
              abandoned: player.isAbandoned,
            ),
      ],
    );
  }

  // ── Standings ───────────────────────────────────────────────────────────────

  Widget _standingsSection(BuildContext context, AlleyCatEventStats stats) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final finished = stats.standings.where((s) => s.isFinished).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(title: l10n.alleycatRankTitle),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.alleycatStats(stats.registered.length, finished),
            style: AppTypography.labelSmall(colors.textMuted)),
        const SizedBox(height: AppSpacing.sm),
        if (stats.standings.isEmpty)
          Text(l10n.alleycatNoFinishers,
              style: AppTypography.bodySmall(colors.textMuted))
        else
          for (final standing in stats.standings)
            _StandingTile(
              rank: standing.rank,
              name: standing.displayName ?? standing.userId,
              avatarUrl: standing.avatarUrl,
              trailing: standing.totalSeconds != null
                  ? formatElapsed(Duration(seconds: standing.totalSeconds!))
                  : l10n.alleycatAdminInProgress,
              finished: standing.isFinished,
            ),
      ],
    );
  }

  // ── Checkpoints + images ────────────────────────────────────────────────────

  Widget _checkpointsSection(
    BuildContext context,
    WidgetRef ref,
    AlleyCatEventStats stats,
    bool editable,
  ) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          title: l10n.alleycatAdminStationsSection,
          addTooltip: l10n.alleycatAdminAdd,
          onAdd: editable ? () => _addCheckpoint(context, ref, stats) : null,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (stats.checkpoints.isEmpty)
          Text(l10n.alleycatAdminNoStations,
              style: AppTypography.bodySmall(colors.textMuted))
        else
          for (final cp in stats.checkpoints)
            _CheckpointTile(
              checkpoint: cp,
              qrEnabled: stats.event?.qrEnabled ?? false,
              editable: editable,
              onEdit: () => _editCheckpoint(context, ref, cp,
                  routeType: stats.event?.routeType ?? 'loop'),
              onDelete: () => _deleteCheckpoint(context, ref, cp),
            ),
      ],
    );
  }

  // ── Mutations (draft header/checkpoints, draft|live staff) ─────────────────

  AlleyCatCheckpoint _asCheckpoint(AlleyCatStatsCheckpoint cp) {
    final hasLocation = cp.latitude != null && cp.longitude != null;
    return AlleyCatCheckpoint(
      id: cp.id,
      eventId: eventId,
      name: cp.name,
      description: cp.description,
      imageUrl: cp.imageUrl,
      location: hasLocation ? LatLng(cp.latitude!, cp.longitude!) : null,
      radiusM: cp.radiusM,
      sortOrder: cp.sortOrder,
      isStart: cp.isStart,
      isFinish: cp.isFinish,
      isActive: cp.isActive,
    );
  }

  Future<void> _addCheckpoint(
    BuildContext context,
    WidgetRef ref,
    AlleyCatEventStats stats,
  ) async {
    final nextOrder = stats.checkpoints.isEmpty
        ? 0
        : stats.checkpoints
                .map((c) => c.sortOrder)
                .reduce((a, b) => a > b ? a : b) +
            1;
    final saved = await showCheckpointEditorSheet(
      context,
      eventId: eventId,
      defaultSortOrder: nextOrder,
      routeType: stats.event?.routeType ?? 'loop',
    );
    if (saved == true) ref.invalidate(alleycatEventStatsProvider(eventId));
  }

  Future<void> _editCheckpoint(
    BuildContext context,
    WidgetRef ref,
    AlleyCatStatsCheckpoint cp, {
    String routeType = 'loop',
  }) async {
    final saved = await showCheckpointEditorSheet(
      context,
      eventId: eventId,
      defaultSortOrder: cp.sortOrder,
      checkpoint: _asCheckpoint(cp),
      routeType: routeType,
    );
    if (saved == true) ref.invalidate(alleycatEventStatsProvider(eventId));
  }

  Future<void> _deleteCheckpoint(
    BuildContext context,
    WidgetRef ref,
    AlleyCatStatsCheckpoint cp,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatAdminDeleteCheckpointTitle,
      message: l10n.alleycatAdminDeleteCheckpointMessage(cp.name),
      confirmText: l10n.delete,
      cancelText: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true || !context.mounted) return;
    final result =
        await ref.read(alleycatEventAdminProvider).deleteCheckpoint(cp.id);
    if (!context.mounted) return;
    if (result.isOk) {
      ref.invalidate(alleycatEventStatsProvider(eventId));
    } else {
      _snack(context, l10n.alleycatAdminDeleteCheckpointFailed);
    }
  }

  Future<void> _addStaff(
    BuildContext context,
    WidgetRef ref,
    AlleyCatEventStats stats,
  ) async {
    final checkpoints = stats.checkpoints.map(_asCheckpoint).toList();
    final assigned = await showStaffPickerSheet(
      context,
      eventId: eventId,
      checkpoints: checkpoints,
    );
    if (assigned == true) ref.invalidate(alleycatEventStatsProvider(eventId));
  }

  Future<void> _removeStaff(
    BuildContext context,
    WidgetRef ref,
    AlleyCatStatsStaff member,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatAdminRemoveStaffTitle,
      message: l10n.alleycatAdminRemoveStaffMessage(
          member.displayName ?? l10n.alleycatAdminThisUser),
      confirmText: l10n.alleycatAdminRemove,
      cancelText: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true || !context.mounted) return;
    final result = await ref
        .read(alleycatEventAdminProvider)
        .removeStaff(eventId: eventId, userId: member.userId);
    if (!context.mounted) return;
    if (result.isOk) {
      ref.invalidate(alleycatEventStatsProvider(eventId));
    } else {
      _snack(context, l10n.alleycatAdminRemoveStaffFailed);
    }
  }

  void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

// ── Section scaffolding ────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.onAdd,
    this.addTooltip,
  });

  final String title;
  final VoidCallback? onAdd;
  final String? addTooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Row(
      children: [
        Expanded(
          child:
              Text(title, style: AppTypography.headlineSmall(colors.primary)),
        ),
        if (onAdd != null)
          IconButton(
            tooltip: addTooltip,
            icon:
                Icon(Icons.add_circle_outline, color: colors.accentForeground),
            onPressed: onAdd,
          ),
      ],
    );
  }
}

// ── Rows ───────────────────────────────────────────────────────────────────────

class _StaffTile extends StatelessWidget {
  const _StaffTile({
    required this.member,
    required this.checkpointName,
    required this.canRemove,
    required this.onRemove,
  });

  final AlleyCatStatsStaff member;
  final String? checkpointName;
  final bool canRemove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final scopeLabel = member.scope == 'all'
        ? l10n.alleycatAdminScopeAll
        : (checkpointName == null
            ? l10n.alleycatAdminScopeStation
            : l10n.alleycatAdminScopeStationNamed(checkpointName!));
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: colors.border.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            _Avatar(
                url: member.avatarUrl,
                fallback: member.displayName ?? member.userId),
            const SizedBox(width: AppSpacing.sm + 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(member.displayName ?? member.userId,
                      style: AppTypography.bodyLarge(colors.primary)),
                  Text(scopeLabel,
                      style: AppTypography.labelSmall(colors.textMuted)),
                ],
              ),
            ),
            if (canRemove)
              IconButton(
                icon: Icon(Icons.person_remove_outlined, color: colors.error),
                onPressed: onRemove,
              ),
          ],
        ),
      ),
    );
  }
}

class _PlayerTile extends StatelessWidget {
  const _PlayerTile({
    required this.name,
    required this.avatarUrl,
    required this.trailing,
    required this.finished,
    this.abandoned = false,
  });

  final String name;
  final String? avatarUrl;
  final String trailing;
  final bool finished;
  final bool abandoned;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          _Avatar(url: avatarUrl, fallback: name),
          const SizedBox(width: AppSpacing.sm + 4),
          Expanded(
            child: Text(name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyMedium(colors.primary)),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            trailing,
            style: AppTypography.labelSmall(abandoned
                ? colors.error
                : finished
                    ? colors.success
                    : colors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _StandingTile extends StatelessWidget {
  const _StandingTile({
    required this.rank,
    required this.name,
    required this.avatarUrl,
    required this.trailing,
    required this.finished,
  });

  final int rank;
  final String name;
  final String? avatarUrl;
  final String trailing;
  final bool finished;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: colors.border.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 28,
              child: Text(
                '$rank',
                textAlign: TextAlign.center,
                style: AppTypography.labelLarge(colors.accentForeground),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            _Avatar(url: avatarUrl, fallback: name),
            const SizedBox(width: AppSpacing.sm + 4),
            Expanded(
              child: Text(name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMedium(colors.primary)),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              trailing,
              style: AppTypography.labelSmall(
                  finished ? colors.success : colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckpointTile extends StatelessWidget {
  const _CheckpointTile({
    required this.checkpoint,
    required this.qrEnabled,
    required this.editable,
    required this.onEdit,
    required this.onDelete,
  });

  final AlleyCatStatsCheckpoint checkpoint;
  final bool qrEnabled;
  final bool editable;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final imageUrl = checkpoint.imageUrl == null || checkpoint.imageUrl!.isEmpty
        ? null
        : SupabaseConfig.normalizeStorageUrl(checkpoint.imageUrl);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        onTap: editable ? onEdit : null,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm + 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: colors.border.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: SizedBox(
                  width: 72,
                  height: 56,
                  child: imageUrl == null
                      ? Container(
                          color: colors.surface.withValues(alpha: 0.4),
                          child: Icon(Icons.image_outlined,
                              color: colors.textMuted, size: 22),
                        )
                      : CachedNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          fadeInDuration: const Duration(milliseconds: 200),
                          placeholder: (_, __) => Container(
                            color: colors.surface.withValues(alpha: 0.4),
                          ),
                          errorWidget: (_, __, ___) => Container(
                            color: colors.surface.withValues(alpha: 0.4),
                            child: Icon(Icons.broken_image_outlined,
                                color: colors.textMuted, size: 22),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm + 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (checkpoint.isStart)
                          Padding(
                            padding:
                                const EdgeInsets.only(right: AppSpacing.xs),
                            child: Icon(Icons.flag,
                                size: 14, color: colors.accentForeground),
                          )
                        else if (checkpoint.isFinish)
                          Padding(
                            padding:
                                const EdgeInsets.only(right: AppSpacing.xs),
                            child: Icon(Icons.sports_score,
                                size: 14, color: colors.accentForeground),
                          ),
                        Expanded(
                          child: Text(checkpoint.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodyLarge(colors.primary)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.alleycatAdminCheckpointMeta(
                        checkpoint.radiusM.round(),
                        checkpoint.sortOrder,
                        _qrLabel(qrEnabled, l10n),
                      ),
                      style: AppTypography.labelSmall(colors.textMuted),
                    ),
                  ],
                ),
              ),
              if (editable)
                IconButton(
                  icon: Icon(Icons.delete_outline, color: colors.error),
                  onPressed: onDelete,
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _qrLabel(bool enabled, AppLocalizations l10n) =>
      enabled ? l10n.alleycatQrRequireInline : l10n.alleycatQrDisableInline;
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.url, required this.fallback});

  final String? url;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final normalized = url == null || url!.isEmpty
        ? null
        : SupabaseConfig.normalizeStorageUrl(url);
    return CircleAvatar(
      radius: 18,
      backgroundColor: colors.accent.withValues(alpha: 0.15),
      backgroundImage:
          normalized == null ? null : CachedNetworkImageProvider(normalized),
      child: normalized != null
          ? null
          : Text(
              fallback.isEmpty ? '?' : fallback[0].toUpperCase(),
              style: AppTypography.labelMedium(colors.accentForeground),
            ),
    );
  }
}

// ── Small helpers ───────────────────────────────────────────────────────────────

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
      return colors.error;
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

String _fmt(DateTime? dt, AppLocalizations l10n) {
  if (dt == null) return l10n.alleycatAdminNoDate;
  final d = dt.toLocal();
  final mo = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  final h = d.hour.toString().padLeft(2, '0');
  final m = d.minute.toString().padLeft(2, '0');
  return '$mo/$day $h:$m';
}
