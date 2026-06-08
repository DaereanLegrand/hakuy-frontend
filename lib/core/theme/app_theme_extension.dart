import 'package:flutter/material.dart';
import 'app_colors.dart';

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
