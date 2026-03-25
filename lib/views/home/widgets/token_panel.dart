import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Панель управления токеном — вынесена из HomeScreen.
class TokenPanel extends StatelessWidget {
  final String tokenStatus;
  final String locale;
  final VoidCallback onSave;
  final VoidCallback onRead;

  const TokenPanel({
    super.key,
    required this.tokenStatus,
    required this.locale,
    required this.onSave,
    required this.onRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('🔐 Secure Storage', style: AppTextStyles.titleMedium),
          const SizedBox(height: 8),
          Text(tokenStatus, style: AppTextStyles.caption),
          const SizedBox(height: 8),
          _TokenActions(locale: locale, onSave: onSave, onRead: onRead),
        ],
      ),
    );
  }
}

class _TokenActions extends StatelessWidget {
  final String locale;
  final VoidCallback onSave;
  final VoidCallback onRead;

  const _TokenActions({
    required this.locale,
    required this.onSave,
    required this.onRead,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textPrimary,
            ),
            onPressed: onSave,
            icon: const Icon(Icons.save, size: 16),
            label: Text(locale == 'ru' ? 'Сохранить токен' : 'Save Token'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
              side: const BorderSide(color: AppColors.borderMuted),
            ),
            onPressed: onRead,
            icon: const Icon(Icons.key, size: 16),
            label: Text(locale == 'ru' ? 'Читать токен' : 'Read Token'),
          ),
        ),
      ],
    );
  }
}
