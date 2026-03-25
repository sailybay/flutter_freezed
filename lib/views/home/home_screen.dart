import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/intl_formatter.dart';
import '../../data/mock_item_repository.dart';
import '../../viewmodels/home_view_model.dart';
import 'widgets/item_card.dart';
import 'widgets/token_panel.dart';

/// HomeScreen — View в MVVM.
/// Только отображает данные из [HomeViewModel], не содержит бизнес-логики.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = HomeViewModel(repository: MockItemRepository());
    _vm.addListener(_onVmChanged);
  }

  @override
  void dispose() {
    _vm.removeListener(_onVmChanged);
    _vm.dispose();
    super.dispose();
  }

  void _onVmChanged() => setState(() {});

  Future<void> _onSaveToken() async {
    await _vm.saveToken();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Token saved to secure storage!'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      title: Text(
        _vm.locale == 'ru' ? 'Товары' : 'Products',
        style: AppTextStyles.appBarTitle,
      ),
      actions: [
        TextButton.icon(
          onPressed: _vm.switchLocale,
          icon: const Icon(Icons.language, color: AppColors.textSecondary),
          label: Text(
            _vm.locale == 'en' ? 'RU' : 'EN',
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.person, color: AppColors.textSecondary),
          onPressed: () =>
              context.push('/profile', extra: {'username': 'flutter_dev'}),
        ),
      ],
    );
  }

  Widget _buildBody() {
    if (_vm.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }
    if (_vm.error != null) {
      return Center(child: Text(_vm.error!, style: AppTextStyles.bodyMedium));
    }
    return Column(
      children: [
        TokenPanel(
          tokenStatus: _vm.tokenStatus,
          locale: _vm.locale,
          onSave: _onSaveToken,
          onRead: _vm.readToken,
        ),
        Expanded(child: _buildList()),
      ],
    );
  }

  Widget _buildList() {
    final locale = IntlFormatter.toFullLocale(_vm.locale);
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _vm.items.length,
      itemBuilder: (_, index) {
        final item = _vm.items[index];
        return ItemCard(
          item: item,
          formattedPrice: IntlFormatter.formatCurrency(
            item.price,
            locale: locale,
            currencyCode: item.currency,
          ),
          formattedDate: IntlFormatter.formatDate(
            item.createdAt,
            locale: locale,
          ),
          onTap: () => context.push(
            '/details/${item.id}?name=${Uri.encodeComponent(item.name)}',
          ),
        );
      },
    );
  }
}
