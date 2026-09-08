import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/extensions/hakuy_theme_context.dart';
import '../../core/design_tokens/app_radius.dart';
import '../../core/design_tokens/app_spacing.dart';

class PremiumCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double blur;
  final double opacity;
  final double borderRadius;
  final Border? border;
  final Gradient? gradient;
  final BoxShadow? shadow;

  const PremiumCard({
    super.key,
    required this.child,
    this.padding,
    this.blur = 10.0,
    this.opacity = 0.05,
    this.borderRadius = AppRadius.xl,
    this.border,
    this.gradient,
    this.shadow,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding ?? const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: opacity),
            borderRadius: BorderRadius.circular(borderRadius),
            border: border ?? Border.all(
              color: colors.border.withValues(alpha: 0.2),
            ),
            gradient: gradient,
            boxShadow: shadow != null ? [shadow!] : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
