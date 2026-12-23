import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/categories_controller.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../models/book.dart';
import '../../widgets/async_content.dart';
import '../../widgets/book_image.dart';
import '../../widgets/bottom_nav_bar.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final CategoriesController _controller = Get.find();

  /// Category name passed by the home page, if any.
  String? _selectedName = Get.arguments is String
      ? Get.arguments as String
      : null;

  /// Falls back to the first entry ("All") for unknown names.
  int get _selectedCategoryIndex {
    final index = _controller.categories.indexWhere(
      (category) => category.name == _selectedName,
    );
    return index < 0 ? 0 : index;
  }

  List<Book> get _filteredBooks {
    final selected = _selectedCategoryIndex;
    if (selected == 0) return _controller.books;

    final name = _controller.categories[selected].name;
    return _controller.books.where((book) => book.category == name).toList();
  }

  void _selectCategory(int index) {
    setState(() => _selectedName = _controller.categories[index].name);
  }

  void _openBookDetails(Book book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose Category',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(_controller.categories.length, (index) {
                  final selected = _selectedCategoryIndex == index;

                  return ChoiceChip(
                    label: Text(_controller.categories[index].name),
                    selected: selected,
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.grey50,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.grey900,
                    ),
                    onSelected: (_) {
                      _selectCategory(index);
                      Navigator.pop(sheetContext);
                    },
                  );
                }),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: AsyncContent(controller: _controller, builder: _buildContent),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }

  Widget _buildContent(BuildContext context) {
    final books = _filteredBooks;

    // Slivers keep the grid lazy while the header scrolls with it.
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.search);
                      },
                      icon: const Icon(
                        Icons.search,
                        size: 23,
                        color: Colors.black87,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 35,
                        minHeight: 40,
                      ),
                    ),

                    const Expanded(
                      child: Center(
                        child: Text(
                          'Category',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: _openFilter,
                      icon: const Icon(
                        Icons.tune,
                        size: 22,
                        color: Colors.black87,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 35,
                        minHeight: 40,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Horizontal categories
              SizedBox(
                height: 34,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _controller.categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 17),
                  itemBuilder: (context, index) {
                    final isSelected = _selectedCategoryIndex == index;

                    return GestureDetector(
                      onTap: () => _selectCategory(index),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            _controller.categories[index].name,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.grey600,
                            ),
                          ),
                          const SizedBox(height: 5),
                          if (isSelected)
                            Container(
                              height: 2,
                              width: 18,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 18),
            ],
          ),
        ),
        if (books.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 80),
              child: Center(
                child: Text(
                  'No books found',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid.builder(
              itemCount: books.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 17,
                childAspectRatio: 0.83,
              ),
              itemBuilder: (context, index) => _buildBookTile(books[index]),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  Widget _buildBookTile(Book book) {
    return GestureDetector(
      onTap: () => _openBookDetails(book),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: AppColors.grey50,
              ),
              clipBehavior: Clip.antiAlias,
              child: BookImage(
                url: book.imageUrl,
                width: double.infinity,
                fallback: const Center(
                  child: Icon(Icons.menu_book, size: 40, color: Colors.grey),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),

          // Book title
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 3),

          // Book price
          Text(
            book.price == null ? '' : formatPrice(book.price!),
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
