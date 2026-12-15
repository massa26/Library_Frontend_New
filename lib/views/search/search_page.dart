import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/custom_search_bar.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/book_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  final List<Map<String, String>> _books = [
    {
      'title': 'The Da Vinci Code',
      'author': 'Dan Brown',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'title': 'Carrie Fisher',
      'author': 'Carrie Fisher',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
    {
      'title': 'The Good Sister',
      'author': 'Drusilla Campbell',
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
    },
    {
      'title': 'The Waiting',
      'author': 'Michael Connelly',
      'image':
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
    },
    {
      'title': 'Atomic Habits',
      'author': 'James Clear',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'title': 'The Power of Now',
      'author': 'Eckhart Tolle',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
  ];

  List<Map<String, String>> get _filteredBooks {
    if (_searchQuery.trim().isEmpty) {
      return [];
    }

    return _books.where((book) {
      final title = book['title']!.toLowerCase();
      final author = book['author']!.toLowerCase();
      final query = _searchQuery.toLowerCase().trim();

      return title.contains(query) || author.contains(query);
    }).toList();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _searchQuery = '';
    });
  }

  void _openBookDetails(Map<String, String> book) {
    Get.toNamed('/book-details', arguments: book);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredBooks;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 22,
                      color: AppColors.grey900,
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        'Search',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.grey900,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 22),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Search Field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomSearchBar(
                controller: _searchController,
                hint: 'Search',
                onChanged: _onSearchChanged,
                onClear: _clearSearch,
                showClearButton: _searchQuery.isNotEmpty,
              ),
            ),

            const SizedBox(height: 20),

            // Search Results / Empty State
            Expanded(child: _buildSearchContent(results)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchContent(List<Map<String, String>> results) {
    // Initial state: no search entered
    if (_searchQuery.trim().isEmpty) {
      return const SizedBox.expand();
    }

    // No results state
    if (results.isEmpty) {
      return const Center(
        child: EmptyStateWidget(
          icon: Icons.search_off_rounded,
          title: 'No results found',
          subtitle: 'No matching books were found for your search.',
          iconColor: AppColors.primary,
          showCircleBackground: true,
        ),
      );
    }

    // Search results
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: results.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 18,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        final book = results[index];

        return BookCard(
          title: book['title']!,
          subtitle: book['author']!,
          imageUrl: book['image']!,
          onTap: () => _openBookDetails(book),
        );
      },
    );
  }
}
