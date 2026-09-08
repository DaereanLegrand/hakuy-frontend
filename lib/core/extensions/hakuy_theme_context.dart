import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme_extension.dart';

extension HakuyThemeContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  HakuyColorScheme get hakuyColors =>
      isDark ? HakuyColorScheme.dark : HakuyColorScheme.light;

  TextTheme get hakuyText => Theme.of(this).textTheme;

  bool get isBeastMode =>
      Theme.of(this).extension<HakuyThemeExtension>()?.isBeastMode ?? false;
}
