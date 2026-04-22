import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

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
    this.borderRadius = 20.0,
    this.border,
    this.gradient,
    this.shadow,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface)
                .withValues(alpha: opacity),
            borderRadius: BorderRadius.circular(borderRadius),
            border: border ?? Border.all(
              color: (isDark ? JuegaColors.darkBorder : JuegaColors.lightBorder)
                  .withValues(alpha: 0.2),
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
