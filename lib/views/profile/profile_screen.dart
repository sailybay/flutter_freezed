import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../viewmodels/profile_view_model.dart';

/// ProfileScreen — View в MVVM.
/// Управляется [ProfileViewModel].
class ProfileScreen extends StatefulWidget {
  final String username;

  const ProfileScreen({super.key, required this.username});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = ProfileViewModel();
    _vm.addListener(_onVmChanged);
  }

  @override
  void dispose() {
    _vm.removeListener(_onVmChanged);
    _vm.dispose();
    super.dispose();
  }

  void _onVmChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: const Text('Профиль', style: AppTextStyles.appBarTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const _UserAvatar(),
            const SizedBox(height: 16),
            Text('@${widget.username}', style: AppTextStyles.headlineLarge),
            const Text(
              'go_router extra — параметр username',
              style: AppTextStyles.caption,
            ),
            const SizedBox(height: 32),
            _TokenCard(token: _vm.tokenInfo, isLoading: _vm.isLoading),
            const SizedBox(height: 16),
            _TokenActions(onRefresh: _vm.readToken, onDelete: _vm.deleteToken),
            const Spacer(),
            TextButton.icon(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.home, color: AppColors.textMuted),
              label: const Text(
                'На главную',
                style: TextStyle(color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UserAvatar extends StatelessWidget {
  const _UserAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryVariant],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(80),
            blurRadius: 24,
            spreadRadius: 4,
          ),
        ],
      ),
      child: const Icon(Icons.person, size: 56, color: AppColors.textPrimary),
    );
  }
}

class _TokenCard extends StatelessWidget {
  final String token;
  final bool isLoading;

  const _TokenCard({required this.token, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.security, color: AppColors.primary, size: 20),
              SizedBox(width: 8),
              Text('Flutter Secure Storage', style: AppTextStyles.titleMedium),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Текущий токен:', style: AppTextStyles.bodySmall),
          const SizedBox(height: 4),
          isLoading
              ? const CircularProgressIndicator(
                  color: AppColors.primary,
                  strokeWidth: 2,
                )
              : Text(
                  token,
                  style: AppTextStyles.mono.copyWith(color: AppColors.success),
                ),
        ],
      ),
    );
  }
}

class _TokenActions extends StatelessWidget {
  final VoidCallback onRefresh;
  final VoidCallback onDelete;

  const _TokenActions({required this.onRefresh, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
              side: const BorderSide(color: AppColors.borderMuted),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Обновить'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error.withOpacity(0.8),
              foregroundColor: AppColors.textPrimary,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: onDelete,
            icon: const Icon(Icons.delete, size: 18),
            label: const Text('Удалить'),
          ),
        ),
      ],
    );
  }
}
