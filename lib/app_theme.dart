import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FuelTrackTheme {
  // ── Brand Colors ────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFFE94560);       // energetic red
  static const Color primaryDark = Color(0xFFC73652);
  static const Color surface = Color(0xFF0F0F1A);       // deep space dark
  static const Color surfaceCard = Color(0xFF1A1A2E);   // card bg dark
  static const Color surfaceElevated = Color(0xFF22223A);
  static const Color textPrimary = Color(0xFFF8F9FA);
  static const Color textSecondary = Color(0xFFADB5BD);
  static const Color textMuted = Color(0xFF6C757D);
  static const Color accent = Color(0xFF4CC9F0);        // electric blue
  static const Color accentGreen = Color(0xFF56CFE1);
  static const Color gold = Color(0xFFFFD700);

  // ── Light Mode Colors ───────────────────────────────────────────────────────
  static const Color lightSurface = Color(0xFFF8F9FA);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightElevated = Color(0xFFF0F0F5);
  static const Color lightText = Color(0xFF1A1A2E);
  static const Color lightTextSecondary = Color(0xFF555577);

  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: accent,
        surface: surfaceCard,
        onPrimary: Colors.white,
        onSurface: textPrimary,
      ),
      textTheme: GoogleFonts.dmSansTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 42, fontWeight: FontWeight.w800,
          color: textPrimary, letterSpacing: -1.5,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 32, fontWeight: FontWeight.w700,
          color: textPrimary, letterSpacing: -1.0,
        ),
        headlineLarge: GoogleFonts.spaceGrotesk(
          fontSize: 26, fontWeight: FontWeight.w700,
          color: textPrimary, letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          fontSize: 22, fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyLarge: GoogleFonts.dmSans(
          fontSize: 16, color: textSecondary, height: 1.6,
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14, color: textSecondary, height: 1.5,
        ),
        labelLarge: GoogleFonts.dmSans(
          fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white,
        ),
      ),
      useMaterial3: true,
    );
  }

  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightSurface,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: accent,
        surface: lightCard,
        onPrimary: Colors.white,
        onSurface: lightText,
      ),
      textTheme: GoogleFonts.dmSansTextTheme(ThemeData.light().textTheme).copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 42, fontWeight: FontWeight.w800,
          color: lightText, letterSpacing: -1.5,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 32, fontWeight: FontWeight.w700,
          color: lightText, letterSpacing: -1.0,
        ),
        headlineLarge: GoogleFonts.spaceGrotesk(
          fontSize: 26, fontWeight: FontWeight.w700,
          color: lightText, letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          fontSize: 22, fontWeight: FontWeight.w600,
          color: lightText,
        ),
        bodyLarge: GoogleFonts.dmSans(
          fontSize: 16, color: lightTextSecondary, height: 1.6,
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14, color: lightTextSecondary, height: 1.5,
        ),
        labelLarge: GoogleFonts.dmSans(
          fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white,
        ),
      ),
      useMaterial3: true,
    );
  }
}
