import 'package:flutter/material.dart';

/// Color palette extracted from the design board image.
class AppColors {
  static const blue = Color(0xFF1565C0);
  static const green = Color(0xFF4CAF17);
  static const brown = Color(0xFF6D3A0F);
  static const gray = Color(0xFFEEEEEE);
  static const yellow = Color(0xFFFFC107);

  static const blueSoft = Color(0xFFE3EDF9);
  static const greenSoft = Color(0xFFE8F5E1);
  static const brownSoft = Color(0xFFF3E8DE);
  static const yellowSoft = Color(0xFFFFF8E1);

  static const dark = Color(0xFF1A1A1A);
  static const textMuted = Color(0xFF888888);
  static const white = Colors.white;
  static const scaffold = Color(0xFFF9F9F9);

  static const skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF90CAF9), Color(0xFFE3F2FD)],
  );
}

extension AppColorOpacity on Color {
  Color withAlphaValue(double opacity) {
    final alpha = (opacity * 255).round().clamp(0, 255).toInt();
    return withAlpha(alpha);
  }
}

class AppTextStyles {
  static TextStyle heading({double size = 32, Color? color}) =>
      TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        color: color ?? AppColors.green,
        height: 1.2,
      );

  static TextStyle subHeading({double size = 16, Color? color}) =>
      TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.dark,
        height: 1.4,
      );

  static TextStyle body({double size = 14, Color? color}) =>
      TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textMuted,
        height: 1.6,
      );

  static TextStyle label({double size = 12, Color? color}) =>
      TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
        color: color ?? AppColors.textMuted,
      );
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.scaffold,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.green,
          primary: AppColors.green,
          secondary: AppColors.blue,
          tertiary: AppColors.yellow,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 1,
          surfaceTintColor: Colors.transparent,
          iconTheme: IconThemeData(color: AppColors.dark),
        ),
      );
}
