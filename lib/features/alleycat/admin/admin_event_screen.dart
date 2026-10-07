import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/supabase_schema.dart';
import '../../../../core/design_tokens/app_radius.dart';
import '../../../../core/design_tokens/app_spacing.dart';
import '../../../../core/extensions/hakuy_theme_context.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/models/alleycat_checkpoint.dart';
import '../../../../shared/models/alleycat_event.dart';
import '../../../../shared/models/alleycat_event_staff.dart';
import '../../../../shared/services/clock_sync_service.dart';
import '../../../../shared/services/supabase_config.dart';
import '../../../../shared/widgets/hakuy_alert_dialog.dart';
import '../providers/alleycat_admin_providers.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_staff_providers.dart';
import 'widgets/checkpoint_editor_sheet.dart';
import 'widgets/staff_picker_sheet.dart';

final _log = AppLogger('AlleyCatAdminEvent');

/// [ALLC-ROLE] Single event fetch for the editor (list may be stale/partial).
final _adminEventByIdProvider =
    FutureProvider.autoDispose.family<AlleyCatEvent?, String>((ref, id) async {
  try {
    final row = await SupabaseConfig.client
        .from(SupabaseSchema.alleycatEvents)
        .select()
        .eq(SupabaseSchema.colId, id)
        .maybeSingle();
    if (row == null) return null;
    return AlleyCatEvent.fromJson(row);
  } catch (e, st) {
    _log.error('admin event fetch error', e, st);
    rethrow;
  }
});

/// [ALLC-QR] `qr_enabled` is only settable on create or while the event is a
/// draft; the backend ignores it on update for any other status.
bool isQrEditable({required bool isCreate, required String status}) =>
    isCreate || status == 'draft';

/// [ALLC-ROUTE] Route type follows the same create/draft editability rule as QR.
bool isRouteEditable({required bool isCreate, required String status}) =>
    isCreate || status == 'draft';

/// [ALLC-009] A create flow has unsaved input when the user typed a name or
/// description, enabled QR, or moved either date away from the defaults the
/// form opened with. Pure + top-level so it stays unit-testable.
bool hasUnsavedCreateInput({
  required String name,
  required String description,
  required DateTime? startsAt,
  required DateTime? endsAt,
  required DateTime? defaultStartsAt,
  required DateTime? defaultEndsAt,
  required bool qrEnabled,
  String routeType = 'loop',
}) {
  if (name.trim().isNotEmpty) return true;
  if (description.trim().isNotEmpty) return true;
  if (qrEnabled) return true;
  if (routeType != 'loop') return true;
  if (startsAt != null &&
      defaultStartsAt != null &&
      !startsAt.isAtSameMomentAs(defaultStartsAt)) {
    return true;
  }
  if (endsAt != null &&
      defaultEndsAt != null &&
      !endsAt.isAtSameMomentAs(defaultEndsAt)) {
    return true;
  }
  return false;
}

// [ALLC-009] Three-way outcome of the "Save as draft?" prompt.
enum _SaveDraftChoice { save, discard, cancel }

class AdminAlleyCatEventScreen extends ConsumerStatefulWidget {
  const AdminAlleyCatEventScreen({super.key, required this.eventId});

  final String eventId;

  bool get isCreate => eventId == 'new';

  @override
  ConsumerState<AdminAlleyCatEventScreen> createState() =>
      _AdminAlleyCatEventScreenState();
}

class _AdminAlleyCatEventScreenState
    extends ConsumerState<AdminAlleyCatEventScreen> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  DateTime? _startsAt;
  DateTime? _endsAt;
  // Create-mode defaults captured once, so the leave prompt can tell whether
  // the user actually changed the window.
  DateTime? _createDefaultStarts;
  DateTime? _createDefaultEnds;
  bool _qrEnabled = false;
  // [ALLC-ROUTE] 'loop' (finish = start) or 'point_to_point'.
  String _routeType = 'loop';
  bool _initialized = false;
  bool _saving = false;
  bool _publishing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _applyEvent(AlleyCatEvent event) {
    _nameController.text = event.name;
    _descController.text = event.description ?? '';
    _startsAt = event.startsAt.toLocal();
    _endsAt = event.endsAt.toLocal();
    _qrEnabled = event.qrEnabled;
    _routeType = event.routeType;
    _initialized = true;
  }

  Future<void> _pickDateTime({required bool isStart}) async {
    final base = (isStart ? _startsAt : _endsAt) ?? DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: base,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(base),
    );
    if (time == null || !mounted) return;
    final combined =
        DateTime(date.year, date.month, date.day, time.hour, time.minute);
    setState(() {
      if (isStart) {
        _startsAt = combined;
      } else {
        _endsAt = combined;
      }
    });
  }

  String? _validate(AppLocalizations l10n) {
    final name = _nameController.text.trim();
    if (name.isEmpty) return l10n.alleycatAdminNameRequired;
    if (name.length > 80) return l10n.alleycatAdminNameTooLong;
    if (_descController.text.trim().length > 250) {
      return l10n.alleycatAdminDescriptionTooLong;
    }
    final starts = _startsAt;
    final ends = _endsAt;
    if (starts == null || ends == null) {
      return l10n.alleycatAdminDatesRequired;
    }
    if (!ends.isAfter(starts)) return l10n.alleycatAdminEndAfterStart;
    return null;
  }

  // [ALLC-009] Returns true only when the event was persisted (and popped).
  Future<bool> _save() async {
    final l10n = AppLocalizations.of(context);
    final error = _validate(l10n);
    if (error != null) {
      _snack(error);
      return false;
    }
    setState(() => _saving = true);
    final admin = ref.read(alleycatEventAdminProvider);
    final description = _descController.text.trim().isEmpty
        ? null
        : _descController.text.trim();

    if (widget.isCreate) {
      final result = await admin.createEvent(
        name: _nameController.text.trim(),
        description: description,
        startsAt: _startsAt!.toUtc(),
        endsAt: _endsAt!.toUtc(),
        qrEnabled: _qrEnabled,
        routeType: _routeType,
      );
      if (!mounted) return false;
      setState(() => _saving = false);
      if (result.isOk) {
        ref.invalidate(alleycatAdminEventsProvider);
        context.pop();
        return true;
      }
      _snack(l10n.alleycatAdminCreateFailed);
      return false;
    } else {
      final result = await admin.updateEvent(
        eventId: widget.eventId,
        name: _nameController.text.trim(),
        description: description,
        startsAt: _startsAt!.toUtc(),
        endsAt: _endsAt!.toUtc(),
        routeType: _routeType,
      );
      if (!mounted) return false;
      setState(() => _saving = false);
      if (result.isOk) {
        ref.invalidate(alleycatAdminEventsProvider);
        ref.invalidate(_adminEventByIdProvider(widget.eventId));
        ref.invalidate(alleycatEventStatsProvider(widget.eventId));
        context.pop();
        return true;
      }
      _snack(l10n.alleycatAdminSaveFailed);
      return false;
    }
  }

  // ── Create-mode leave guard (Save as draft?) ───────────────────────────────

  bool get _hasUnsavedCreateInput => hasUnsavedCreateInput(
        name: _nameController.text,
        description: _descController.text,
        startsAt: _startsAt,
        endsAt: _endsAt,
        defaultStartsAt: _createDefaultStarts,
        defaultEndsAt: _createDefaultEnds,
        qrEnabled: _qrEnabled,
        routeType: _routeType,
      );

  Future<void> _handleCreatePop() async {
    if (!_hasUnsavedCreateInput) {
      if (mounted) context.pop();
      return;
    }
    final choice = await _showSaveDraftDialog();
    if (!mounted) return;
    switch (choice) {
      case _SaveDraftChoice.save:
        await _save();
      case _SaveDraftChoice.discard:
        if (mounted) context.pop();
      case _SaveDraftChoice.cancel:
      case null:
        break;
    }
  }

  Future<_SaveDraftChoice?> _showSaveDraftDialog() {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return showDialog<_SaveDraftChoice>(
      context: context,
      builder: (ctx) => HakuyAlertDialog(
        title: l10n.alleycatAdminSaveDraftTitle,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.alleycatAdminSaveDraftMessage,
                style: AppTypography.bodyMedium(colors.textMuted)),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => Navigator.pop(ctx, _SaveDraftChoice.discard),
                child: Text(l10n.alleycatAdminSaveDraftDiscard,
                    style: AppTypography.labelMedium(colors.textMuted)),
              ),
            ),
          ],
        ),
        confirmText: l10n.alleycatAdminSaveDraftConfirm,
        cancelText: l10n.cancel,
        onConfirm: () => Navigator.pop(ctx, _SaveDraftChoice.save),
        onCancel: () => Navigator.pop(ctx, _SaveDraftChoice.cancel),
      ),
    );
  }

  Future<void> _publish() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatAdminPublishTitle,
      message: l10n.alleycatAdminPublishMessage,
      confirmText: l10n.alleycatAdminPublish,
      cancelText: l10n.cancel,
    );
    if (confirmed != true || !mounted) return;

    setState(() => _publishing = true);
    final result =
        await ref.read(alleycatEventAdminProvider).publishEvent(widget.eventId);
    if (!mounted) return;
    setState(() => _publishing = false);
    if (result.isOk) {
      ref.invalidate(_adminEventByIdProvider(widget.eventId));
      ref.invalidate(alleycatAdminEventsProvider);
      ref.invalidate(alleycatEventStatsProvider(widget.eventId));
      _snack(l10n.alleycatAdminEventPublished);
    } else {
      _snack(l10n.alleycatAdminPublishFailed);
    }
  }

  Future<void> _addCheckpoint(List<AlleyCatCheckpoint> existing) async {
    final nextOrder = existing.isEmpty
        ? 0
        : existing.map((c) => c.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    final saved = await showCheckpointEditorSheet(
      context,
      eventId: widget.eventId,
      defaultSortOrder: nextOrder,
      routeType: _routeType,
    );
    if (saved == true) {
      ref.invalidate(alleycatCheckpointsProvider(widget.eventId));
      ref.invalidate(alleycatEventStatsProvider(widget.eventId));
    }
  }

  Future<void> _editCheckpoint(AlleyCatCheckpoint checkpoint) async {
    final saved = await showCheckpointEditorSheet(
      context,
      eventId: widget.eventId,
      defaultSortOrder: checkpoint.sortOrder,
      checkpoint: checkpoint,
      routeType: _routeType,
    );
    if (saved == true) {
      ref.invalidate(alleycatCheckpointsProvider(widget.eventId));
      ref.invalidate(alleycatEventStatsProvider(widget.eventId));
    }
  }

  Future<void> _deleteCheckpoint(AlleyCatCheckpoint checkpoint) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatAdminDeleteCheckpointTitle,
      message: l10n.alleycatAdminDeleteCheckpointMessage(checkpoint.name),
      confirmText: l10n.delete,
      cancelText: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true) return;
    final result = await ref
        .read(alleycatEventAdminProvider)
        .deleteCheckpoint(checkpoint.id);
    if (!mounted) return;
    if (result.isOk) {
      ref.invalidate(alleycatCheckpointsProvider(widget.eventId));
      ref.invalidate(alleycatEventStatsProvider(widget.eventId));
    } else {
      _snack(l10n.alleycatAdminDeleteCheckpointFailed);
    }
  }

  Future<void> _addStaff(List<AlleyCatCheckpoint> checkpoints) async {
    final assigned = await showStaffPickerSheet(
      context,
      eventId: widget.eventId,
      checkpoints: checkpoints,
    );
    if (assigned == true) {
      ref.invalidate(eventStaffProvider(widget.eventId));
      ref.invalidate(alleycatEventStatsProvider(widget.eventId));
    }
  }

  Future<void> _removeStaff(AlleyCatEventStaff staff) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.alleycatAdminRemoveStaffTitle,
      message: l10n.alleycatAdminRemoveStaffMessage(
          staff.displayName ?? l10n.alleycatAdminThisUser),
      confirmText: l10n.alleycatAdminRemove,
      cancelText: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true) return;
    final result = await ref
        .read(alleycatEventAdminProvider)
        .removeStaff(eventId: widget.eventId, userId: staff.userId);
    if (!mounted) return;
    if (result.isOk) {
      ref.invalidate(eventStaffProvider(widget.eventId));
      ref.invalidate(alleycatEventStatsProvider(widget.eventId));
    } else {
      _snack(l10n.alleycatAdminRemoveStaffFailed);
    }
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (widget.isCreate) {
      if (!_initialized) {
        // [ALLC-SEC-005] Anchor the default window on the server-synced clock
        // rather than the (possibly skewed) device wall clock.
        final now = ref.read(clockSyncProvider).serverNow().toLocal();
        _startsAt = now;
        _endsAt = now.add(const Duration(hours: 4));
        _createDefaultStarts = _startsAt;
        _createDefaultEnds = _endsAt;
        _initialized = true;
      }
      // [ALLC-009] Never lose a partially-built event: intercept back while
      // there is unsaved input and offer "Save as draft?". After a successful
      // save/`discard` the direct pop bypasses this guard.
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          _handleCreatePop();
        },
        child: _buildScaffold(context,
            isCreate: true, status: 'draft', qrEnabled: false),
      );
    }

    final eventAsync = ref.watch(_adminEventByIdProvider(widget.eventId));
    return eventAsync.when(
      loading: () => Scaffold(
        backgroundColor: context.hakuyColors.background,
        appBar: AppBar(
          backgroundColor: context.hakuyColors.background,
          foregroundColor: context.hakuyColors.primary,
        ),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        backgroundColor: context.hakuyColors.background,
        appBar: AppBar(
          backgroundColor: context.hakuyColors.background,
          foregroundColor: context.hakuyColors.primary,
        ),
        body: Center(
          child: Text(l10n.alleycatEventLoadError('$e'),
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(context.hakuyColors.textMuted)),
        ),
      ),
      data: (event) {
        if (event == null) {
          return Scaffold(
            backgroundColor: context.hakuyColors.background,
            appBar: AppBar(
              backgroundColor: context.hakuyColors.background,
              foregroundColor: context.hakuyColors.primary,
            ),
            body: Center(
              child: Text(l10n.alleycatEventNotFound,
                  style:
                      AppTypography.bodyMedium(context.hakuyColors.textMuted)),
            ),
          );
        }
        if (!_initialized) _applyEvent(event);
        return _buildScaffold(context,
            isCreate: false, status: event.status, qrEnabled: event.qrEnabled);
      },
    );
  }

  Widget _buildScaffold(
    BuildContext context, {
    required bool isCreate,
    required String status,
    required bool qrEnabled,
  }) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.primary,
        title: Text(isCreate
            ? l10n.alleycatAdminNewEvent
            : l10n.alleycatAdminEditEvent),
        actions: [
          if (!isCreate && qrEnabled)
            IconButton(
              tooltip: l10n.alleycatScanTitle,
              icon: const Icon(Icons.qr_code_scanner),
              onPressed: () =>
                  context.push(Routes.alleycatStaffFor(widget.eventId)),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.xxl),
        children: [
          TextField(
            controller: _nameController,
            maxLength: 80,
            style: AppTypography.bodyMedium(colors.primary),
            decoration: _decoration(l10n.alleycatAdminNameLabel, colors),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _descController,
            maxLength: 250,
            maxLines: 3,
            style: AppTypography.bodyMedium(colors.primary),
            decoration: _decoration(l10n.alleycatAdminDescriptionLabel, colors),
          ),
          const SizedBox(height: AppSpacing.sm),
          _dateTile(l10n.alleycatAdminStartLabel, _startsAt,
              () => _pickDateTime(isStart: true), colors),
          const SizedBox(height: AppSpacing.sm),
          _dateTile(l10n.alleycatAdminEndLabel, _endsAt,
              () => _pickDateTime(isStart: false), colors),
          const SizedBox(height: AppSpacing.md),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.alleycatQrRequired,
                style: AppTypography.bodyLarge(colors.primary)),
            subtitle: Text(
              isQrEditable(isCreate: isCreate, status: status)
                  ? l10n.alleycatAdminQrStaffScanHint
                  : l10n.alleycatAdminQrLockedHint,
              style: AppTypography.bodySmall(colors.textMuted),
            ),
            value: _qrEnabled,
            activeThumbColor: colors.accentForeground,
            onChanged: isQrEditable(isCreate: isCreate, status: status)
                ? (value) => setState(() => _qrEnabled = value)
                : null,
          ),
          if (!isQrEditable(isCreate: isCreate, status: status))
            Row(
              children: [
                Icon(Icons.lock, size: 14, color: colors.textMuted),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.alleycatAdminQrLockedNote,
                    style: AppTypography.bodySmall(colors.textMuted),
                  ),
                ),
              ],
            ),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.alleycatAdminRouteType,
              style: AppTypography.bodyLarge(colors.primary)),
          const SizedBox(height: AppSpacing.xs),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(
                value: 'loop',
                label: Text(l10n.alleycatAdminRouteLoop),
              ),
              ButtonSegment(
                value: 'point_to_point',
                label: Text(l10n.alleycatAdminRoutePointToPoint),
              ),
            ],
            selected: {_routeType},
            onSelectionChanged:
                isRouteEditable(isCreate: isCreate, status: status)
                    ? (selected) => setState(() => _routeType = selected.first)
                    : null,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            isRouteEditable(isCreate: isCreate, status: status)
                ? l10n.alleycatAdminRouteHint
                : l10n.alleycatAdminRouteLockedHint,
            style: AppTypography.bodySmall(colors.textMuted),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(isCreate
                          ? l10n.alleycatAdminCreateEvent
                          : l10n.alleycatAdminSaveChanges),
                ),
              ),
              if (!isCreate && status == 'draft') ...[
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _publishing ? null : _publish,
                    child: _publishing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.alleycatAdminPublish),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          if (isCreate)
            Text(
              l10n.alleycatAdminSaveEventHint,
              style: AppTypography.bodySmall(colors.textMuted),
            )
          // [ALLC-009] Defense-in-depth for deep links: mirror the editability
          // matrix even though the backend also enforces it. Checkpoints are
          // draft-only; staff is draft or live; finished/cancelled is
          // read-only (no sections at all).
          else ...[
            if (status == 'draft') ...[
              _checkpointsSection(colors),
              const SizedBox(height: AppSpacing.xl),
            ],
            if (status == 'draft' || status == 'live') _staffSection(colors),
          ],
        ],
      ),
    );
  }

  Widget _checkpointsSection(HakuyColorScheme colors) {
    final l10n = AppLocalizations.of(context);
    final async = ref.watch(alleycatCheckpointsProvider(widget.eventId));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionHeader(
          l10n.alleycatAdminStationsSection,
          colors,
          onAdd: () => _addCheckpoint(async.value ?? const []),
        ),
        const SizedBox(height: AppSpacing.sm),
        async.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Text(l10n.alleycatCheckpointsLoadError('$e'),
              style: AppTypography.bodySmall(HakuyColors.error)),
          data: (checkpoints) {
            if (checkpoints.isEmpty) {
              return Text(l10n.alleycatAdminNoStations,
                  style: AppTypography.bodySmall(colors.textMuted));
            }
            return Column(
              children: [
                for (final cp in checkpoints)
                  _CheckpointRow(
                    checkpoint: cp,
                    qrEnabled: _qrEnabled,
                    onEdit: () => _editCheckpoint(cp),
                    onDelete: () => _deleteCheckpoint(cp),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _staffSection(HakuyColorScheme colors) {
    final l10n = AppLocalizations.of(context);
    final staffAsync = ref.watch(eventStaffProvider(widget.eventId));
    final checkpoints =
        ref.watch(alleycatCheckpointsProvider(widget.eventId)).value ??
            const <AlleyCatCheckpoint>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionHeader(
          l10n.alleycatAdminStaffSection,
          colors,
          onAdd: () => _addStaff(checkpoints),
        ),
        const SizedBox(height: AppSpacing.sm),
        staffAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Text(l10n.alleycatAdminStaffLoadError('$e'),
              style: AppTypography.bodySmall(HakuyColors.error)),
          data: (staff) {
            if (staff.isEmpty) {
              return Text(l10n.alleycatAdminNoStaff,
                  style: AppTypography.bodySmall(colors.textMuted));
            }
            return Column(
              children: [
                for (final member in staff)
                  _StaffRow(
                    staff: member,
                    checkpoints: checkpoints,
                    onRemove: () => _removeStaff(member),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _sectionHeader(String title, HakuyColorScheme colors,
      {required VoidCallback onAdd}) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child:
              Text(title, style: AppTypography.headlineSmall(colors.primary)),
        ),
        IconButton(
          tooltip: l10n.alleycatAdminAdd,
          icon: Icon(Icons.add_circle_outline, color: colors.accentForeground),
          onPressed: onAdd,
        ),
      ],
    );
  }

  Widget _dateTile(
    String label,
    DateTime? value,
    VoidCallback onTap,
    HakuyColorScheme colors,
  ) {
    final l10n = AppLocalizations.of(context);
    final text = value == null ? l10n.alleycatAdminNoDate : _fmtDateTime(value);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm + 6),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.sm + 6),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined,
                size: 18, color: colors.textMuted),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text('$label: $text',
                  style: AppTypography.bodyMedium(colors.primary)),
            ),
            Icon(Icons.edit, size: 16, color: colors.textMuted),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration(String label, HakuyColorScheme colors) {
    return InputDecoration(
      labelText: label,
      labelStyle: AppTypography.bodySmall(colors.textMuted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm + 6),
      ),
    );
  }

  String _fmtDateTime(DateTime dt) {
    final d = dt.toLocal();
    final mo = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '$mo/$day $h:$m';
  }
}

class _CheckpointRow extends StatelessWidget {
  const _CheckpointRow({
    required this.checkpoint,
    required this.qrEnabled,
    required this.onEdit,
    required this.onDelete,
  });

  final AlleyCatCheckpoint checkpoint;
  final bool qrEnabled;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        onTap: onEdit,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm + 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: colors.border.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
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
              IconButton(
                icon: Icon(Icons.delete_outline, color: HakuyColors.error),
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

class _StaffRow extends StatelessWidget {
  const _StaffRow({
    required this.staff,
    required this.checkpoints,
    required this.onRemove,
  });

  final AlleyCatEventStaff staff;
  final List<AlleyCatCheckpoint> checkpoints;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(staff.displayName ?? staff.userId,
                      style: AppTypography.bodyLarge(colors.primary)),
                  Text(_scopeLabel(l10n),
                      style: AppTypography.labelSmall(colors.textMuted)),
                ],
              ),
            ),
            IconButton(
              icon:
                  Icon(Icons.person_remove_outlined, color: HakuyColors.error),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }

  String _scopeLabel(AppLocalizations l10n) {
    if (staff.scope == 'all') return l10n.alleycatAdminScopeAll;
    final match = checkpoints.where((c) => c.id == staff.checkpointId);
    return match.isEmpty
        ? l10n.alleycatAdminScopeStation
        : l10n.alleycatAdminScopeStationNamed(match.first.name);
  }
}
