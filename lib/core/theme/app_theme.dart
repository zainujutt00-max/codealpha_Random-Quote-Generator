// lib/core/theme/app_theme.dart
// Material 3 ThemeData for light and dark modes.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFEDE9FE),
    onPrimaryContainer: AppColors.primaryDark,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFFFE4EA),
    onSecondaryContainer: Color(0xFF7F1D1D),
    tertiary: AppColors.accent,
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFD1FAE5),
    onTertiaryContainer: Color(0xFF064E3B),
    error: AppColors.error,
    onError: Colors.white,
    errorContainer: Color(0xFFFEE2E2),
    onErrorContainer: Color(0xFF7F1D1D),
    surface: AppColors.surfaceLight,
    onSurface: AppColors.textPrimaryLight,
    surfaceContainerHighest: Color(0xFFEDE9FE),
    onSurfaceVariant: AppColors.textSecondaryLight,
    outline: Color(0xFFD1D5DB),
    shadow: Colors.black,
    inverseSurface: AppColors.surfaceDark,
    onInverseSurface: AppColors.textPrimaryDark,
    inversePrimary: Color(0xFFA78BFA),
    scrim: Colors.black,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFA78BFA),
    onPrimary: Color(0xFF1A1A2E),
    primaryContainer: AppColors.primaryDark,
    onPrimaryContainer: Color(0xFFEDE9FE),
    secondary: Color(0xFFFF8FAB),
    onSecondary: Color(0xFF1A1A2E),
    secondaryContainer: Color(0xFF7F1D1D),
    onSecondaryContainer: Color(0xFFFFE4EA),
    tertiary: Color(0xFF6EE7B7),
    onTertiary: Color(0xFF064E3B),
    tertiaryContainer: Color(0xFF064E3B),
    onTertiaryContainer: Color(0xFFD1FAE5),
    error: Color(0xFFFCA5A5),
    onError: Color(0xFF7F1D1D),
    errorContainer: Color(0xFF991B1B),
    onErrorContainer: Color(0xFFFEE2E2),
    surface: AppColors.surfaceDark,
    onSurface: AppColors.textPrimaryDark,
    surfaceContainerHighest: AppColors.cardDark,
    onSurfaceVariant: AppColors.textSecondaryDark,
    outline: Color(0xFF4B5563),
    shadow: Colors.black,
    inverseSurface: AppColors.surfaceLight,
    onInverseSurface: AppColors.textPrimaryLight,
    inversePrimary: AppColors.primary,
    scrim: Colors.black,
  );

  static ThemeData lightTheme({double textScaleFactor = 1.0}) {
    final base = _buildTheme(
      colorScheme: _lightColorScheme,
      brightness: Brightness.light,
      textScaleFactor: textScaleFactor,
    );
    return base;
  }

  static ThemeData darkTheme({double textScaleFactor = 1.0}) {
    final base = _buildTheme(
      colorScheme: _darkColorScheme,
      brightness: Brightness.dark,
      textScaleFactor: textScaleFactor,
    );
    return base;
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Brightness brightness,
    required double textScaleFactor,
  }) {
    final isLight = brightness == Brightness.light;

    final textTheme = GoogleFonts.poppinsTextTheme(
      TextTheme(
        displayLarge: TextStyle(fontSize: 57 * textScaleFactor, fontWeight: FontWeight.w700),
        displayMedium: TextStyle(fontSize: 45 * textScaleFactor, fontWeight: FontWeight.w700),
        displaySmall: TextStyle(fontSize: 36 * textScaleFactor, fontWeight: FontWeight.w600),
        headlineLarge: TextStyle(fontSize: 32 * textScaleFactor, fontWeight: FontWeight.w700),
        headlineMedium: TextStyle(fontSize: 28 * textScaleFactor, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(fontSize: 24 * textScaleFactor, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(fontSize: 22 * textScaleFactor, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 16 * textScaleFactor, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(fontSize: 14 * textScaleFactor, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontSize: 16 * textScaleFactor),
        bodyMedium: TextStyle(fontSize: 14 * textScaleFactor),
        bodySmall: TextStyle(fontSize: 12 * textScaleFactor),
        labelLarge: TextStyle(fontSize: 14 * textScaleFactor, fontWeight: FontWeight.w600),
        labelMedium: TextStyle(fontSize: 12 * textScaleFactor, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(fontSize: 11 * textScaleFactor),
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: isLight ? AppColors.backgroundLight : AppColors.backgroundDark,

      // AppBar
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20 * textScaleFactor,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),

      // Card
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: isLight ? AppColors.surfaceLight : AppColors.cardDark,
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.poppins(
            fontSize: 14 * textScaleFactor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Filled Button
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.poppins(
            fontSize: 14 * textScaleFactor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: GoogleFonts.poppins(
            fontSize: 14 * textScaleFactor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Icon Button
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: isLight ? AppColors.textPrimaryLight : AppColors.textPrimaryDark,
        ),
      ),

      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight ? Colors.white : AppColors.cardDark,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: isLight ? AppColors.textSecondaryLight : AppColors.textSecondaryDark),
      ),

      // Bottom Navigation
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isLight ? AppColors.surfaceLight : AppColors.surfaceDark,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: isLight ? AppColors.textSecondaryLight : AppColors.textSecondaryDark,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // NavigationBar (Material 3)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isLight ? AppColors.surfaceLight : AppColors.surfaceDark,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.15),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.poppins(
              fontSize: 12 * textScaleFactor,
              fontWeight: FontWeight.w600,
              color: colorScheme.primary,
            );
          }
          return GoogleFonts.poppins(
            fontSize: 12 * textScaleFactor,
            color: isLight ? AppColors.textSecondaryLight : AppColors.textSecondaryDark,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: colorScheme.primary, size: 24);
          }
          return IconThemeData(
            color: isLight ? AppColors.textSecondaryLight : AppColors.textSecondaryDark,
            size: 24,
          );
        }),
      ),

      // Drawer
      drawerTheme: DrawerThemeData(
        backgroundColor: isLight ? AppColors.surfaceLight : AppColors.surfaceDark,
        elevation: 16,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: isLight ? Colors.grey.shade200 : Colors.grey.shade800,
        thickness: 1,
        space: 1,
      ),

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: isLight ? const Color(0xFFEDE9FE) : AppColors.cardDark,
        selectedColor: colorScheme.primary,
        labelStyle: GoogleFonts.poppins(fontSize: 13 * textScaleFactor),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      // SnackBar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isLight ? AppColors.textPrimaryLight : AppColors.surfaceLight,
        contentTextStyle: GoogleFonts.poppins(
          color: isLight ? Colors.white : AppColors.textPrimaryLight,
          fontSize: 14 * textScaleFactor,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
