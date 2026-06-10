import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme_extension.dart';

extension JuegaThemeContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  JuegaColorScheme get juegaColors =>
      isDark ? JuegaColorScheme.dark : JuegaColorScheme.light;

  TextTheme get juegaText => Theme.of(this).textTheme;

  bool get isBeastMode =>
      Theme.of(this).extension<JuegaThemeExtension>()?.isBeastMode ?? false;
}
