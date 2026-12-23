import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../controllers/cart_controller.dart';
import '../../core/routes/app_routes.dart';
import '../../mock_data/library_mock_data.dart';
import '../../models/book.dart';
import '../../widgets/book_image.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_app_bar.dart';

class BookDetailsPage extends StatefulWidget {
  const BookDetailsPage({super.key});

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  final CartController _cart = Get.find();
  late final Book _book;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    _book = arguments is Book ? arguments : LibraryMockData.defaultBook;
  }

  @override
  Widget build(BuildContext context) {
    final author = _book.author ?? 'Unknown Author';
    final description =
        _book.description ?? 'No description available for this book.';
    final rating = _book.rating ?? 4.8;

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
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: BookImage(
                  url: _book.imageUrl,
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
                        _book.title,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.grey900,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'By $author',
                        style: Theme.of(context).textTheme.bodyLarge
                            ?.copyWith(color: AppColors.grey600),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  color: AppColors.yellow,
                  size: 22,
                ),
                const SizedBox(width: 5),
                Text(
                  rating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '(Book Rating)',
                  style: TextStyle(color: AppColors.grey600, fontSize: 13),
                ),
              ],
            ),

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

            _infoRow(
              'Rental Fee',
              '\$${(_book.price ?? 0).toStringAsFixed(2)}',
            ),
            const SizedBox(height: 18),
            CustomButton(
              text: _cart.containsBook(_book.id)
                  ? 'Added to Cart'
                  : 'Borrow Book',
              onPressed: () {
                _cart.addBook(_book);
                Get.snackbar(
                  'Added',
                  '${_book.title} added to your borrowing cart',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.toNamed(AppRoutes.myBorrowings),
                child: const Text('Borrowing List'),
              ),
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
          Text(label, style: TextStyle(color: AppColors.grey600, fontSize: 14)),
          Text(
            value,
            style: TextStyle(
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
