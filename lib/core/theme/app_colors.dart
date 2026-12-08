import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  /// Native Saras brand blue (android_native `colorPrimary`).
  static const Color primary = Color(0xFF0067BD);
  static const Color secondary = Color(0xFF00897B);
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF2E7D32);

  /// Native Saras brand palette (android_native `colors.xml`).
  static const Color brandBlue = primary;
  static const Color brandDarkBlue = Color(0xFF004279);
  static const Color brandRed = Color(0xFFC91E38);

  static const Color lightBackground = Color(0xFFF7F9FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF1A1C1E);

  static const Color darkBackground = Color(0xFF0F1419);
  static const Color darkSurface = Color(0xFF1A2332);
  static const Color darkOnSurface = Color(0xFFE3E8EF);
}
