import 'package:flutter/material.dart';

/// Juega! unified color palette
class JuegaColors {
  JuegaColors._();

  // ── Light Theme (Clásico/Día) ──────────────────────────────
  static const Color lightBackground    = Color(0xFFF5F0E8); // crema cálido
  static const Color lightSurface       = Color(0xFFFDFBF7);
  static const Color lightSurfaceAlt    = Color(0xFFEDE8DD);
  static const Color lightPrimary       = Color(0xFF1A1A1A); // negro profundo
  static const Color lightSecondary     = Color(0xFF3D3D3D);
  static const Color lightAccent        = Color(0xFFC9A84C); // oro elegante
  static const Color lightAccentSoft    = Color(0xFFE8D5A3);
  static const Color lightBorder        = Color(0xFFD4CCBB);
  static const Color lightTextMuted     = Color(0xFF7A7469);

  // ── Dark Theme (Dracula/Noche) ─────────────────────────────
  static const Color darkBackground     = Color(0xFF0A0A0A); // negro absoluto
  static const Color darkSurface        = Color(0xFF111111);
  static const Color darkSurfaceAlt     = Color(0xFF1A1A1A);
  static const Color darkPrimary        = Color(0xFFF8F8F2); // blanco Dracula
  static const Color darkSecondary      = Color(0xFFCCCCBB);
  static const Color darkAccent         = Color(0xFF8B0000); // rojo sangre oscuro
  static const Color darkAccentBright   = Color(0xFFCC2200); // rojo brillante
  static const Color darkBorder         = Color(0xFF2A2A2A);
  static const Color darkTextMuted      = Color(0xFF666666);

  // ── Beast Mode (Override — siempre oscuro) ─────────────────
  static const Color beastBackground    = Color(0xFF050505);
  static const Color beastSurface       = Color(0xFF0D0D0D);
  static const Color beastAccent        = Color(0xFFFF1A00); // rojo eléctrico
  static const Color beastAccentGlow    = Color(0x66FF1A00); // glow semitransparente
  static const Color beastEdge          = Color(0xFFFF3300); // borde pulsante

  // ── Trail Colors ───────────────────────────────────────────
  // Light trail: negro → oro según intensidad
  static const Color trailLightLow      = Color(0xFF1A1A1A);
  static const Color trailLightHigh     = Color(0xFFC9A84C);

  // Dark trail: rojo sangre → rojo brillante según intensidad
  static const Color trailDarkLow       = Color(0xFF5C0000);
  static const Color trailDarkHigh      = Color(0xFFCC2200);

  // Beast trail: rojo eléctrico pulsante
  static const Color trailBeast         = Color(0xFFFF1A00);

  // ── Nations (V1.5 ready) ───────────────────────────────────
  static const Color nationCondor       = Color(0xFF1A6B8A); // azul cielo andino
  static const Color nationPuma         = Color(0xFFB8430A); // naranja jaguar
  static const Color nationSerpiente    = Color(0xFF2D7A2D); // verde selva
  static const Color nationVicuna       = Color(0xFF8B6914); // dorado vicuña

  // ── Prisma Rarities ────────────────────────────────────────
  static const Color prismaCommon       = Color(0xFF9E9E9E);
  static const Color prismaRare         = Color(0xFF1976D2);
  static const Color prismaEpic         = Color(0xFF7B1FA2);
  static const Color prismaLegendary    = Color(0xFFFFC107);

  // ── Shared ────────────────────────────────────────────────
  static const Color success            = Color(0xFF2E7D32);
  static const Color warning            = Color(0xFFF57F17);
  static const Color error              = Color(0xFFB71C1C);
  static const Color transparent        = Colors.transparent;
}
