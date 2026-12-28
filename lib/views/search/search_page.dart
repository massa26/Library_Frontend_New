import 'package:flutter/material.dart';
import 'package:frontend/controllers/book_search_controller.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/widgets/async_content.dart';
import 'package:frontend/widgets/book_card.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/custom_search_bar.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:get/get.dart';

class SearchPage extends GetView<BookSearchController> {
  const SearchPage({super.key});

  void _openBookDetails(Book book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Search'),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Obx(
                () => CustomSearchBar(
                  controller: controller.searchController,
                  hint: 'Search books, authors, categories...',
                  onChanged: controller.onSearchChanged,
                  onClear: controller.clearSearch,
                  showClearButton: controller.searchQuery.value.isNotEmpty,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: AsyncContent(
                controller: controller,
                builder: (_) => _buildSearchContent(controller.filteredBooks),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchContent(List<Book> results) {
    if (controller.searchQuery.value.trim().isEmpty) {
      return const SizedBox.expand();
    }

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
