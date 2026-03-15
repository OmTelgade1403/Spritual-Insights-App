import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Spiritual Color Palette
  static const Color deepSaffron = Color(0xFFD4A574); // Bhagwa
  static const Color gold = Color(0xFFFFD700);
  static const Color calmWhite = Color(0xFFFAF9F6);
  static const Color earthyBrown = Color(0xFF8B6F47);
  static const Color darkSpiritBlue = Color(0xFF1A2E4A);
  static const Color lightSaffron = Color(0xFFDEB887);

  // Other colors
  static const Color ruddyRed = Color(0xFFD32F2F);
  static const Color peacefulGreen = Color(0xFF2E7D32);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: deepSaffron,
      scaffoldBackgroundColor: calmWhite,

      colorScheme: const ColorScheme.light(
        primary: deepSaffron,
        secondary: earthyBrown,
        tertiary: gold,
        surface: calmWhite,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
      ),

      textTheme: TextTheme(
        displayLarge: GoogleFonts.poppins(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: darkSpiritBlue,
        ),
        displayMedium: GoogleFonts.poppins(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: darkSpiritBlue,
        ),
        headlineMedium: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: darkSpiritBlue,
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: darkSpiritBlue,
        ),
        titleLarge: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: darkSpiritBlue,
        ),
        titleMedium: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: darkSpiritBlue,
        ),
        bodyLarge: GoogleFonts.poppins(fontSize: 16, color: darkSpiritBlue),
        bodyMedium: GoogleFonts.poppins(fontSize: 14, color: darkSpiritBlue),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: calmWhite,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: darkSpiritBlue,
        ),
      ),

      buttonTheme: const ButtonThemeData(buttonColor: deepSaffron),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: deepSaffron,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: deepSaffron,
      scaffoldBackgroundColor: darkSpiritBlue,

      colorScheme: const ColorScheme.dark(
        primary: deepSaffron,
        secondary: earthyBrown,
        tertiary: gold,
        surface: darkSpiritBlue,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
      ),

      textTheme: TextTheme(
        displayLarge: GoogleFonts.poppins(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: calmWhite,
        ),
        bodyMedium: GoogleFonts.poppins(fontSize: 14, color: calmWhite),
      ),
    );
  }
}
