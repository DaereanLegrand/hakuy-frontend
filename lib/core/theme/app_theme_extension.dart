import 'package:flutter/material.dart';
import 'app_colors.dart';

@immutable
class HakuyThemeExtension extends ThemeExtension<HakuyThemeExtension> {
  final Color trailColorLow;
  final Color trailColorHigh;
  final Color accentGlow;
  final Color surfaceAlt;
  final Color textMuted;
  final bool isBeastMode;

  const HakuyThemeExtension({
    required this.trailColorLow,
    required this.trailColorHigh,
    required this.accentGlow,
    required this.surfaceAlt,
    required this.textMuted,
    required this.isBeastMode,
  });

  static const light = HakuyThemeExtension(
    trailColorLow: HakuyColors.trailLightLow,
    trailColorHigh: HakuyColors.trailLightHigh,
    accentGlow: HakuyColors.lightAccentSoft,
    surfaceAlt: HakuyColors.lightSurfaceAlt,
    textMuted: HakuyColors.lightTextMuted,
    isBeastMode: false,
  );

  static const dark = HakuyThemeExtension(
    trailColorLow: HakuyColors.trailDarkLow,
    trailColorHigh: HakuyColors.trailDarkHigh,
    accentGlow: HakuyColors.darkAccent,
    surfaceAlt: HakuyColors.darkSurfaceAlt,
    textMuted: HakuyColors.darkTextMuted,
    isBeastMode: false,
  );

  static const beast = HakuyThemeExtension(
    trailColorLow: HakuyColors.trailDarkHigh,
    trailColorHigh: HakuyColors.trailBeast,
    accentGlow: HakuyColors.beastAccentGlow,
    surfaceAlt: HakuyColors.beastSurface,
    textMuted: HakuyColors.darkTextMuted,
    isBeastMode: true,
  );

  @override
  HakuyThemeExtension copyWith({
    Color? trailColorLow,
    Color? trailColorHigh,
    Color? accentGlow,
    Color? surfaceAlt,
    Color? textMuted,
    bool? isBeastMode,
  }) =>
      HakuyThemeExtension(
        trailColorLow: trailColorLow ?? this.trailColorLow,
        trailColorHigh: trailColorHigh ?? this.trailColorHigh,
        accentGlow: accentGlow ?? this.accentGlow,
        surfaceAlt: surfaceAlt ?? this.surfaceAlt,
        textMuted: textMuted ?? this.textMuted,
        isBeastMode: isBeastMode ?? this.isBeastMode,
      );

  @override
  HakuyThemeExtension lerp(HakuyThemeExtension? other, double t) {
    if (other == null) return this;
    return HakuyThemeExtension(
      trailColorLow: Color.lerp(trailColorLow, other.trailColorLow, t)!,
      trailColorHigh: Color.lerp(trailColorHigh, other.trailColorHigh, t)!,
      accentGlow: Color.lerp(accentGlow, other.accentGlow, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      isBeastMode: t > 0.5 ? (other.isBeastMode) : isBeastMode,
    );
  }
}
