import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpaceTheme {
  // Colors
  static const Color bgDeepStart = Color(0xFF0A0E27);
  static const Color bgDeepEnd = Color(0xFF1A1464);
  static const Color cosmicPurple = Color(0xFF8B5CF6);
  static const Color cometBlue = Color(0xFF06B6D4);
  static const Color goldenStar = Color(0xFFFFC107);
  static const Color alienGreen = Color(0xFF10B981);
  static const Color redAlert = Color(0xFFFF5252);
  static const Color cardGlass = Color(0x14FFFFFF); // rgba(255,255,255,0.08)
  static const Color cardGlassBorder = Color(0x26FFFFFF); // rgba(255,255,255,0.15)
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0B8D8);
  static const Color orangeAccent = Color(0xFFFF9800);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgDeepStart, bgDeepEnd],
  );

  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cosmicPurple, cometBlue],
  );

  static const LinearGradient verbalGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7C3AED), Color(0xFF8B5CF6)],
  );

  static const LinearGradient quantGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0284C7), Color(0xFF06B6D4)],
  );

  static const LinearGradient nonverbalGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEA580C), Color(0xFFFF9800)],
  );

  static const LinearGradient fullMissionGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD97706), Color(0xFFFFC107)],
  );

  static ThemeData get themeData {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDeepStart,
      colorScheme: const ColorScheme.dark(
        primary: cosmicPurple,
        secondary: cometBlue,
        surface: bgDeepStart,
        error: redAlert,
      ),
      textTheme: GoogleFonts.nunitoTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.fredokaOne(
          fontSize: 48,
          color: textPrimary,
          letterSpacing: 1.2,
        ),
        displayMedium: GoogleFonts.fredokaOne(
          fontSize: 36,
          color: textPrimary,
          letterSpacing: 1.0,
        ),
        displaySmall: GoogleFonts.fredokaOne(
          fontSize: 28,
          color: textPrimary,
        ),
        headlineLarge: GoogleFonts.fredokaOne(
          fontSize: 24,
          color: textPrimary,
        ),
        headlineMedium: GoogleFonts.fredokaOne(
          fontSize: 20,
          color: textPrimary,
        ),
        bodyLarge: GoogleFonts.nunito(
          fontSize: 18,
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: GoogleFonts.nunito(
          fontSize: 16,
          color: textSecondary,
          fontWeight: FontWeight.w500,
        ),
        labelLarge: GoogleFonts.nunito(
          fontSize: 16,
          color: textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
      useMaterial3: true,
    );
  }
}
