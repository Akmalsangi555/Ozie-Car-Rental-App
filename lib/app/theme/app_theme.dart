import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';

class Themes {
  static final light = ThemeData(
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.grey.shade50,
    colorScheme: colorScheme,
    cardColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.textColorBlack,
    ),
    primaryColor: colorScheme.primary,
    useMaterial3: true,
    textTheme: _baseTextTheme().apply(
      bodyColor: AppColors.textColorBlack,
      displayColor: AppColors.textColorBlack,
    ),
  );

  static final dark = ThemeData(
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    colorScheme: colorScheme.copyWith(brightness: Brightness.dark),
    cardColor: Colors.grey[800],
    appBarTheme: AppBarTheme(
      elevation: 5,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
    ),
    primaryColor: colorScheme.primary,
    useMaterial3: true,
    textTheme: _baseTextTheme().apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ),
  );

  static TextTheme _baseTextTheme() => const TextTheme(
    displayLarge: AppTextStyles.heading1,
    displayMedium: AppTextStyles.heading2,
    displaySmall: AppTextStyles.heading3,
    headlineLarge: AppTextStyles.heading1,
    headlineMedium: AppTextStyles.heading2,
    headlineSmall: AppTextStyles.heading3,
    titleLarge: AppTextStyles.heading3,
    titleMedium: AppTextStyles.buttonText,
    titleSmall: AppTextStyles.bodyMedium,
    bodyLarge: AppTextStyles.bodyLarge,
    bodyMedium: AppTextStyles.bodyMedium,
    bodySmall: AppTextStyles.bodySmall,
    labelLarge: AppTextStyles.bodyMedium,
    labelMedium: AppTextStyles.bodySmall,
    labelSmall: AppTextStyles.bodySmall,
  );

  static ColorScheme get colorScheme =>
      ColorScheme.fromSeed(seedColor: Palette.primaryMaterialColor);
}
