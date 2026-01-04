import 'package:flutter/material.dart';
import 'package:heatbeasts/config/theme/app_colors.dart';

class AppTypography {
  static const String fontFamily = 'SF Pro Display'; // or your chosen font

  static TextTheme lightTextTheme = const TextTheme(
    headlineLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 32,
      color: AppColors.lightTextPrimary,
      letterSpacing: 0.2,
    ),
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 22,
      color: AppColors.lightTextPrimary,
    ),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: 18,
      color: AppColors.lightTextPrimary,
    ),
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: 16,
      color: AppColors.lightTextPrimary,
    ),
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColors.lightTextSecondary,
    ),
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: Colors.white,
    ),
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: 12,
      color: AppColors.lightTextSecondary,
    ),
  );

  static TextTheme darkTextTheme = lightTextTheme.copyWith(
    headlineLarge: lightTextTheme.headlineLarge?.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    titleLarge: lightTextTheme.titleLarge?.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    titleMedium: lightTextTheme.titleMedium?.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    bodyLarge: lightTextTheme.bodyLarge?.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    bodyMedium: lightTextTheme.bodyMedium?.copyWith(
      color: AppColors.darkTextSecondary,
    ),
    labelLarge: lightTextTheme.labelLarge?.copyWith(
      color: Colors.white,
    ),
    labelMedium: lightTextTheme.labelMedium?.copyWith(
      color: AppColors.darkTextSecondary,
    ),
  );
}
