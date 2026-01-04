import 'package:flutter/material.dart';
import 'package:heatbeasts/config/theme/app_colors.dart';
import 'package:heatbeasts/config/theme/app_typography.dart';

final ThemeData lightThemeData = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.lightBg,
  fontFamily: AppTypography.fontFamily,
  textTheme: AppTypography.lightTextTheme,
  useMaterial3: false,

  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.lightCard,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: AppColors.lightTextPrimary,
    error: AppColors.danger,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.lightBg,
    elevation: 0,
    centerTitle: false,
    iconTheme: IconThemeData(color: AppColors.lightTextPrimary),
    titleTextStyle: TextStyle(
      fontFamily: AppTypography.fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 24,
      color: AppColors.lightTextPrimary,
    ),
  ),

  cardTheme: const CardTheme(
    color: AppColors.lightCard,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.medium)),
    ),
    margin: EdgeInsets.zero,
  ),

  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      borderSide: BorderSide(color: AppColors.lightBorder, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      borderSide: BorderSide(color: AppColors.lightBorder, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      borderSide: BorderSide(color: AppColors.primary, width: 1.4),
    ),
    hintStyle: TextStyle(
      color: AppColors.lightTextSecondary,
      fontSize: 14,
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      ),
      textStyle: const TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
    ),
  ),

  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.lightTextSecondary,
    showUnselectedLabels: true,
  ),

  chipTheme: ChipThemeData(
    backgroundColor: AppColors.lightSurface,
    selectedColor: Color.fromRGBO(255, 178, 44, 0.12),
    labelStyle: const TextStyle(
      color: AppColors.lightTextSecondary,
      fontFamily: AppTypography.fontFamily,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    shape: const StadiumBorder(
      side: BorderSide(color: Colors.transparent),
    ),
  ),

  dividerColor: AppColors.lightBorder,
);
