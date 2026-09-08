// [OPT-011] Reusable error banner
import 'package:flutter/material.dart';
import '../../core/extensions/hakuy_theme_context.dart';
import '../../core/design_tokens/app_spacing.dart';
import '../../core/design_tokens/app_radius.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../generated/l10n/app_localizations.dart';

class HakuyErrorBanner extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final bool isDismissible;

  const HakuyErrorBanner({
    super.key,
    required this.message,
    this.onRetry,
    this.isDismissible = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: HakuyColors.warning.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: HakuyColors.warning, size: 20),
          const SizedBox(width: AppSpacing.sm + 4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodySmall(HakuyColors.warning),
            ),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: colors.accent,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.retry,
                style: AppTypography.labelSmall(colors.accent),
              ),
            ),
          if (isDismissible)
            IconButton(
              icon: const Icon(Icons.close, size: 16),
              color: colors.textMuted,
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}
