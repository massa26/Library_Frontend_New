import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/bottom_nav_bar.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  int _selectedCategoryIndex = 0;

  final List<String> _categories = [
    'All',
    'Novels',
    'Self Love',
    'Science',
    'Romance',
    'History',
    'Technology',
    'Business',
  ];

  final List<Map<String, dynamic>> _books = [
    {
      'title': 'The Da Vinci Code',
      'price': '\$19.99',
      'category': 'Novels',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'title': 'Carrie Fisher',
      'price': '\$27.12',
      'category': 'Novels',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
    {
      'title': 'The Good Sister',
      'price': '\$22.50',
      'category': 'Romance',
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
    },
    {
      'title': 'The Waiting',
      'price': '\$27.12',
      'category': 'Novels',
      'image':
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
    },
    {
      'title': 'Where Are You',
      'price': '\$18.99',
      'category': 'Self Love',
      'image':
          'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=500',
    },
    {
      'title': 'The Power of Now',
      'price': '\$21.50',
      'category': 'Self Love',
      'image':
          'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=500',
    },
    {
      'title': 'A Brief History',
      'price': '\$25.00',
      'category': 'Science',
      'image':
          'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=500',
    },
    {
      'title': 'The Art of Reading',
      'price': '\$16.99',
      'category': 'History',
      'image':
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
    },
    {
      'title': 'Think Again',
      'price': '\$20.00',
      'category': 'Business',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'title': 'New Technology',
      'price': '\$29.99',
      'category': 'Technology',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
  ];

  List<Map<String, dynamic>> get _filteredBooks {
    if (_selectedCategoryIndex == 0) {
      return _books;
    }

    final selectedCategory = _categories[_selectedCategoryIndex];

    return _books
        .where((book) => book['category'] == selectedCategory)
        .toList();
  }

  void _openBookDetails(Map<String, dynamic> book) {
    Get.toNamed('/book-details', arguments: book);
  }

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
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
                children: List.generate(_categories.length, (index) {
                  final selected = _selectedCategoryIndex == index;

                  return ChoiceChip(
                    label: Text(_categories[index]),
                    selected: selected,
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.grey50,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.grey900,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedCategoryIndex = index;
                      });
                      Navigator.pop(context);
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
    final books = _filteredBooks;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Main content - scrollable
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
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
                              Get.toNamed('/search');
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
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 17),
                        itemBuilder: (context, index) {
                          final isSelected = _selectedCategoryIndex == index;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedCategoryIndex = index;
                              });
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  _categories[index],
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

                    // Books grid
                    if (books.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 80),
                        child: Center(
                          child: Text(
                            'No books found',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: books.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 17,
                                childAspectRatio: 0.83,
                              ),
                          itemBuilder: (context, index) {
                            final book = books[index];

                            return GestureDetector(
                              onTap: () => _openBookDetails(book),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Book cover
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: AppColors.grey50,
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: Image.network(
                                        book['image'],
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return const Center(
                                                child: Icon(
                                                  Icons.menu_book,
                                                  size: 40,
                                                  color: Colors.grey,
                                                ),
                                              );
                                            },
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  // Book title
                                  Text(
                                    book['title'],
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
                                    book['price'],
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Fixed bottom navigation
            BottomNavBar(
              currentIndex: 1,
              onTap: (index) {
                switch (index) {
                  case 0:
                    Get.offNamed('/home');
                    break;
                  case 1:
                    break;
                  case 2:
                    Get.offNamed('/favorites');
                    break;
                  case 3:
                    Get.offNamed('/cart');
                    break;
                  case 4:
                    Get.offNamed('/profile');
                    break;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
