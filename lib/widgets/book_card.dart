// lib/core/widgets/book_card.dart
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String? subtitle;
  final String? price;
  final Widget? statusBadge;
  final VoidCallback? onTap;
  final VoidCallback? onViewDetails;

  const BookCard({
    super.key,
    required this.title,
    required this.imageUrl,
    this.subtitle,
    this.price,
    this.statusBadge,
    this.onTap,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                color: AppColors.grey100,
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.menu_book_rounded,
                          size: 40,
                          color: AppColors.grey400,
                        ),
                      )
                    : const Icon(
                        Icons.menu_book_rounded,
                        size: 40,
                        color: AppColors.grey400,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(letterSpacing: 0),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (price != null) ...[
            const SizedBox(height: 2),
            Text(
              price!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          if (statusBadge != null) ...[const SizedBox(height: 4), statusBadge!],
          if (onViewDetails != null) ...[
            const SizedBox(height: 4),
            GestureDetector(
              onTap: onViewDetails,
              child: Text(
                'View Details',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
