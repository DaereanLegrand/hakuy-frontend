// [OPT-011] Loading overlay
import 'package:flutter/material.dart';
import '../../core/extensions/juega_theme_context.dart';
import '../../core/design_tokens/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'premium_card.dart';

class JuegaLoadingOverlay extends StatelessWidget {
  final String? message;
  final bool isLoading;

  const JuegaLoadingOverlay({
    super.key,
    this.message,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return const SizedBox.shrink();

    final colors = context.juegaColors;

    return Container(
      color: colors.background.withValues(alpha: 0.3),
      child: Center(
        child: PremiumCard(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                if (message != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    message!,
                    style: AppTypography.bodyMedium(colors.primary),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
