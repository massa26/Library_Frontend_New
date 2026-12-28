import 'package:flutter/material.dart';
import 'package:frontend/controllers/cart_controller.dart';
import 'package:frontend/controllers/favorites_controller.dart';
import 'package:frontend/core/routes/app_navigation.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/widgets/book_image.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:frontend/widgets/favorite_button.dart';
import 'package:frontend/widgets/star_rating_bar.dart';
import 'package:get/get.dart';

class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Book? book = Get.arguments is Book ? Get.arguments as Book : null;
    if (book == null) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'Book Details'),
        body: EmptyStateWidget(
          icon: Icons.menu_book_rounded,
          title: 'Book not found',
          iconColor: AppColors.primary,
          showCircleBackground: true,
        ),
      );
    }

    final CartController cart = Get.find();
    final FavoritesController favorites = Get.find();
    final hasAuthor = book.author != null && book.author!.trim().isNotEmpty;
    final author = hasAuthor ? book.author!.trim() : 'Unknown Author';
    final description =
        book.description ?? 'No description available for this book.';
    final rating = book.rating ?? 4.8;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Book Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 190,
                height: 260,
                decoration: BoxDecoration(
                  color: AppColors.grey100,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.grey900.withValues(alpha: 0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: BookImage(
                  url: book.imageUrl,
                  fallback: const Icon(
                    Icons.menu_book_rounded,
                    size: 70,
                    color: AppColors.grey500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.grey900,
                            ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: hasAuthor
                            ? () => Get.toNamed(
                                AppRoutes.authorDetails,
                                arguments: author,
                              )
                            : null,
                        child: Text(
                          'By $author',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: hasAuthor
                                    ? AppColors.primary
                                    : AppColors.grey600,
                                fontWeight: hasAuthor
                                    ? FontWeight.w500
                                    : FontWeight.w400,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Obx(
                  () => FavoriteButton(
                    isFavorite: favorites.isBookFavorite(book),
                    onTap: () =>
                        favorites.toggleFavorite(book, showFeedback: true),
                    size: 28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            StarRatingBar(rating: rating, starSize: 20),
            const SizedBox(height: 24),
            Text(
              'About this book',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(height: 1.7, color: AppColors.grey600),
            ),
            const SizedBox(height: 24),
            if (book.category != null && book.category!.trim().isNotEmpty)
              _infoRow('Category', book.category!),
            _infoRow('Rental Fee', formatPrice(book.price ?? 0)),
            const SizedBox(height: 18),
            Obx(() {
              final inCart = cart.containsBook(book.id);
              return CustomButton(
                text: inCart ? 'Go to Cart' : 'Borrow Book',
                onPressed: () {
                  if (inCart) {
                    AppNavigation.goToTab(3);
                  } else {
                    cart.addBook(book);
                    Get.snackbar(
                      'Added',
                      '${book.title} added to your borrowing cart',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
              );
            }),
            const SizedBox(height: 10),
            CustomButton(
              text: 'Borrowing List',
              isSecondary: true,
              onPressed: () => Get.toNamed(AppRoutes.myBorrowings),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.grey600, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.grey900,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}