import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/book_search_controller.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../models/book.dart';
import '../../widgets/async_content.dart';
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

  final BookSearchController _catalog = Get.find();

  List<Book> get _filteredBooks {
    final query = _searchQuery.toLowerCase().trim();
    if (query.isEmpty) return const [];

    return _catalog.books.where((book) => book.matches(query)).toList();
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

  void _openBookDetails(Book book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            Expanded(
              child: AsyncContent(
                controller: _catalog,
                builder: (_) => _buildSearchContent(_filteredBooks),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchContent(List<Book> results) {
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
          title: book.title,
          subtitle: book.author,
          imageUrl: book.imageUrl,
          onTap: () => _openBookDetails(book),
        );
      },
    );
  }
}
