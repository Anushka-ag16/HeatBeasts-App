import 'package:flutter/material.dart';
import 'package:heatbeasts/config/theme/app_colors.dart';
import 'package:heatbeasts/config/theme/app_typography.dart';

final ThemeData darkThemeData = ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.primaryDark,
  scaffoldBackgroundColor: AppColors.darkBg,
  fontFamily: AppTypography.fontFamily,
  textTheme: AppTypography.darkTextTheme,
  useMaterial3: false,

  colorScheme: const ColorScheme.dark(
    primary: AppColors.primaryDark,
    secondary: AppColors.secondary,
    surface: AppColors.darkCard,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: AppColors.darkTextPrimary,
    error: AppColors.danger,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: false,
    iconTheme: IconThemeData(color: AppColors.darkTextPrimary),
    titleTextStyle: TextStyle(
      fontFamily: AppTypography.fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 24,
      color: AppColors.darkTextPrimary,
    ),
  ),

  cardTheme: const CardTheme(
    color: AppColors.darkCard,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.medium)),
    ),
    margin: EdgeInsets.zero,
  ),

  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: AppColors.darkSurface,
    contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      borderSide: BorderSide(color: AppColors.darkBorder, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      borderSide: BorderSide(color: AppColors.darkBorder, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      borderSide: BorderSide(color: AppColors.primaryDark, width: 1.4),
    ),
    hintStyle: TextStyle(
      color: AppColors.darkTextSecondary,
      fontSize: 14,
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.transparent, // to use gradient in custom widget
      foregroundColor: Colors.white,
      shadowColor: Colors.transparent,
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
    backgroundColor: Color(0xFF050816),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primaryDark,
    unselectedItemColor: AppColors.darkTextSecondary,
    showUnselectedLabels: true,
  ),

  chipTheme: ChipThemeData(
    backgroundColor: AppColors.darkSurface,
    selectedColor: Color.fromRGBO(0, 228, 255, 0.16),
    labelStyle: const TextStyle(
      color: AppColors.darkTextSecondary,
      fontFamily: AppTypography.fontFamily,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    shape: const StadiumBorder(
      side: BorderSide(color: Colors.transparent),
    ),
  ),

  dividerColor: AppColors.darkBorder,
);
