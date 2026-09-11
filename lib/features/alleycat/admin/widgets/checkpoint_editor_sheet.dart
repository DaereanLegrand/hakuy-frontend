import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/design_tokens/app_radius.dart';
import '../../../../core/design_tokens/app_spacing.dart';
import '../../../../core/extensions/hakuy_theme_context.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/models/alleycat_checkpoint.dart';
import '../../providers/alleycat_admin_providers.dart';
import 'location_picker_sheet.dart';

// [ALLC-QR] Tri-state checkpoint override: null inherits the event switch.
enum QrRequirement { inherit, require, disable }

extension QrRequirementX on QrRequirement {
  bool? get dbValue => switch (this) {
        QrRequirement.inherit => null,
        QrRequirement.require => true,
        QrRequirement.disable => false,
      };

  String label(AppLocalizations l10n) => switch (this) {
        QrRequirement.inherit => l10n.alleycatQrInheritShort,
        QrRequirement.require => l10n.alleycatQrRequired,
        QrRequirement.disable => l10n.alleycatQrDisabled,
      };
}

QrRequirement qrRequirementFromValue(bool? value) {
  if (value == null) return QrRequirement.inherit;
  return value ? QrRequirement.require : QrRequirement.disable;
}

/// [ALLC-ROLE] Opens the checkpoint editor. Returns true when saved.
Future<bool?> showCheckpointEditorSheet(
  BuildContext context, {
  required String eventId,
  required int defaultSortOrder,
  AlleyCatCheckpoint? checkpoint,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => CheckpointEditorSheet(
      eventId: eventId,
      defaultSortOrder: defaultSortOrder,
      checkpoint: checkpoint,
    ),
  );
}

class CheckpointEditorSheet extends ConsumerStatefulWidget {
  const CheckpointEditorSheet({
    super.key,
    required this.eventId,
    required this.defaultSortOrder,
    this.checkpoint,
  });

  final String eventId;
  final int defaultSortOrder;
  final AlleyCatCheckpoint? checkpoint;

  @override
  ConsumerState<CheckpointEditorSheet> createState() =>
      _CheckpointEditorSheetState();
}

class _CheckpointEditorSheetState extends ConsumerState<CheckpointEditorSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late final TextEditingController _sortController;

  double _radius = 50;
  bool _isStart = false;
  QrRequirement _qr = QrRequirement.inherit;
  LatLng? _location;
  bool _saving = false;
  String? _error;

  bool get _isEditing => widget.checkpoint != null;

  @override
  void initState() {
    super.initState();
    final cp = widget.checkpoint;
    _nameController = TextEditingController(text: cp?.name ?? '');
    _descController = TextEditingController(text: cp?.description ?? '');
    _sortController = TextEditingController(
      text: '${cp?.sortOrder ?? widget.defaultSortOrder}',
    );
    _radius = cp?.radiusM ?? 50;
    _isStart = cp?.isStart ?? false;
    _qr = qrRequirementFromValue(cp?.qrRequired);
    _location = cp?.location;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _sortController.dispose();
    super.dispose();
  }

  Future<void> _pickLocation() async {
    final result = await showLocationPicker(context, initial: _location);
    if (result != null && mounted) {
      setState(() => _location = result);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _error = l10n.alleycatAdminNameRequired);
      return;
    }
    final location = _location;
    if (location == null) {
      setState(() => _error = l10n.alleycatAdminStationLocationRequired);
      return;
    }
    final sortOrder = int.tryParse(_sortController.text.trim());
    if (sortOrder == null) {
      setState(() => _error = l10n.alleycatAdminStationOrderInvalid);
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    final result = await ref.read(alleycatEventAdminProvider).upsertCheckpoint(
          eventId: widget.eventId,
          checkpointId: widget.checkpoint?.id,
          name: name,
          description: _descController.text.trim().isEmpty
              ? null
              : _descController.text.trim(),
          lat: location.latitude,
          lng: location.longitude,
          radiusM: _radius,
          sortOrder: sortOrder,
          isStart: _isStart,
          qrRequired: _qr.dbValue,
        );

    if (!mounted) return;
    setState(() => _saving = false);
    if (result.isOk) {
      Navigator.of(context).pop(true);
    } else {
      setState(() => _error = l10n.alleycatAdminStationSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final maxHeight = MediaQuery.of(context).size.height * 0.92;

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.bottomSheet),
            ),
            border: Border.all(color: colors.border.withValues(alpha: 0.4)),
          ),
          child: SafeArea(
            top: false,
            child: Material(
              type: MaterialType.transparency,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(child: _grabber(colors)),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _isEditing
                                ? l10n.alleycatAdminEditStation
                                : l10n.alleycatAdminNewStation,
                            style: AppTypography.headlineSmall(colors.primary),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: colors.textMuted),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _field(
                      controller: _nameController,
                      label: l10n.alleycatAdminNameLabel,
                      maxLength: 80,
                      colors: colors,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _field(
                      controller: _descController,
                      label: l10n.alleycatAdminDescriptionLabel,
                      maxLength: 250,
                      maxLines: 2,
                      colors: colors,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(l10n.alleycatAdminRadiusLabel(_radius.round()),
                        style: AppTypography.labelMedium(colors.primary)),
                    Slider(
                      value: _radius.clamp(10, 500),
                      min: 10,
                      max: 500,
                      divisions: 49,
                      onChanged: (value) => setState(() => _radius = value),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _field(
                      controller: _sortController,
                      label: l10n.alleycatAdminOrderLabel,
                      keyboardType: TextInputType.number,
                      colors: colors,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.alleycatAdminIsStart,
                          style: AppTypography.bodyMedium(colors.primary)),
                      value: _isStart,
                      activeThumbColor: colors.accentForeground,
                      onChanged: (value) => setState(() => _isStart = value),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(l10n.alleycatAdminQrOnStation,
                        style: AppTypography.labelMedium(colors.primary)),
                    const SizedBox(height: AppSpacing.xs),
                    SegmentedButton<QrRequirement>(
                      segments: [
                        for (final option in QrRequirement.values)
                          ButtonSegment(
                              value: option, label: Text(option.label(l10n))),
                      ],
                      selected: {_qr},
                      onSelectionChanged: (selection) =>
                          setState(() => _qr = selection.first),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    PremiumLocationRow(
                      location: _location,
                      onTap: _pickLocation,
                      colors: colors,
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text(_error!,
                          style: AppTypography.bodySmall(HakuyColors.error)),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton(
                      onPressed: _saving ? null : _save,
                      child: _saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.alleycatAdminSaveStation),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _grabber(HakuyColorScheme colors) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: colors.textMuted.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required HakuyColorScheme colors,
    int? maxLength,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      maxLength: maxLength,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: AppTypography.bodyMedium(colors.primary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTypography.bodySmall(colors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm + 6),
        ),
      ),
    );
  }
}

/// Location row shared by the checkpoint editor (kept public for tests).
class PremiumLocationRow extends StatelessWidget {
  const PremiumLocationRow({
    super.key,
    required this.location,
    required this.onTap,
    required this.colors,
  });

  final LatLng? location;
  final VoidCallback onTap;
  final HakuyColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final text = location == null
        ? AppLocalizations.of(context).alleycatAdminNoLocation
        : '${location!.latitude.toStringAsFixed(5)}, '
            '${location!.longitude.toStringAsFixed(5)}';
    return OutlinedButton(
      onPressed: onTap,
      child: Row(
        children: [
          Icon(Icons.place_outlined, color: colors.accentForeground),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodyMedium(colors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
