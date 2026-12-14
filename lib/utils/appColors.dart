import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFEADDFD);
  static const Color background = Color(0xFFEDE2FF);
  static const Color cardColor = Color(0xFFF7F2FD);
  static const Color backgroundButton = Color(0xFF6A3FA6);
  static const Color backgroundBox = Color(0xFFCCC1DC);
  static const Color textPrimary = Color(0xFF310764);
  static const Color gradient1 = Color(0xFF2E1371);
  static const Color gradient2 = Color(0xFF21232F);
  static const LinearGradient gradientButton = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      gradient1,
      gradient2,
    ],
  );
}
