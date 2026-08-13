import 'package:flutter/material.dart';
import '../values/app_colors.dart';

class AppTheme {
  AppTheme._();

  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.canvasDefault,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.accentEmphasis,
      primary: AppColors.accentEmphasis,
      onPrimary: Colors.white,
      secondary: AppColors.successEmphasis,
      onSecondary: Colors.white,
      surface: AppColors.canvasDefault,
      onSurface: AppColors.fgDefault,
      error: AppColors.dangerEmphasis,
      outline: AppColors.borderDefault,
      surfaceVariant: AppColors.canvasSubtle,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.canvasDefault,
      foregroundColor: AppColors.fgDefault,
      elevation: 0,
      centerTitle: false,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        color: AppColors.fgDefault,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.canvasDefault,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.borderDefault, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.canvasSubtle,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderDefault),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderDefault),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.accentEmphasis, width: 2),
      ),
      hintStyle: const TextStyle(color: AppColors.fgSubtle),
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: AppColors.fgDefault,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
      titleMedium: TextStyle(
        color: AppColors.fgDefault,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
      bodyLarge: TextStyle(color: AppColors.fgDefault, fontSize: 16),
      bodyMedium: TextStyle(color: AppColors.fgDefault, fontSize: 14),
      bodySmall: TextStyle(color: AppColors.fgMuted, fontSize: 12),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.successEmphasis,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.borderMuted,
      thickness: 1,
      space: 1,
    ),
  );
}
