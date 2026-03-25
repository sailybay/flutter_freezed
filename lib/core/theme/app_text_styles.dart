import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Централизованные текстовые стили приложения.
abstract final class AppTextStyles {
  static const TextStyle headlineLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle headlineMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle titleMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle bodyLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle bodySmall = TextStyle(
    color: AppColors.textMuted,
    fontSize: 13,
  );

  static const TextStyle caption = TextStyle(
    color: AppColors.textDisabled,
    fontSize: 12,
  );

  static const TextStyle captionMuted = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
    letterSpacing: 1,
  );

  static const TextStyle mono = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 11,
    fontFamily: 'monospace',
    height: 1.6,
  );

  static const TextStyle appBarTitle = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.bold,
  );
}
