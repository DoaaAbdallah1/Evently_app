import 'package:evently_app/core/constants/app_text_style.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class AppTheme {
  // Light Theme
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,

      primary: AppColors.primary,
      onPrimary: AppColors.white,

      secondary: AppColors.white,
      onSecondary: AppColors.lightSecondaryText,

      tertiary: AppColors.success,
      onTertiary: AppColors.white,

      error: AppColors.error,
      onError: AppColors.white,

      surface: AppColors.lightBackground,
      onSurface: AppColors.lightMainText,
      surfaceContainerHighest: AppColors.lightBackground,

      outline: AppColors.lightBorder,

      inverseSurface: AppColors.darkBackground,
      onInverseSurface: AppColors.white,
      inversePrimary: AppColors.primaryDark,
    );

    return _buildTheme(colorScheme);
  }

  // Dark Theme
  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,

      primary: AppColors.primaryDark,
      onPrimary: AppColors.darkMainText,

      secondary: AppColors.darkInput,
      onSecondary: AppColors.darkSecondaryText,

      tertiary: AppColors.success,
      onTertiary: AppColors.darkBackground,

      error: AppColors.error,
      onError: AppColors.white,

      surface: AppColors.darkBackground,
      onSurface: AppColors.darkMainText,
      surfaceContainerHighest: AppColors.darkInput,

      outline: AppColors.darkBorder,

      inverseSurface: AppColors.white,
      onInverseSurface: AppColors.darkBackground,
      inversePrimary: AppColors.primary,
    );

    return _buildTheme(colorScheme);
  }

  // Shared Theme Configuration

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    final isDark = colorScheme.brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      textTheme: TextTheme(
        displayLarge: AppTextStyle.semiBold24,
        displayMedium: AppTextStyle.semiBold20,
        headlineLarge: AppTextStyle.semiBold18,
        headlineMedium: AppTextStyle.medium18,
        headlineSmall: AppTextStyle.semiBold16,
        titleLarge: AppTextStyle.semiBold16,
        titleMedium: AppTextStyle.medium16,
        titleSmall: AppTextStyle.medium14,
        bodyLarge: AppTextStyle.regular16,
        bodyMedium: AppTextStyle.regular14,
        bodySmall: AppTextStyle.regular12,
        labelLarge: AppTextStyle.semiBold14,
        labelMedium: AppTextStyle.medium12,
        labelSmall: AppTextStyle.regular12,
      ),

      scaffoldBackgroundColor: colorScheme.surface,

      disabledColor: AppColors.disabled,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,

        titleTextStyle: AppTextStyle.medium18.copyWith(color: colorScheme.onSurface),

        iconTheme: IconThemeData(color: colorScheme.onSurface),

        actionsIconTheme: IconThemeData(color: colorScheme.onSurface),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: EdgeInsets.all(16),
          minimumSize: const Size(double.infinity, 48),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: AppTextStyle.medium20,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.all(16),
          minimumSize: const Size(double.infinity, 48),

          backgroundColor: colorScheme.secondary,
          foregroundColor: colorScheme.primary,

          textStyle: AppTextStyle.medium16,

          side: BorderSide(color: colorScheme.outline, width: 1.5),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          elevation: 0,
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(colorScheme.onPrimary),
        padding: EdgeInsets.zero,

        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.surfaceContainerHighest;
        }),

        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.outline;
        }),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,

        hintStyle: TextStyle(
          color: isDark
              ? AppColors.darkSecondaryText
              : AppColors.lightSecondaryText,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: AppColors.disabled,
        selectedLabelStyle: AppTextStyle.medium12,
        unselectedLabelStyle: AppTextStyle.regular12,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
    );
  }
}
