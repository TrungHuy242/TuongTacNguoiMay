import 'package:flutter/material.dart';

class AppTextStyles {
  static TextTheme theme(TextTheme base) {
    return base;
  }

  static TextStyle text({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }
}
