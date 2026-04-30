import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // Private constructor

  /// 🌟 Primary Colors
  static const Color primary = Color(0xFFFF6A00);
  static const Color primaryDark = Color(0xFFE65C00);
  static const Color primaryLight = Color(0xFFFFE8D9);

  /// 🎨 Accent
  static const Color accent = Color(0xFFFF7A1A);

  /// ⚪ Backgrounds
  static const Color background = Color(0xFFFFFFFF);
  static const Color scaffoldBg = Color(0xFFF7F7F7);
  static const Color card = Color(0xFFF1F1F1);

  /// 🧱 Borders & Dividers
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFD6D6D6);

  /// 🔤 Text Colors
  static const Color
  textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF7A7A7A);
  static const Color textHint = Color(0xFFB0B0B0);
  static const Color textWhite = Color(0xFFFFFFFF);

  /// 🔘 Inputs
  static const Color inputFill = Color(0xFFF3F3F3);
  static const Color inputBorderFocus = primary;

  /// 🚦 Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFA000);

  /// 🌈 Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF7A1A), Color(0xFFFF6A00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
