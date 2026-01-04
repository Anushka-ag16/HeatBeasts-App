import 'package:flutter/material.dart';
import 'package:heatbeasts/config/theme/app_colors.dart';

/// Common box decoration patterns
class AppDecorations {
  AppDecorations._();

  // ============ Light Theme Cards ============

  static BoxDecoration get lightCard => BoxDecoration(
        color: AppColors.lightCard,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        boxShadow: AppShadows.cardShadow,
      );

  static BoxDecoration get lightCardLarge => BoxDecoration(
        color: AppColors.lightCard,
        borderRadius: BorderRadius.circular(AppRadius.large),
        boxShadow: AppShadows.cardShadow,
      );

  static BoxDecoration get lightSurface => BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppRadius.small),
      );

  // ============ Dark Theme Cards ============

  static BoxDecoration get darkCard => BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        boxShadow: AppShadows.cardShadowDark,
      );

  static BoxDecoration get darkCardGradient => BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        gradient: AppColors.darkCardGradient,
      );

  // ============ Special Cards ============

  static BoxDecoration get liveMatchCard => const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
        gradient: LinearGradient(
          colors: [Color(0xFF1A1F38), Color(0xFF0A0E1A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      );

  static BoxDecoration get proGearCard => const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.medium)),
        gradient: LinearGradient(
          colors: [Color(0xFF2D1F47), Color(0xFF1A1229)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      );

  static BoxDecoration get newsCard => BoxDecoration(
        color: AppColors.lightCard,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        boxShadow: AppShadows.cardShadow,
      );

  // ============ Buttons & Badges ============

  static BoxDecoration get primaryButton => BoxDecoration(
        gradient: AppColors.lightCtaGradient,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      );

  static BoxDecoration get liveBadge => BoxDecoration(
        color: AppColors.danger,
        borderRadius: BorderRadius.circular(8),
      );

  static BoxDecoration get primaryBadge => BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      );

  static BoxDecoration get successBadge => BoxDecoration(
        color: const Color.fromRGBO(46, 204, 113, 0.1),
        borderRadius: BorderRadius.circular(8),
      );

  // ============ Input Fields ============

  static BoxDecoration get searchBar => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.lightBorder),
      );

  static BoxDecoration get inputField => BoxDecoration(
        color: AppColors.lightCard,
        borderRadius: BorderRadius.circular(AppRadius.small),
        border: Border.all(color: AppColors.lightBorder),
      );

  // ============ Circle Buttons ============

  static BoxDecoration circleButton({Color? color, Color? borderColor}) =>
      BoxDecoration(
        color: color ?? Colors.white,
        shape: BoxShape.circle,
        border: borderColor != null ? Border.all(color: borderColor) : null,
      );

  static BoxDecoration get notificationButton => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.lightBorder),
      );

  // ============ Team Logo Containers ============

  static BoxDecoration teamLogo({required Color backgroundColor}) =>
      BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      );

  // ============ Icon Containers ============

  static BoxDecoration iconContainer({Color? color}) => BoxDecoration(
        color: color ?? AppColors.lightSurface,
        borderRadius: BorderRadius.circular(10),
      );

  static BoxDecoration get iconContainerTransparent => BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 0.1),
        borderRadius: BorderRadius.circular(10),
      );
}

/// Common shadow patterns
class AppShadows {
  AppShadows._();

  static List<BoxShadow> get cardShadow => [
        const BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.04),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get cardShadowMedium => [
        const BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.08),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get cardShadowDark => [
        const BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          blurRadius: 16,
          offset: Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get buttonShadow => [
        BoxShadow(
          color: AppColors.primary.withValues(alpha: 0.3),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ];

  static const List<BoxShadow> none = [];
}
