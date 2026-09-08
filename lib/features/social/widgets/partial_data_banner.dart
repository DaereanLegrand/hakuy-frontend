// [S-SOC-004] Non-blocking notice banner shown when some data failed to load.
import 'package:flutter/material.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../generated/l10n/app_localizations.dart';

// [S-SOC-004] Maps a state warning code to its localized message.
// Unknown codes fall back to the generic data-not-loaded message.
String partialDataWarningMessage(List<String> warnings, AppLocalizations l10n) {
  if (warnings.contains('friend_requests_partial')) {
    return l10n.friendRequestsNotLoaded;
  }
  return l10n.dataNotLoaded;
}

class PartialDataBanner extends StatelessWidget {
  final List<String> warnings;

  const PartialDataBanner({super.key, required this.warnings});

  @override
  Widget build(BuildContext context) {
    final message = partialDataWarningMessage(warnings, AppLocalizations.of(context));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: HakuyColors.warning.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: HakuyColors.warning, size: 18),
          const SizedBox(width: AppSpacing.sm + 4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodySmall(HakuyColors.warning),
            ),
          ),
        ],
      ),
    );
  }
}
