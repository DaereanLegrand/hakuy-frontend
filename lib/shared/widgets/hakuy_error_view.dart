// [OPT-011] Full-screen error view
import 'package:flutter/material.dart';
import '../../core/extensions/hakuy_theme_context.dart';
import '../../core/design_tokens/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../generated/l10n/app_localizations.dart';

class HakuyErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final String? errorCode;

  /// Forces a palette on deliberately-dark hosts (e.g. the AlleyCat scanner),
  /// where the ambient scheme would be illegible. Defaults to the host theme.
  final HakuyColorScheme? colorScheme;

  const HakuyErrorView({
    super.key,
    required this.message,
    this.onRetry,
    this.errorCode,
    this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    final colors = colorScheme ?? context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 40, color: colors.textMuted),
          const SizedBox(height: AppSpacing.md),
          Text(
            message,
            style: AppTypography.bodySmall(HakuyColors.warning),
            textAlign: TextAlign.center,
          ),
          if (errorCode != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Error: $errorCode',
              style: AppTypography.bodySmall(colors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
          if (onRetry != null) ...[
            const SizedBox(height: AppSpacing.md),
            TextButton(
              onPressed: onRetry,
              child: Text(
                l10n.retry,
                style: AppTypography.labelMedium(colors.textMuted),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
