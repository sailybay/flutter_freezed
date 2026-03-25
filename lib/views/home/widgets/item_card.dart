import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/item_dto.dart';
import '../../widgets/network_image_widget.dart';
import '../../widgets/rating_row.dart';

/// Карточка товара в списке HomeScreen.
/// Принимает готовые строки [price] и [date] (уже отформатированные ViewModel).
class ItemCard extends StatelessWidget {
  final ItemDto item;
  final String formattedPrice;
  final String formattedDate;
  final VoidCallback onTap;

  const ItemCard({
    super.key,
    required this.item,
    required this.formattedPrice,
    required this.formattedDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: NetworkImageWidget(url: item.imageUrl),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: _ItemCardInfo(
                item: item,
                formattedPrice: formattedPrice,
                formattedDate: formattedDate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemCardInfo extends StatelessWidget {
  final ItemDto item;
  final String formattedPrice;
  final String formattedDate;

  const _ItemCardInfo({
    required this.item,
    required this.formattedPrice,
    required this.formattedDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(item.name, style: AppTextStyles.titleMedium)),
            RatingRow(rating: item.rating),
          ],
        ),
        if (item.description != null) ...[
          const SizedBox(height: 4),
          Text(item.description!, style: AppTextStyles.bodySmall),
        ],
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formattedPrice,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(formattedDate, style: AppTextStyles.caption),
          ],
        ),
      ],
    );
  }
}
