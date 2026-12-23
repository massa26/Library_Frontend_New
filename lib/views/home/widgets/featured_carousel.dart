import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../models/book.dart';
import '../../../widgets/book_image.dart';

/// Owns its page index so that swiping rebuilds only the carousel.
class FeaturedCarousel extends StatefulWidget {
  const FeaturedCarousel({
    super.key,
    required this.books,
    required this.onBorrow,
  });

  final List<Book> books;
  final ValueChanged<Book> onBorrow;

  @override
  State<FeaturedCarousel> createState() => _FeaturedCarouselState();
}

class _FeaturedCarouselState extends State<FeaturedCarousel> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 240,
          child: PageView.builder(
            itemCount: widget.books.length,
            onPageChanged: (index) => setState(() => _index = index),
            itemBuilder: (context, index) =>
                _buildSlide(context, widget.books[index]),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.books.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _index == index ? 20 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: _index == index ? AppColors.primary : AppColors.grey300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSlide(BuildContext context, Book book) {
    final onBorrow = widget.onBorrow;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'FEATURED BOOK',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(
                          color: AppColors.white.withValues(
                            alpha: 0.75,
                          ),
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(
                          color: AppColors.white,
                          fontSize: 20,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    book.author ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(
                          color: AppColors.white.withValues(
                            alpha: 0.8,
                          ),
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    book.description ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 36,
                    child: ElevatedButton(
                      onPressed: () {
                        onBorrow(book);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.primary,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Borrow Book',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: BookImage(
                  url: book.imageUrl,
                  height: 165,
                  fallback: const Icon(
                    Icons.menu_book_rounded,
                    color: AppColors.white,
                    size: 55,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
