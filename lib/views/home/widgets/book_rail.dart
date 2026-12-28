import 'package:flutter/material.dart';

import '../../../models/book.dart';
import '../../../widgets/book_card.dart';
import '../../../widgets/section_header.dart';

/// A titled, horizontally scrolling row of books.
class BookRail extends StatelessWidget {
  const BookRail({
    super.key,
    required this.title,
    required this.books,
    required this.onBookTap,
  });

  final String title;
  final List<Book> books;
  final ValueChanged<Book> onBookTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SectionHeader(title: title),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 225,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final book = books[index];

              return SizedBox(
                width: 125,
                child: BookCard(
                  title: book.title,
                  subtitle: book.author,
                  imageUrl: book.imageUrl,
                  onTap: () => onBookTap(book),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
