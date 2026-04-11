import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFFFFBF7);
  static const white = Colors.white;
  static const dark = Color(0xFF191825);
  static const darkSoft = Color(0xFF222831);
  static const gray = Color(0xFF5B5B73);
  static const muted = Color(0x99191825);
  static const faint = Color(0x14191825);
  static const pink = Color(0xFFF85E9F);
  static const purple = Color(0xFF5D50C6);
  static const orange = Color(0xFFFF6B3D);
  static const yellow = Color(0xFFFACD49);
  static const roseSoft = Color(0xFFFFF0F6);
  static const yellowSoft = Color(0xFFFFF6DA);
  static const lavenderSoft = Color(0xFFF2EEFF);
}

class AppTheme {
  static ThemeData get theme {
    const colorScheme = ColorScheme.light(
      primary: AppColors.purple,
      secondary: AppColors.pink,
      surface: AppColors.white,
      onSurface: AppColors.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      splashFactory: InkRipple.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.dark,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.purple,
        selectionColor: Color(0x335D50C6),
        selectionHandleColor: AppColors.purple,
      ),
    );
  }
}
