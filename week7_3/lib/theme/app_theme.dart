import 'package:flutter/material.dart';

class AppColors {
  static const frameBackground = Color(0xFF181818);
  static const surface = Color(0xFFE7EBC7);
  static const primary = Color(0xFF3FC979);
  static const primarySoft = Color(0xCCFDFDFD);
  static const textPrimary = Color(0xFF4A4944);
  static const textMuted = Color(0x8C000000);
  static const textSubtle = Color(0xA6000000);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF101010);
  static const border = Color(0xFFC5C5C5);
  static const favoriteGrey = Color(0xFFD6D1DA);
  static const quantityFill = Color(0xFFD9D8C6);
  static const iconMuted = Color(0xFFBEB8C6);
  static const discount = Color(0xCCFF0000);
  static const shadow = Color(0x3F000000);
}

class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: false);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.frameBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
        fontFamily: 'Poppins',
      ),
    );
  }
}

class AppTextStyles {
  static TextStyle poppins({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: 'Poppins',
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle inter({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: 'Poppins',
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle workSans({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: 'Poppins',
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
