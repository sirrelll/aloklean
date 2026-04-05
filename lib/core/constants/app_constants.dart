import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2EC4B6);
  static const Color primaryLight = Color(0x332EC4B6);
  static const Color accent = Color(0xFFFF9F1C);
  static const Color textDark = Color(0xFF191C1D);
  static const Color textGray = Color(0xFF6C7A77);
  static const Color textLight = Color(0xFF6B7280);
  static const Color border = Color(0xFFECEEEE);
  static const Color background = Color(0xFFF8FAFA);
  static const Color white = Colors.white;
}

class AppTextStyles {
  static const String fontFamily = 'Plus Jakarta Sans';

  static TextStyle heading({
    double fontSize = 18,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.textDark,
  }) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );

  static TextStyle body({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textGray,
  }) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );
}