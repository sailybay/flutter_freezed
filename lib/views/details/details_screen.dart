import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/intl_formatter.dart';
import '../../data/mock_item_repository.dart';
import '../../models/item_dto.dart';
import '../../viewmodels/details_view_model.dart';
import '../widgets/network_image_widget.dart';
import '../widgets/rating_row.dart';
import 'widgets/info_row.dart';

/// DetailsScreen — View в MVVM.
class DetailsScreen extends StatefulWidget {
  final String id;
  final String name;

  const DetailsScreen({super.key, required this.id, required this.name});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late final DetailsViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = DetailsViewModel(repository: MockItemRepository(), id: widget.id);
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
        title: Text(widget.name, style: AppTextStyles.appBarTitle),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_vm.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }
    if (_vm.item == null) {
      return _buildNotFound();
    }
    return _buildContent(_vm.item!);
  }

  Widget _buildNotFound() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 64, color: AppColors.textDisabled),
          const SizedBox(height: 16),
          Text('Товар не найден', style: AppTextStyles.bodyMedium),
          TextButton(
            onPressed: () => context.go('/'),
            child: const Text('Назад'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(ItemDto item) {
    const locale = 'ru_RU';

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkImageWidget(url: item.imageUrl, height: 280),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: AppTextStyles.headlineLarge),
                const SizedBox(height: 8),
                RatingRow(rating: item.rating, showLabel: true, starSize: 20),
                const SizedBox(height: 24),
                if (item.description != null) ...[
                  const Text('Описание', style: AppTextStyles.captionMuted),
                  const SizedBox(height: 4),
                  Text(item.description!, style: AppTextStyles.bodyLarge),
                  const SizedBox(height: 16),
                ],
                InfoRow(icon: Icons.tag, label: 'ID', value: item.id),
                InfoRow(
                  icon: Icons.attach_money,
                  label: 'Цена',
                  value: IntlFormatter.formatCurrency(
                    item.price,
                    locale: locale,
                    currencyCode: item.currency,
                  ),
                  valueColor: AppColors.primary,
                ),
                InfoRow(
                  icon: Icons.calendar_today,
                  label: 'Добавлен',
                  value: IntlFormatter.formatDateTime(
                    item.createdAt,
                    locale: locale,
                  ),
                ),
                const SizedBox(height: 40),
                _ProfileButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () =>
            context.push('/profile', extra: {'username': 'flutter_dev'}),
        icon: const Icon(Icons.person),
        label: const Text('Перейти в профиль', style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
