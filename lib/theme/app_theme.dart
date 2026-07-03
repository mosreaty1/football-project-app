import 'package:flutter/material.dart';

/// Central color palette & text styles for the STRIQ football app.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF0A0F1E);
  static const Color surface = Color(0xFF141B2E);
  static const Color surfaceLight = Color(0xFF1C2540);
  static const Color card = Color(0xFF17203A);

  static const Color primaryBlue = Color(0xFF3E6BFF);
  static const Color primaryPurple = Color(0xFF8A4FFF);
  static const Color accentCyan = Color(0xFF3FD8FF);

  static const Color textPrimary = Color(0xFFF5F6FA);
  static const Color textSecondary = Color(0xFFA0A8C0);
  static const Color textMuted = Color(0xFF6B7390);

  static const Color live = Color(0xFFFF4757);
  static const Color success = Color(0xFF3ED598);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1B2A6B), Color(0xFF5B3AA8), Color(0xFF8A3FA0)],
  );

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF16213F), Color(0xFF3B2E6E)],
  );

  static const LinearGradient fabGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4E6BFF), Color(0xFF9B4FFF)],
  );

  static const List<Color> teamPalette = [
    Color(0xFF3E6BFF),
    Color(0xFFDB3A34),
    Color(0xFF2FB8A6),
    Color(0xFFE0A93E),
    Color(0xFF8A4FFF),
    Color(0xFF3FA0D8),
  ];
}

class AppTextStyles {
  AppTextStyles._();

  static const String _fontFamily = 'sans-serif';

  static const TextStyle display = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 42,
    fontWeight: FontWeight.w900,
    height: 1.02,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
  );

  static const TextStyle subheading = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
  );

  static const TextStyle tabActive = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
    letterSpacing: 0.4,
  );

  static const TextStyle tabInactive = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textMuted,
    letterSpacing: 0.4,
  );
}

ThemeData buildAppTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: base.colorScheme.copyWith(
      primary: AppColors.primaryBlue,
      secondary: AppColors.primaryPurple,
      surface: AppColors.surface,
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),
  );
}
