import 'package:flutter/material.dart';

import '../../../../core/design_tokens/app_radius.dart';
import '../../../../core/design_tokens/app_spacing.dart';
import '../../../../core/extensions/hakuy_theme_context.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/models/alleycat_checkpoint.dart';

/// [ALLC-QR] Shared checkpoint picker used by the staff scanner. Kept separate
/// so other staff surfaces can reuse the exact same row/badge rendering.
class AlleyCatCheckpointPickerList extends StatelessWidget {
  const AlleyCatCheckpointPickerList({
    super.key,
    required this.checkpoints,
    required this.onSelected,
  });

  final List<AlleyCatCheckpoint> checkpoints;
  final ValueChanged<AlleyCatCheckpoint> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    if (checkpoints.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(
            l10n.alleycatScanNoCheckpoints,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium(colors.textMuted),
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.xl),
      itemCount: checkpoints.length,
      itemBuilder: (context, i) {
        final cp = checkpoints[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: InkWell(
            onTap: () => onSelected(cp),
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: colors.border.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  Icon(Icons.qr_code_2, color: colors.accentForeground),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (cp.isStart) ...[
                              Icon(Icons.flag, size: 14, color: colors.accentForeground),
                              const SizedBox(width: AppSpacing.xs),
                            ],
                            Expanded(
                              child: Text(cp.name,
                                  style:
                                      AppTypography.bodyLarge(colors.primary)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.alleycatCheckpointMeta(
                              cp.radiusM.round(), _qrLabel(cp, l10n)),
                          style: AppTypography.labelSmall(colors.textMuted),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: colors.textMuted),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _qrLabel(AlleyCatCheckpoint cp, AppLocalizations l10n) {
    final value = cp.qrRequired;
    if (value == null) return l10n.alleycatQrInherited;
    return value ? l10n.alleycatQrRequired : l10n.alleycatQrDisabled;
  }
}
