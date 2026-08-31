import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryGreen =
      Color(0xFF7CB342); // Adjust to match design (Light Green)
  static const Color secondaryGreen = Color(0xFF558B2F);
  static const Color backgroundLight = Color(0xFFF9FAF9);
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF1E2022);
  static const Color textLight = Color(0xFF9AA0A6);
  static const Color highlightRed = Color(0xFFF05B48); // For calories/likes
  static const Color lightBlue = Color(0xFF4A90E2);
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: backgroundLight,
      primaryColor: primaryGreen,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        primary: primaryGreen,
        surface: backgroundLight,
      ),
      textTheme: GoogleFonts.interTextTheme().copyWith(
        titleLarge:
            GoogleFonts.inter(color: textDark, fontWeight: FontWeight.bold),
        titleMedium:
            GoogleFonts.inter(color: textDark, fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.inter(color: textDark),
        bodyMedium: GoogleFonts.inter(color: textLight),
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textDark),
      ),
    );
  }
}
