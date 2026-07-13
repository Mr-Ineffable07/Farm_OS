import 'package:flutter/material.dart';

class FarmOSColors {
  static const deepGreen = Color(0xFF1B4332);
  static const midGreen = Color(0xFF40916C);
  static const paleGreen = Color(0xFFD9ED92);
  static const amber = Color(0xFFF4A261);
  static const cream = Color(0xFFFEFAE0);
  static const nearBlack = Color(0xFF212529);
  static const grey = Color(0xFF6C757D);
  static const lightGrey = Color(0xFFE9ECEF);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: FarmOSColors.cream,
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: FarmOSColors.deepGreen,
        onPrimary: Colors.white,
        secondary: FarmOSColors.midGreen,
        onSecondary: Colors.white,
        tertiary: FarmOSColors.amber,
        onTertiary: Colors.white,
        error: const Color(0xFFBA1A1A),
        onError: Colors.white,
        surface: FarmOSColors.cream,
        onSurface: FarmOSColors.nearBlack,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: FarmOSColors.deepGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: FarmOSColors.lightGrey, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: FarmOSColors.deepGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: FarmOSColors.lightGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: FarmOSColors.lightGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: FarmOSColors.midGreen, width: 2),
        ),
        labelStyle: const TextStyle(color: FarmOSColors.grey),
        hintStyle: const TextStyle(color: FarmOSColors.grey),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: FarmOSColors.deepGreen,
        unselectedItemColor: FarmOSColors.grey,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: FarmOSColors.paleGreen,
        labelStyle: const TextStyle(
          color: FarmOSColors.deepGreen,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        side: BorderSide.none,
      ),
    );
  }
}
