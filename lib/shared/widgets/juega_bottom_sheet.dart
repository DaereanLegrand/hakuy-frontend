// [OPT-011] Reusable themed bottom sheet
import 'package:flutter/material.dart';
import '../../core/extensions/juega_theme_context.dart';
import '../../core/design_tokens/app_radius.dart';
import '../../core/design_tokens/app_spacing.dart';

class JuegaBottomSheet extends StatelessWidget {
  final Widget child;
  final double? maxHeight;

  const JuegaBottomSheet({
    super.key,
    required this.child,
    this.maxHeight,
  });

  static Future<T?> show<T>(
    BuildContext context, {
    required Widget child,
    double? maxHeight,
  }) {
    final colors = context.juegaColors;
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
      ),
      isScrollControlled: true,
      builder: (_) => JuegaBottomSheet(
        maxHeight: maxHeight,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final muted = context.juegaColors.textMuted;

    return SafeArea(
      child: Container(
        constraints: BoxConstraints(
          maxHeight: maxHeight ?? MediaQuery.of(context).size.height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.sm + 4),
            Center(
              child: Container(
                width: AppSpacing.avatar,
                height: AppSpacing.xs,
                decoration: BoxDecoration(
                  color: muted.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}
