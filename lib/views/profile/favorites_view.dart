// lib/views/profile/favorites_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/favorites_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/book_model.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:frontend/widgets/favorite_button.dart';
import 'package:frontend/widgets/loading_widget.dart';

class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Your Favorites'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        if (controller.favorites.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.favorite_border_rounded,
            title: 'No favorites yet',
            subtitle: 'Books you mark as favorite will appear here.',
            showCircleBackground: true,
            iconColor: AppColors.primary,
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: controller.favorites.length,
          separatorBuilder: (_, __) =>
              const Divider(height: 1, color: AppColors.grey200),
          itemBuilder: (context, index) {
            final BookModel book = controller.favorites[index];
            return InkWell(
              onTap: () => controller.openBookDetails(book),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 56,
                        height: 56,
                        color: AppColors.grey100,
                        child: book.coverUrl.isNotEmpty
                            ? Image.network(
                                book.coverUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.menu_book_rounded,
                                  color: AppColors.grey400,
                                ),
                              )
                            : const Icon(
                                Icons.menu_book_rounded,
                                color: AppColors.grey400,
                              ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.grey900,
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '\$${book.price.toStringAsFixed(2)}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    FavoriteButton(
                      isFavorite: true,
                      onTap: () => controller.toggleFavorite(book),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}