import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class JuegaActionButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isPrimary;
  final bool isLoading;
  final IconData? icon;
  final Color? color;

  const JuegaActionButton({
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = color ?? (isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent);
    final textStyle = AppTypography.labelLarge(
      isPrimary ? (isDark ? JuegaColors.darkPrimary : JuegaColors.lightBackground) : accent,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: isLoading ? null : onTap,
        child: AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: isPrimary ? accent : JuegaColors.transparent,
            borderRadius: BorderRadius.circular(16),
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
                      isPrimary ? JuegaColors.lightBackground : accent,
                    ),
                  ),
                )
              else ...[
                if (icon != null) ...[
                  Icon(icon, color: textStyle.color, size: 20),
                  const SizedBox(width: 8),
                ],
                Text(label, style: textStyle),
              ],
            ],
          ),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
     .shimmer(
       duration: 2.seconds,
        color: JuegaColors.lightBackground.withValues(alpha: 0.1),
       delay: 3.seconds,
     );
  }
}
