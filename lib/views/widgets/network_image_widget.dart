import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Универсальный виджет для загрузки сетевого изображения.
class NetworkImageWidget extends StatelessWidget {
  final String url;
  final double height;
  final BoxFit fit;

  const NetworkImageWidget({
    super.key,
    required this.url,
    this.height = 180,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      height: height,
      width: double.infinity,
      fit: fit,
      placeholder: (context, url) => _Placeholder(height: height),
      errorWidget: (context, url, error) => _ErrorPlaceholder(height: height),
    );
  }
}

class _Placeholder extends StatelessWidget {
  final double height;
  const _Placeholder({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: AppColors.surfaceVariant,
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
          strokeWidth: 2,
        ),
      ),
    );
  }
}

class _ErrorPlaceholder extends StatelessWidget {
  final double height;
  const _ErrorPlaceholder({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: AppColors.surfaceVariant,
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.broken_image, color: AppColors.textDisabled, size: 40),
            SizedBox(height: 8),
            Text(
              'Image not available',
              style: TextStyle(color: AppColors.textDisabled, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
