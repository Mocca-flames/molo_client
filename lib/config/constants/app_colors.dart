import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF0066FF);
  static const secondary = Color(0xFF00C853);

  static const backgroundLight = Color(0xFFF5F5F5);
  static const backgroundDark = Color(0xFF121212);

  static const textLight = Colors.black;
  static const textDark = Colors.white;
  static const background = Color(0xFFF5F5F6);
  static const card = Colors.white;

  static const danger = Color(0xFFE53935);

  // Service accents
  static const healthBlue = Color(0xFF2D9CDB);
  static const rideOrange = Color(0xFFFF6A3D);
  static const parcelYellow = Color(0xFFF2C94C);
  static const workTeal = Color(0xFF2ABFBF);

  // Border colors
  static const Color borderLight = Color(0xFFE5E5EA);
  static const Color borderDark = Color(0xFF38383A);
  
  // Method to get dynamic border color
  static Color getBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? borderDark
        : borderLight;
  }

  // Method to get card color from theme
  static Color getCardColor(BuildContext context) {
    return Theme.of(context).scaffoldBackgroundColor;
  }
}
