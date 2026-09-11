import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_theme_extension.dart';
import 'app_typography.dart';
import '../design_tokens/app_radius.dart';
import '../design_tokens/app_spacing.dart';

enum HakuyThemeMode { auto, light, dark, beast }

class AppTheme {
  AppTheme._();

  static final ColorScheme _lightScheme = const ColorScheme.light(
    surface: HakuyColors.lightSurface,
    primary: HakuyColors.lightPrimary,
    secondary: HakuyColors.lightAccent,
    error: HakuyColors.error,
    onPrimary: HakuyColors.lightBackground,
    onSecondary: HakuyColors.lightBackground,
    onSurface: HakuyColors.lightPrimary,
  );

  static final ColorScheme _darkScheme = const ColorScheme.dark(
    surface: HakuyColors.darkSurface,
    primary: HakuyColors.darkPrimary,
    secondary: HakuyColors.darkAccentBright,
    error: HakuyColors.error,
    onPrimary: HakuyColors.darkBackground,
    onSecondary: HakuyColors.darkBackground,
    onSurface: HakuyColors.darkPrimary,
  );

  static final ColorScheme _beastScheme = const ColorScheme.dark(
    surface: HakuyColors.beastSurface,
    primary: HakuyColors.darkPrimary,
    secondary: HakuyColors.beastAccent,
    error: HakuyColors.error,
    onPrimary: HakuyColors.darkBackground,
    onSecondary: HakuyColors.darkBackground,
    onSurface: HakuyColors.darkPrimary,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color background,
    required Color surface,
    required Color primary,
    required Color accent,
    required Color onAccent,
    required Color border,
    required Color textMuted,
    required Color bottomNavSelected,
    required SystemUiOverlayStyle overlayStyle,
    required HakuyThemeExtension themeExtension,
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
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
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
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected) ? accent : null,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? onAccent : primary,
          ),
          iconColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? onAccent : primary,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: border, width: 1.5)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.button),
            ),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.buttonPadding,
            ),
          ),
          textStyle: WidgetStateProperty.resolveWith(
            (states) => AppTypography.labelLarge(
              states.contains(WidgetState.selected) ? onAccent : primary,
            ),
          ),
          minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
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
        background: HakuyColors.lightBackground,
        surface: HakuyColors.lightSurface,
        primary: HakuyColors.lightPrimary,
        accent: HakuyColors.lightAccent,
        onAccent: HakuyColors.lightPrimary,
        border: HakuyColors.lightBorder,
        textMuted: HakuyColors.lightTextMuted,
        bottomNavSelected: HakuyColors.lightPrimary,
        overlayStyle: SystemUiOverlayStyle.dark,
        themeExtension: HakuyThemeExtension.light,
      );

  static ThemeData get dark => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: _darkScheme,
        background: HakuyColors.darkBackground,
        surface: HakuyColors.darkSurface,
        primary: HakuyColors.darkPrimary,
        accent: HakuyColors.darkAccentBright,
        onAccent: HakuyColors.darkPrimary,
        border: HakuyColors.darkBorder,
        textMuted: HakuyColors.darkTextMuted,
        bottomNavSelected: HakuyColors.darkAccentBright,
        overlayStyle: SystemUiOverlayStyle.light,
        themeExtension: HakuyThemeExtension.dark,
      );

  static ThemeData get beast => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: _beastScheme,
        background: HakuyColors.darkBackground,
        surface: HakuyColors.beastSurface,
        primary: HakuyColors.darkPrimary,
        accent: HakuyColors.beastAccent,
        onAccent: HakuyColors.darkBackground,
        border: HakuyColors.darkBorder,
        textMuted: HakuyColors.darkTextMuted,
        bottomNavSelected: HakuyColors.beastAccent,
        overlayStyle: SystemUiOverlayStyle.light,
        themeExtension: HakuyThemeExtension.beast,
      );
}
