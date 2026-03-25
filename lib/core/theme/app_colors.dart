import 'package:flutter/material.dart';

/// Централизованная палитра цветов приложения.
/// Используется во всех виджетах вместо хардкода hex-значений.
abstract final class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceVariant = Color(0xFF334155);

  // Brand
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryVariant = Color(0xFF8B5CF6);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color textMuted = Colors.white54;
  static const Color textDisabled = Colors.white38;

  // Borders
  static const Color border = Colors.white12;
  static const Color borderLight = Colors.white10;
  static const Color borderMuted = Colors.white24;

  // Semantic
  static const Color success = Color(0xFF6EE7B7);
  static const Color error = Colors.red;
  static const Color star = Colors.amber;
}
