import 'package:flutter/material.dart';

/// App color constants - Minimalist Cyan-Teal Dark Theme
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF00BCD4);        // Electric Cyan
  static const Color primaryDark = Color(0xFF009688);    // Teal
  static const Color primaryLight = Color(0xFF4DD0E1);   // Light Cyan
  
  // Background Colors
  static const Color background = Color(0xFF121212);     // True Dark
  static const Color surface = Color(0xFF1E1E1E);        // Card Background
  static const Color surfaceLight = Color(0xFF2C2C2C);   // Elevated Surface
  
  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);    // White
  static const Color textSecondary = Color(0xFFB0B0B0);  // Gray
  static const Color textHint = Color(0xFF757575);       // Hint Gray
  
  // Accent Colors
  static const Color accent = Color(0xFF00BCD4);         // Cyan
  static const Color success = Color(0xFF4CAF50);        // Green
  static const Color error = Color(0xFFEF5350);          // Red
  static const Color warning = Color(0xFFFFB74D);        // Orange
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00BCD4), Color(0xFF009688)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Border Colors
  static const Color border = Color(0xFF3C3C3C);
  static const Color divider = Color(0xFF2C2C2C);
  
  // Icon Colors
  static const Color iconActive = Color(0xFF00BCD4);
  static const Color iconInactive = Color(0xFF757575);
}
