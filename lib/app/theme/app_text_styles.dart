
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';

class AppTextStyles {
  // Heading text (Archivo)
  static const heading1 = TextStyle(
    fontFamily: 'Archivo',
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 1.1,
  );

  static const heading2 = TextStyle(
    fontFamily: 'Archivo',
    fontSize: 34,
    fontWeight: FontWeight.w700,
  );

  static const heading3 = TextStyle(
    fontFamily: 'Archivo',
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  // Subtitle and Body text (Poppins)
  static const subtitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    // height: 1.5,
  );

  static const bodyLarge = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static const bodyMedium = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const bodySmall = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static const buttonText = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
}


class AppTextStyle {
  AppTextStyle._();
  static const TextStyle heading1 = TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark);
  static const TextStyle heading2 = TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark);
  static const TextStyle heading3 = TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textDark);
  static const TextStyle subtitle = TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textDark);
  static const TextStyle body = TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textMedium);
  static const TextStyle bodySmall = TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: AppColors.textLight);
  static const TextStyle caption = TextStyle(fontSize: 11, fontWeight: FontWeight.normal, color: AppColors.textLight);
  static const TextStyle price = TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary);
  static const TextStyle buttonText = TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.white);
  static const TextStyle link = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.primary, decoration: TextDecoration.underline);
}

