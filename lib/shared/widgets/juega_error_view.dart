// [OPT-011] Full-screen error view
import 'package:flutter/material.dart';
import '../../core/extensions/juega_theme_context.dart';
import '../../core/design_tokens/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../generated/l10n/app_localizations.dart';

class JuegaErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final String? errorCode;

  const JuegaErrorView({
    super.key,
    required this.message,
    this.onRetry,
    this.errorCode,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;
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
            style: AppTypography.bodySmall(JuegaColors.warning),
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
