// [OPT-011] Reusable themed dialog
import 'package:flutter/material.dart';
import '../../core/extensions/hakuy_theme_context.dart';
import '../../core/design_tokens/app_radius.dart';
import '../../core/design_tokens/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_colors.dart';

class HakuyAlertDialog extends StatelessWidget {
  final String title;
  final String? message;
  final Widget? content;
  final String confirmText;
  final String? cancelText;
  final bool isDestructive;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final BoxConstraints? constraints;
  final EdgeInsets? insetPadding;

  const HakuyAlertDialog({
    super.key,
    required this.title,
    this.message,
    this.content,
    required this.confirmText,
    this.cancelText,
    this.isDestructive = false,
    this.onConfirm,
    this.onCancel,
    this.constraints,
    this.insetPadding,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    String? message,
    Widget? content,
    String? cancelText,
    required String confirmText,
    bool isDestructive = false,
    bool barrierDismissible = true,
    VoidCallback? onConfirmAction,
    BoxConstraints? constraints,
    EdgeInsets? insetPadding,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (ctx) => HakuyAlertDialog(
        title: title,
        message: message,
        content: content,
        confirmText: confirmText,
        cancelText: cancelText,
        isDestructive: isDestructive,
        constraints: constraints,
        insetPadding: insetPadding,
        onConfirm: () {
          Navigator.pop(ctx, true);
          onConfirmAction?.call();
        },
        onCancel: cancelText != null ? () => Navigator.pop(ctx, false) : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return AlertDialog(
      backgroundColor: colors.surface,
      constraints: constraints,
      insetPadding: insetPadding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      title: Text(
        title,
        style: AppTypography.headlineSmall(colors.primary),
      ),
      content: content ??
          (message != null
              ? Text(
                  message!,
                  style: AppTypography.bodyMedium(colors.textMuted),
                )
              : null),
      actionsPadding: const EdgeInsets.only(
        right: AppSpacing.sm,
        bottom: AppSpacing.sm,
      ),
      actions: [
        if (cancelText != null)
          TextButton(
            onPressed: onCancel ?? () => Navigator.pop(context),
            child: Text(
              cancelText!,
              style: AppTypography.labelMedium(colors.textMuted),
            ),
          ),
        TextButton(
          onPressed: onConfirm ?? () => Navigator.pop(context),
          child: Text(
            confirmText,
            style: AppTypography.labelMedium(
              isDestructive ? HakuyColors.error : colors.accent,
            ),
          ),
        ),
      ],
    );
  }
}
