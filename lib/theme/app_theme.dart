import 'package:flutter/material.dart';

class AppTheme {
  // Metode 60-30-10 Color Scheme untuk Aplikasi Keuangan
  // 60% - Warna dominan (Background & Surface)
  // 30% - Warna sekunder (Primary & Container)
  // 10% - Warna aksen (Accent & Action)

  // Light Theme Colors - Modern Soft Palette
  static const Color _lightPrimary = Color(0xFF6366F1); // Indigo modern
  static const Color _lightPrimaryContainer = Color(0xFFEEF2FF);
  static const Color _lightSecondary = Color(0xFF10B981); // Emerald fresh
  static const Color _lightSecondaryContainer = Color(0xFFECFDF5);
  static const Color _lightTertiary = Color(0xFFF59E0B); // Amber warm
  static const Color _lightTertiaryContainer = Color(0xFFFEF3C7);
  static const Color _lightSurface = Color(0xFFFAFAFC);
  static const Color _lightBackground = Color(0xFFFFFFFF);
  static const Color _lightError = Color(0xFFEF4444);

  // Dark Theme Colors - Modern Soft Dark Palette
  static const Color _darkPrimary = Color(0xFF818CF8); // Indigo lighter
  static const Color _darkPrimaryContainer = Color(0xFF312E81);
  static const Color _darkSecondary = Color(0xFF34D399); // Emerald bright
  static const Color _darkSecondaryContainer = Color(0xFF065F46);
  static const Color _darkTertiary = Color(0xFFFBBF24); // Amber bright
  static const Color _darkTertiaryContainer = Color(0xFF92400E);
  static const Color _darkSurface = Color(0xFF1F2937); // Slate soft
  static const Color _darkBackground = Color(0xFF111827); // Slate darker
  static const Color _darkError = Color(0xFFFB7185);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: _lightPrimary,
      primaryContainer: _lightPrimaryContainer,
      secondary: _lightSecondary,
      secondaryContainer: _lightSecondaryContainer,
      tertiary: _lightTertiary,
      tertiaryContainer: _lightTertiaryContainer,
      surface: _lightSurface,
      error: _lightError,
      onPrimary: Colors.white,
      onPrimaryContainer: Color(0xFF1B5E20),
      onSecondary: Colors.white,
      onSecondaryContainer: Color(0xFF0D47A1),
      onTertiary: Colors.white,
      onTertiaryContainer: Color(0xFFE65100),
      onSurface: Color(0xFF212121),
      onError: Colors.white,
    ),

    // AppBar Theme
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: _lightSurface,
      foregroundColor: Color(0xFF212121),
      titleTextStyle: TextStyle(
        color: Color(0xFF212121),
        fontSize: 14,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: _lightBackground,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _lightBackground,
      selectedItemColor: _lightPrimary,
      unselectedItemColor: Colors.grey[500],
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _lightTertiary,
      foregroundColor: Colors.white,
    ),

    // Chip Theme
    chipTheme: ChipThemeData(
      backgroundColor: _lightPrimaryContainer,
      labelStyle: TextStyle(color: _lightPrimary, fontWeight: FontWeight.w600),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),

    // Divider Theme
    dividerTheme: DividerThemeData(color: Colors.grey[300], thickness: 1),

    // Text Theme
    textTheme: TextTheme(
      labelLarge: TextStyle(
        color: _lightPrimary,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
      titleMedium: TextStyle(
        color: Color(0xFF212121),
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
      bodyLarge: TextStyle(
        color: Color(0xFF212121),
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(color: Colors.grey[600], fontSize: 14),
      bodySmall: TextStyle(color: Colors.grey[600], fontSize: 12),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: _darkPrimary,
      primaryContainer: _darkPrimaryContainer,
      secondary: _darkSecondary,
      secondaryContainer: _darkSecondaryContainer,
      tertiary: _darkTertiary,
      tertiaryContainer: _darkTertiaryContainer,
      surface: _darkSurface,
      error: _darkError,
      onPrimary: Color(0xFF1B5E20),
      onPrimaryContainer: Color(0xFFC8E6C9),
      onSecondary: Color(0xFF0D47A1),
      onSecondaryContainer: Color(0xFFBBDEFB),
      onTertiary: Color(0xFFE65100),
      onTertiaryContainer: Color(0xFFFFE0B2),
      onSurface: Color(0xFFE0E0E0),
      onError: Color(0xFF1B5E20),
    ),

    // AppBar Theme
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: _darkSurface,
      foregroundColor: Color(0xFFE0E0E0),
      titleTextStyle: TextStyle(
        color: Color(0xFFE0E0E0),
        fontSize: 14,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: _darkSurface,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _darkBackground,
      selectedItemColor: _darkPrimary,
      unselectedItemColor: Colors.grey[600],
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _darkTertiary,
      foregroundColor: Color(0xFFE65100),
    ),

    // Chip Theme
    chipTheme: ChipThemeData(
      backgroundColor: _darkPrimaryContainer,
      labelStyle: TextStyle(color: _darkPrimary, fontWeight: FontWeight.w600),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),

    // Divider Theme
    dividerTheme: DividerThemeData(color: Colors.grey[800], thickness: 1),

    // Text Theme
    textTheme: TextTheme(
      labelLarge: TextStyle(
        color: _darkPrimary,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
      titleMedium: TextStyle(
        color: Color(0xFFE0E0E0),
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
      bodyLarge: TextStyle(
        color: Color(0xFFE0E0E0),
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(color: Colors.grey[400], fontSize: 14),
      bodySmall: TextStyle(color: Colors.grey[500], fontSize: 12),
    ),
  );
}
