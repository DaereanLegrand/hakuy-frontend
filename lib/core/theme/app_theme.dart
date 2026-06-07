import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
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

  static ThemeData get beast => dark.copyWith(
        colorScheme: dark.colorScheme.copyWith(
          surface: JuegaColors.beastSurface,
          secondary: JuegaColors.beastAccent,
        ),
        extensions: const [JuegaThemeExtension.beast],
      );
}

@immutable
class JuegaThemeExtension extends ThemeExtension<JuegaThemeExtension> {
  final Color trailColorLow;
  final Color trailColorHigh;
  final Color accentGlow;
  final Color surfaceAlt;
  final Color textMuted;
  final bool isBeastMode;

  const JuegaThemeExtension({
    required this.trailColorLow,
    required this.trailColorHigh,
    required this.accentGlow,
    required this.surfaceAlt,
    required this.textMuted,
    required this.isBeastMode,
  });

  static const light = JuegaThemeExtension(
    trailColorLow: JuegaColors.trailLightLow,
    trailColorHigh: JuegaColors.trailLightHigh,
    accentGlow: JuegaColors.lightAccentSoft,
    surfaceAlt: JuegaColors.lightSurfaceAlt,
    textMuted: JuegaColors.lightTextMuted,
    isBeastMode: false,
  );

  static const dark = JuegaThemeExtension(
    trailColorLow: JuegaColors.trailDarkLow,
    trailColorHigh: JuegaColors.trailDarkHigh,
    accentGlow: JuegaColors.darkAccent,
    surfaceAlt: JuegaColors.darkSurfaceAlt,
    textMuted: JuegaColors.darkTextMuted,
    isBeastMode: false,
  );

  static const beast = JuegaThemeExtension(
    trailColorLow: JuegaColors.trailDarkHigh,
    trailColorHigh: JuegaColors.trailBeast,
    accentGlow: JuegaColors.beastAccentGlow,
    surfaceAlt: JuegaColors.beastSurface,
    textMuted: JuegaColors.darkTextMuted,
    isBeastMode: true,
  );

  @override
  JuegaThemeExtension copyWith({
    Color? trailColorLow,
    Color? trailColorHigh,
    Color? accentGlow,
    Color? surfaceAlt,
    Color? textMuted,
    bool? isBeastMode,
  }) =>
      JuegaThemeExtension(
        trailColorLow: trailColorLow ?? this.trailColorLow,
        trailColorHigh: trailColorHigh ?? this.trailColorHigh,
        accentGlow: accentGlow ?? this.accentGlow,
        surfaceAlt: surfaceAlt ?? this.surfaceAlt,
        textMuted: textMuted ?? this.textMuted,
        isBeastMode: isBeastMode ?? this.isBeastMode,
      );

  @override
  JuegaThemeExtension lerp(JuegaThemeExtension? other, double t) {
    if (other == null) return this;
    return JuegaThemeExtension(
      trailColorLow: Color.lerp(trailColorLow, other.trailColorLow, t)!,
      trailColorHigh: Color.lerp(trailColorHigh, other.trailColorHigh, t)!,
      accentGlow: Color.lerp(accentGlow, other.accentGlow, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      isBeastMode: t > 0.5 ? (other.isBeastMode) : isBeastMode,
    );
  }
}
