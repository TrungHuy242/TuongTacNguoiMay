import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFF4C4DDC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF101010);
  static const Color grey = Color(0xFF939393);
  static const Color lightBlue = Color(0xFFEDEDFC);
  static const Color neutralLight = Color(0xFFE0E0E3);
  static const Color destructive = Color(0xFFFF0000);
  static const Color darkOverlay = Color(0x590F0F0F);
}

class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: false);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.white,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      textTheme: GoogleFonts.interTextTheme(
        base.textTheme,
      ).apply(bodyColor: AppColors.black, displayColor: AppColors.black),
    );
  }
}

class AppTextStyles {
  static TextStyle inter({
    required double size,
    required FontWeight weight,
    required double height,
    required Color color,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
    );
  }
}
