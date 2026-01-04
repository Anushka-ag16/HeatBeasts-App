import 'package:flutter/material.dart';

class AppColors {
  // Neutrals (light)
  static const Color lightBg = Color(0xFFF5F6FB);        // main background
  static const Color lightCard = Color(0xFFFFFFFF);      // cards
  static const Color lightSurface = Color(0xFFF0F2FA);   // sections
  static const Color lightTextPrimary = Color(0xFF101425);
  static const Color lightTextSecondary = Color(0xFF6F7485);
  static const Color lightBorder = Color(0xFFE1E4F0);

  // Neutrals (dark)
  static const Color darkBg = Color(0xFF050816);         // page background
  static const Color darkCard = Color(0xFF0C1024);       // cards
  static const Color darkSurface = Color(0xFF151932);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB2B8D6);
  static const Color darkBorder = Color(0xFF252B4A);

  // Brand / accent (shared)
  static const Color primary = Color(0xFFFFB22C);        // yellow CTA (light)
  static const Color primaryDark = Color(0xFF00E4FF);    // cyan CTA (dark)
  static const Color secondary = Color(0xFFFF7A4A);      // orange accent
  static const Color success = Color(0xFF2ECC71);
  static const Color danger = Color(0xFFFF4D67);
  static const Color info = Color(0xFF3B82F6);

  // Gradients (approx from shots)
  static const Gradient lightCtaGradient = LinearGradient(
    colors: [Color(0xFFFFC149), Color(0xFFFF9A1F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient darkCtaGradient = LinearGradient(
    colors: [Color(0xFF00E4FF), Color(0xFF8B5CFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient darkCardGradient = LinearGradient(
    colors: [Color(0xFF141A33), Color(0xFF050816)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppRadius {
  static const double small = 10;
  static const double medium = 18;
  static const double large = 24;
  static const double pill = 999;
}
