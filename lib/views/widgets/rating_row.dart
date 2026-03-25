import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Строка рейтинга: звёздочки + текст "N/5".
class RatingRow extends StatelessWidget {
  final int rating;
  final int maxRating;
  final double starSize;
  final bool showLabel;

  const RatingRow({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.starSize = 16,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(maxRating, (i) {
          return Icon(
            i < rating ? Icons.star : Icons.star_border,
            color: AppColors.star,
            size: starSize,
          );
        }),
        if (showLabel) ...[
          const SizedBox(width: 8),
          Text(
            '$rating/$maxRating',
            style: const TextStyle(color: AppColors.textMuted),
          ),
        ],
      ],
    );
  }
}
