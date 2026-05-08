import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color primarySeedColor = Color(0xFFD32F2F);

class AppTheme {
  static ThemeData get lightTheme {
    final textTheme = _getTextTheme(brightness: Brightness.light);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primarySeedColor,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
      ),
      elevatedButtonTheme: _getElevatedButtonTheme(colorScheme),
      inputDecorationTheme: _getInputDecorationTheme(colorScheme),
      cardTheme: _getCardTheme(colorScheme),
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }

  static ThemeData get darkTheme {
    final textTheme = _getTextTheme(brightness: Brightness.dark);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primarySeedColor,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 2,
      ),
      elevatedButtonTheme: _getElevatedButtonTheme(colorScheme),
      inputDecorationTheme: _getInputDecorationTheme(colorScheme),
      cardTheme: _getCardTheme(colorScheme),
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }

  static TextTheme _getTextTheme({required Brightness brightness}) {
    final textColor = brightness == Brightness.light
        ? Colors.black87
        : const Color(0xDDFFFFFF);

    return TextTheme(
      displayLarge: GoogleFonts.lobster(
          fontSize: 48, fontWeight: FontWeight.bold, color: primarySeedColor),
      titleLarge: GoogleFonts.roboto(
          fontSize: 22, fontWeight: FontWeight.bold, color: textColor),
      bodyMedium: GoogleFonts.roboto(fontSize: 16, color: textColor),
      labelLarge: GoogleFonts.roboto(
          fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
    );
  }

  static ElevatedButtonThemeData _getElevatedButtonTheme(
      ColorScheme colorScheme) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      ),
    );
  }

  static InputDecorationTheme _getInputDecorationTheme(
      ColorScheme colorScheme) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
    );
  }

  static CardThemeData _getCardTheme(ColorScheme colorScheme) {
    return CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      color: colorScheme.surface,
    );
  }
}
