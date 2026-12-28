import 'package:flutter/material.dart';
import 'package:frontend/controllers/categories_controller.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/widgets/async_content.dart';
import 'package:frontend/widgets/book_card.dart';
import 'package:frontend/widgets/bottom_nav_bar.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:frontend/widgets/horizontal_filter_tabs.dart';
import 'package:get/get.dart';

class CategoriesPage extends GetView<CategoriesController> {
  const CategoriesPage({super.key});

  void _openBookDetails(Book book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }

  void _openFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose Category',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(controller.categories.length, (
                    index,
                  ) {
                    final selected = controller.selectedCategoryIndex == index;
                    return ChoiceChip(
                      label: Text(controller.categories[index].name),
                      selected: selected,
                      selectedColor: AppColors.primary,
                      backgroundColor: AppColors.grey50,
                      labelStyle: TextStyle(
                        color: selected ? AppColors.white : AppColors.grey900,
                      ),
                      onSelected: (_) {
                        controller.selectCategory(index);
                        Navigator.pop(sheetContext);
                      },
                    );
                  }),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Category',
        showBack: false,
        leading: IconButton(
          onPressed: () => Get.toNamed(AppRoutes.search),
          icon: const Icon(Icons.search, size: 23, color: AppColors.grey900),
        ),
        actions: [
          IconButton(
            onPressed: () => _openFilter(context),
            icon: const Icon(Icons.tune, size: 22, color: AppColors.grey900),
          ),
        ],
      ),
      body: AsyncContent(controller: controller, builder: _buildContent),
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }

  Widget _buildContent(BuildContext context) {
    final books = controller.filteredBooks;
    final tabNames = controller.categories.map((c) => c.name).toList();

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 18),
            child: HorizontalFilterTabs(
              tabs: tabNames,
              selectedIndex: controller.selectedCategoryIndex,
              onTabSelected: controller.selectCategory,
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
        ),
        if (books.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyStateWidget(
              icon: Icons.menu_book_rounded,
              title: 'No books found',
              subtitle: 'No books are available in this category yet.',
              iconColor: AppColors.primary,
              showCircleBackground: true,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid.builder(
              itemCount: books.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 18,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final book = books[index];
                return BookCard(
                  title: book.title,
                  imageUrl: book.imageUrl,
                  price: book.price != null ? formatPrice(book.price!) : null,
                  onTap: () => _openBookDetails(book),
                );
              },
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }
}