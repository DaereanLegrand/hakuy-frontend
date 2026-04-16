import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_typography.dart';

// ── Theme Mode Enum ───────────────────────────────────────────────────────────
enum JuegaThemeMode { auto, light, dark, beast }

// ── Theme Builder ─────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  // ══════════════════════════════════════════════════════════════════════════
  // LIGHT THEME
  // ══════════════════════════════════════════════════════════════════════════
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: JuegaColors.lightBackground,
        colorScheme: const ColorScheme.light(
          surface: JuegaColors.lightSurface,
          primary: JuegaColors.lightPrimary,
          secondary: JuegaColors.lightAccent,
          error: JuegaColors.error,
          onPrimary: JuegaColors.lightBackground,
          onSecondary: JuegaColors.lightBackground,
          onSurface: JuegaColors.lightPrimary,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: JuegaColors.lightBackground,
          foregroundColor: JuegaColors.lightPrimary,
          elevation: 0,
          centerTitle: false,
          titleTextStyle:
              AppTypography.headlineMedium(JuegaColors.lightPrimary),
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        cardTheme: CardThemeData(
          color: JuegaColors.lightSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: JuegaColors.lightBorder, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: JuegaColors.lightPrimary,
            foregroundColor: JuegaColors.lightBackground,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: AppTypography.labelLarge(JuegaColors.lightBackground),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: JuegaColors.lightPrimary,
            side: const BorderSide(color: JuegaColors.lightPrimary, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: AppTypography.labelLarge(JuegaColors.lightPrimary),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: JuegaColors.lightSurface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: JuegaColors.lightBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: JuegaColors.lightBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
                const BorderSide(color: JuegaColors.lightAccent, width: 2),
          ),
          labelStyle: AppTypography.bodyMedium(JuegaColors.lightTextMuted),
          hintStyle: AppTypography.bodyMedium(JuegaColors.lightTextMuted),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: JuegaColors.lightSurface,
          selectedItemColor: JuegaColors.lightPrimary,
          unselectedItemColor: JuegaColors.lightTextMuted,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
        ),
        dividerTheme: const DividerThemeData(
          color: JuegaColors.lightBorder,
          thickness: 1,
          space: 0,
        ),
        extensions: const [JuegaThemeExtension.light],
      );

  // ══════════════════════════════════════════════════════════════════════════
  // DARK THEME
  // ══════════════════════════════════════════════════════════════════════════
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: JuegaColors.darkBackground,
        colorScheme: const ColorScheme.dark(
          surface: JuegaColors.darkSurface,
          primary: JuegaColors.darkPrimary,
          secondary: JuegaColors.darkAccentBright,
          error: JuegaColors.error,
          onPrimary: JuegaColors.darkBackground,
          onSecondary: JuegaColors.darkBackground,
          onSurface: JuegaColors.darkPrimary,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: JuegaColors.darkBackground,
          foregroundColor: JuegaColors.darkPrimary,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: AppTypography.headlineMedium(JuegaColors.darkPrimary),
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        cardTheme: CardThemeData(
          color: JuegaColors.darkSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: JuegaColors.darkBorder, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: JuegaColors.darkAccentBright,
            foregroundColor: JuegaColors.darkPrimary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: AppTypography.labelLarge(JuegaColors.darkPrimary),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: JuegaColors.darkPrimary,
            side: const BorderSide(color: JuegaColors.darkBorder, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: AppTypography.labelLarge(JuegaColors.darkPrimary),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: JuegaColors.darkSurface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: JuegaColors.darkBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: JuegaColors.darkBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
                const BorderSide(color: JuegaColors.darkAccentBright, width: 2),
          ),
          labelStyle: AppTypography.bodyMedium(JuegaColors.darkTextMuted),
          hintStyle: AppTypography.bodyMedium(JuegaColors.darkTextMuted),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: JuegaColors.darkSurface,
          selectedItemColor: JuegaColors.darkAccentBright,
          unselectedItemColor: JuegaColors.darkTextMuted,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
        ),
        dividerTheme: const DividerThemeData(
          color: JuegaColors.darkBorder,
          thickness: 1,
          space: 0,
        ),
        extensions: const [JuegaThemeExtension.dark],
      );

  // ══════════════════════════════════════════════════════════════════════════
  // BEAST MODE THEME (overrides dark)
  // ══════════════════════════════════════════════════════════════════════════
  static ThemeData get beast => dark.copyWith(
        scaffoldBackgroundColor: JuegaColors.beastBackground,
        colorScheme: dark.colorScheme.copyWith(
          surface: JuegaColors.beastSurface,
          secondary: JuegaColors.beastAccent,
        ),
        extensions: const [JuegaThemeExtension.beast],
      );
}

// ── Custom Theme Extension ────────────────────────────────────────────────────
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
