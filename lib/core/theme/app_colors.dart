import 'package:flutter/material.dart';

class AppColors {
  static const Color navy = Color(0xFF2D4552);
  static const Color teal = Color(0xFF81A9A9);
  static const Color slate = Color(0xFF426374);
  static const Color textDark = Color(0xFF2D3E50);
  static const Color textLight = Color(0xFF8E9BA6);
  static const Color bgLight = Color(0xFFF8F9FB);
  static const Color cardBg = Colors.white;
  static const Color inputBg = Colors.white;
  static const Color toggleBg = Color(0xFFEBEEF0);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [teal, slate],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
