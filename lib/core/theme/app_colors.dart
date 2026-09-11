import 'package:flutter/material.dart';

/// Hakuy unified color palette
// [COLOR-001]
class HakuyColors {
  HakuyColors._();

  // [COLOR-002]
  // ── Light Theme (Clásico/Día) ──────────────────────────────
  static const Color lightBackground    = Color(0xFFF5F0E8); // crema cálido
  static const Color lightSurface       = Color(0xFFFDFBF7);
  static const Color lightSurfaceAlt    = Color(0xFFEDE8DD);
  static const Color lightPrimary       = Color(0xFF1A1A1A); // negro profundo
  static const Color lightSecondary     = Color(0xFF3D3D3D);
  static const Color lightAccent        = Color(0xFFC9A84C); // oro elegante
  static const Color lightAccentSoft    = Color(0xFFE8D5A3);
  static const Color lightAccentForeground = Color(0xFF7A5A00); // oro oscuro (AA sobre crema)
  static const Color lightBorder        = Color(0xFFD4CCBB);
  static const Color lightTextMuted     = Color(0xFF7A7469);

  // [COLOR-003]
  // ── Dark Theme (Dracula/Noche) ─────────────────────────────
  static const Color darkBackground     = Color(0xFF000000); // everything black
  static const Color darkSurface        = Color(0xFF080808);
  static const Color darkSurfaceAlt     = Color(0xFF111111);
  static const Color darkPrimary        = Color(0xFFFFFFFF); // white in fonts and menus
  static const Color darkSecondary      = Color(0xFF999999);
  static const Color darkAccent         = Color(0xFF5C0000); // darker blood
  static const Color darkAccentBright   = Color(0xFF8B0000); // red tintures blood like
  static const Color darkAccentForeground = Color(0xFFFF5252); // rojo legible como texto/icono
  static const Color darkBorder         = Color(0xFF1A1A1A);
  static const Color darkTextMuted      = Color(0xFF9E9E9E);

  // [COLOR-004]
  // ── Beast Mode (Override — siempre oscuro) ─────────────────
  static const Color beastBackground    = Color(0xFF000000);
  static const Color beastSurface       = Color(0xFF0A0A0A);
  static const Color beastAccent        = Color(0xFFFF0000); // pure red
  static const Color beastAccentGlow    = Color(0x66FF0000); // glow semitransparente
  static const Color beastEdge          = Color(0xFFCC0000); // borde pulsante

  // [COLOR-005]
  // ── Trail Colors ───────────────────────────────────────────
  // Light trail: negro → oro según intensidad
  static const Color trailLightLow      = Color(0xFF000000); // black
  static const Color trailLightHigh     = Color(0xFFC9A84C); // gold

  // Dark trail: rojo sangre → rojo sangre oscuro según intensidad
  static const Color trailDarkLow       = Color(0xFF8B0000); // blood 
  static const Color trailDarkHigh      = Color(0xFF4A0000); // darker blood

  // Beast trail: rojo eléctrico pulsante
  static const Color trailBeast         = Color(0xFFFF1A00);

  // [COLOR-006]
  // ── Nations (V1.5 ready) ───────────────────────────────────
  static const Color nationCondor       = Color(0xFF1A6B8A); // azul cielo andino
  static const Color nationPuma         = Color(0xFFB8430A); // naranja jaguar
  static const Color nationSerpiente    = Color(0xFF2D7A2D); // verde selva
  static const Color nationVicuna       = Color(0xFF8B6914); // dorado vicuña

  // [COLOR-007]
  // ── Prisma Rarities ────────────────────────────────────────
  static const Color prismaBronce       = Color(0xFF8B4513);
  static const Color prismaPlata        = Color(0xFFC0C0C0);
  static const Color prismaOro          = Color(0xFFFFD700);
  static const Color prismaLegendary    = Color(0xFFFFC107);

  // [COLOR-008]
  // ── Shared ────────────────────────────────────────────────
  static const Color success            = Color(0xFF2E7D32);
  static const Color warning            = Color(0xFFF57F17);
  static const Color error              = Color(0xFFB71C1C);
  static const Color transparent        = Colors.transparent;

  // [COLOR-009]
  // ── Feed Accent Colors ─────────────────────────────────────
  static const Color feedAccentCommon   = Color(0xFF9E9E9E);
  static const Color feedAccentRare     = Color(0xFF1976D2);
  static const Color feedAccentEpic     = Color(0xFF7B1FA2);
}

class HakuyColorScheme {
  final Color background;
  final Color surface;
  final Color primary;
  final Color accent;
  final Color accentForeground;
  final Color border;
  final Color textMuted;
  final Color error;
  final Color success;

  const HakuyColorScheme({
    required this.background,
    required this.surface,
    required this.primary,
    required this.accent,
    required this.accentForeground,
    required this.border,
    required this.textMuted,
    required this.error,
    required this.success,
  });

  static const HakuyColorScheme light = HakuyColorScheme(
    background: HakuyColors.lightBackground,
    surface: HakuyColors.lightSurface,
    primary: HakuyColors.lightPrimary,
    accent: HakuyColors.lightAccent,
    accentForeground: HakuyColors.lightAccentForeground,
    border: HakuyColors.lightBorder,
    textMuted: HakuyColors.lightTextMuted,
    error: HakuyColors.error,
    success: HakuyColors.success,
  );

  static const HakuyColorScheme dark = HakuyColorScheme(
    background: HakuyColors.darkBackground,
    surface: HakuyColors.darkSurface,
    primary: HakuyColors.darkPrimary,
    accent: HakuyColors.darkAccent,
    accentForeground: HakuyColors.darkAccentForeground,
    border: HakuyColors.darkBorder,
    textMuted: HakuyColors.darkTextMuted,
    error: HakuyColors.error,
    success: HakuyColors.success,
  );
}
