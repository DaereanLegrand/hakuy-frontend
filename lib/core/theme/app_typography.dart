import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Juega! typography system using Space Grotesk + Inter
class AppTypography {
  AppTypography._();

  static TextStyle _grotesk({
    required double size,
    FontWeight weight = FontWeight.w400,
    Color color = JuegaColors.lightPrimary,
    double? height,
    double letterSpacing = 0,
  }) =>
      GoogleFonts.spaceGrotesk(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle _inter({
    required double size,
    FontWeight weight = FontWeight.w400,
    Color color = JuegaColors.lightPrimary,
    double? height,
    double letterSpacing = 0,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  // ── Display (Hero text) ───────────────────────────────────
  static TextStyle displayLarge(Color color) => _grotesk(
        size: 40, weight: FontWeight.w700, color: color,
        letterSpacing: -1.5, height: 1.1,
      );

  static TextStyle displayMedium(Color color) => _grotesk(
        size: 28, weight: FontWeight.w700, color: color,
        letterSpacing: -0.5, height: 1.2,
      );

  // ── Headlines ─────────────────────────────────────────────
  static TextStyle headlineLarge(Color color) => _grotesk(
        size: 22, weight: FontWeight.w700, color: color, height: 1.3,
      );

  static TextStyle headlineMedium(Color color) => _grotesk(
        size: 18, weight: FontWeight.w600, color: color, height: 1.3,
      );

  static TextStyle headlineSmall(Color color) => _grotesk(
        size: 16, weight: FontWeight.w600, color: color, height: 1.4,
      );

  // ── Labels ────────────────────────────────────────────────
  static TextStyle labelLarge(Color color) => _grotesk(
        size: 14, weight: FontWeight.w600, color: color,
        letterSpacing: 0.5, height: 1.4,
      );

  static TextStyle labelMedium(Color color) => _grotesk(
        size: 12, weight: FontWeight.w500, color: color,
        letterSpacing: 0.4,
      );

  static TextStyle labelSmall(Color color) => _grotesk(
        size: 10, weight: FontWeight.w500, color: color,
        letterSpacing: 0.8,
      );

  // ── Body ──────────────────────────────────────────────────
  static TextStyle bodyLarge(Color color) => _inter(
        size: 16, weight: FontWeight.w400, color: color, height: 1.6,
      );

  static TextStyle bodyMedium(Color color) => _inter(
        size: 14, weight: FontWeight.w400, color: color, height: 1.6,
      );

  static TextStyle bodySmall(Color color) => _inter(
        size: 12, weight: FontWeight.w400, color: color, height: 1.5,
      );

  // ── Numeric / HUD (tracking screen) ──────────────────────
  static TextStyle hudLarge(Color color) => _grotesk(
        size: 52, weight: FontWeight.w700, color: color,
        letterSpacing: -2.0, height: 1.0,
      );

  static TextStyle hudMedium(Color color) => _grotesk(
        size: 28, weight: FontWeight.w600, color: color,
        letterSpacing: -1.0, height: 1.0,
      );

  static TextStyle hudUnit(Color color) => _grotesk(
        size: 14, weight: FontWeight.w400, color: color,
        letterSpacing: 1.5,
      );

  // ── OTP input ─────────────────────────────────────────────
  static TextStyle otpInputText(Color color) => _grotesk(
        size: 30, weight: FontWeight.w800, color: color,
        letterSpacing: 8, height: 1.5,
      );
}
