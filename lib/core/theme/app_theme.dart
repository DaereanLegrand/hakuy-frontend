import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_theme_extension.dart';
import 'app_typography.dart';
import '../design_tokens/app_radius.dart';
import '../design_tokens/app_spacing.dart';

enum JuegaThemeMode { auto, light, dark, beast }

class AppTheme {
  AppTheme._();

  static final ColorScheme _lightScheme = const ColorScheme.light(
    surface: JuegaColors.lightSurface,
    primary: JuegaColors.lightPrimary,
    secondary: JuegaColors.lightAccent,
    error: JuegaColors.error,
    onPrimary: JuegaColors.lightBackground,
    onSecondary: JuegaColors.lightBackground,
    onSurface: JuegaColors.lightPrimary,
  );

  static final ColorScheme _darkScheme = const ColorScheme.dark(
    surface: JuegaColors.darkSurface,
    primary: JuegaColors.darkPrimary,
    secondary: JuegaColors.darkAccentBright,
    error: JuegaColors.error,
    onPrimary: JuegaColors.darkBackground,
    onSecondary: JuegaColors.darkBackground,
    onSurface: JuegaColors.darkPrimary,
  );

  static final ColorScheme _beastScheme = const ColorScheme.dark(
    surface: JuegaColors.beastSurface,
    primary: JuegaColors.darkPrimary,
    secondary: JuegaColors.beastAccent,
    error: JuegaColors.error,
    onPrimary: JuegaColors.darkBackground,
    onSecondary: JuegaColors.darkBackground,
    onSurface: JuegaColors.darkPrimary,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color background,
    required Color surface,
    required Color primary,
    required Color accent,
    required Color border,
    required Color textMuted,
    required Color bottomNavSelected,
    required SystemUiOverlayStyle overlayStyle,
    required JuegaThemeExtension themeExtension,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: background,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: primary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headlineMedium(primary),
        systemOverlayStyle: overlayStyle,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: background,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPadding,
            vertical: AppSpacing.buttonPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          textStyle: AppTypography.labelLarge(background),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: BorderSide(color: border, width: 1.5),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPadding,
            vertical: AppSpacing.buttonPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          textStyle: AppTypography.labelLarge(primary),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: accent, width: 2),
        ),
        labelStyle: AppTypography.bodyMedium(textMuted),
        hintStyle: AppTypography.bodyMedium(textMuted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: bottomNavSelected,
        unselectedItemColor: textMuted,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: 1,
        space: 0,
      ),
      extensions: [themeExtension],
    );
  }

  static ThemeData get light => _buildTheme(
        brightness: Brightness.light,
        colorScheme: _lightScheme,
        background: JuegaColors.lightBackground,
        surface: JuegaColors.lightSurface,
        primary: JuegaColors.lightPrimary,
        accent: JuegaColors.lightAccent,
        border: JuegaColors.lightBorder,
        textMuted: JuegaColors.lightTextMuted,
        bottomNavSelected: JuegaColors.lightPrimary,
        overlayStyle: SystemUiOverlayStyle.dark,
        themeExtension: JuegaThemeExtension.light,
      );

  static ThemeData get dark => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: _darkScheme,
        background: JuegaColors.darkBackground,
        surface: JuegaColors.darkSurface,
        primary: JuegaColors.darkPrimary,
        accent: JuegaColors.darkAccentBright,
        border: JuegaColors.darkBorder,
        textMuted: JuegaColors.darkTextMuted,
        bottomNavSelected: JuegaColors.darkAccentBright,
        overlayStyle: SystemUiOverlayStyle.light,
        themeExtension: JuegaThemeExtension.dark,
      );

  static ThemeData get beast => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: _beastScheme,
        background: JuegaColors.darkBackground,
        surface: JuegaColors.beastSurface,
        primary: JuegaColors.darkPrimary,
        accent: JuegaColors.beastAccent,
        border: JuegaColors.darkBorder,
        textMuted: JuegaColors.darkTextMuted,
        bottomNavSelected: JuegaColors.beastAccent,
        overlayStyle: SystemUiOverlayStyle.light,
        themeExtension: JuegaThemeExtension.beast,
      );
}
