import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/star_rating_bar.dart';
import '../../widgets/favorite_button.dart';

class BookDetailsPage extends StatefulWidget {
  const BookDetailsPage({super.key});

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  bool isFavorite = false;

  late final Map<String, dynamic> book;

  @override
  void initState() {
    super.initState();

    final arguments = Get.arguments;

    book = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : {
            'title': 'Atomic Habits',
            'author': 'James Clear',
            'image': 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600',
            'description': 'An easy and proven way to build good habits and break bad ones.',
            'rating': 4.8,
            'category': 'Self Development',
            'pages': '320',
            'language': 'English',
            'status': 'Available',
          };
  }

  @override
  Widget build(BuildContext context) {
    final title = book['title']?.toString() ?? 'Book Title';
    final author = book['author']?.toString() ?? 'Unknown Author';
    final image = (book['image'] ?? book['imageUrl'] ?? '').toString();
    final description =
        book['description']?.toString() ??
        'No description available for this book.';
    final rating = (book['rating'] as num?)?.toDouble() ?? 4.8;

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
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: image.isNotEmpty
                    ? Image.network(
                        image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.menu_book_rounded,
                          size: 70,
                          color: AppColors.grey500,
                        ),
                      )
                    : const Icon(
                        Icons.menu_book_rounded,
                        size: 70,
                        color: AppColors.grey500,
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
                        title,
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
                FavoriteButton(
                  isFavorite: isFavorite,
                  onTap: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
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

            Text(
              'Book Information',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.grey900,
              ),
            ),

            const SizedBox(height: 14),

            _infoRow('Category', book['category']?.toString() ?? 'General'),
            _infoRow('Pages', book['pages']?.toString() ?? '320'),
            _infoRow('Language', book['language']?.toString() ?? 'English'),
            _infoRow('Availability', book['status']?.toString() ?? 'Available'),

            const SizedBox(height: 28),

            CustomButton(
              text: 'Borrow Book',
              onPressed: () {
                Get.snackbar(
                  'Borrow Book',
                  'Borrowing functionality will be connected later.',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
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
