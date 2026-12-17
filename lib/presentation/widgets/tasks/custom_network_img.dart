import 'package:app/core/colors/app_colors.dart';
import 'package:app/data/servers/cache/cached_network_image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomNetworkimg extends StatelessWidget {
  const CustomNetworkimg({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 72,
        height: 72,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          cacheManager: AppCacheManager.instance,
          fit: BoxFit.cover,
          memCacheWidth: 216,
          fadeInDuration: const Duration(milliseconds: 400),
          placeholder: (context, url) => Container(
            color: AppColors.border,
            child: const Center(
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: AppColors.border,
            child: const Icon(Icons.broken_image_outlined, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
