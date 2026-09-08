import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/extensions/hakuy_theme_context.dart';
import '../../core/design_tokens/app_spacing.dart';
import '../../core/design_tokens/app_radius.dart';
import '../../core/design_tokens/app_durations.dart';
import '../../core/design_tokens/app_icons.dart';

class HakuyActionButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isPrimary;
  final bool isLoading;
  final IconData? icon;
  final Color? color;

  const HakuyActionButton({
    super.key,
    required this.label,
    this.onTap,
    this.isPrimary = true,
    this.isLoading = false,
    this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final accent = color ?? colors.accent;
    final textStyle = AppTypography.labelLarge(
      isPrimary ? colors.background : accent,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: isLoading ? null : onTap,
        child: AnimatedContainer(
          duration: AppDurations.buttonPress,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPadding,
            vertical: AppSpacing.buttonPadding,
          ),
          decoration: BoxDecoration(
            color: isPrimary ? accent : HakuyColors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.button),
            border: isPrimary ? null : Border.all(color: accent, width: 1.5),
            boxShadow: isPrimary
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isPrimary ? HakuyColors.lightBackground : accent,
                    ),
                  ),
                )
              else ...[
                if (icon != null) ...[
                  Icon(icon, color: textStyle.color, size: AppIconSizes.md),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Text(label, style: textStyle),
              ],
            ],
          ),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
     .shimmer(
       duration: AppDurations.shimmer,
       color: HakuyColors.lightBackground.withValues(alpha: 0.1),
       delay: AppDurations.shimmerDelay,
     );
  }
}
