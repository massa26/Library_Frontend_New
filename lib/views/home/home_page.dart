import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../widgets/custom_search_bar.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/book_card.dart';
import '../../widgets/section_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedNavIndex = 0;
  int _featuredIndex = 0;
  int _selectedCategoryIndex = 0;

  final List<String> _categories = [
    'All',
    'Fiction',
    'Science',
    'History',
    'Technology',
    'Romance',
  ];

  final List<Map<String, String>> _featuredBooks = [
    {
      'title': 'The Great Adventure',
      'author': 'John Smith',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600',
      'description': 'Discover amazing stories and new adventures.',
    },
    {
      'title': 'The Art of Reading',
      'author': 'Emily Rose',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=600',
      'description': 'Explore a world of knowledge and imagination.',
    },
    {
      'title': 'Beyond the Pages',
      'author': 'David Miller',
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=600',
      'description': 'Find your next favorite book today.',
    },
  ];

  final List<Map<String, String>> _recentBooks = [
    {
      'title': 'Atomic Habits',
      'author': 'James Clear',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'title': 'The Psychology',
      'author': 'Morgan Housel',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
    {
      'title': 'Deep Work',
      'author': 'Cal Newport',
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
    },
    {
      'title': 'The Alchemist',
      'author': 'Paulo Coelho',
      'image':
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
    },
  ];

  final List<Map<String, String>> _popularBooks = [
    {
      'title': 'The Silent Patient',
      'author': 'Alex Michaelides',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'title': 'Rich Dad Poor Dad',
      'author': 'Robert Kiyosaki',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
    {
      'title': 'Think Again',
      'author': 'Adam Grant',
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
    },
    {
      'title': 'The Power of Now',
      'author': 'Eckhart Tolle',
      'image':
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
    },
  ];

  // Navigate to a named route
  void _navigateTo(String route, {dynamic arguments}) {
    Get.toNamed(route, arguments: arguments);
  }

  // Open book details
  void _openBookDetails(Map<String, String> book) {
    _navigateTo(AppRoutes.bookDetails, arguments: book);
  }

  // Bottom navigation
  void _onNavTap(int index) {
    setState(() {
      _selectedNavIndex = index;
    });

    switch (index) {
      case 0:
        break;
      case 1:
        _navigateTo(AppRoutes.categories);
        break;
      case 2:
        _navigateTo(AppRoutes.favorites);
        break;
      case 3:
        _navigateTo(AppRoutes.cart);
        break;
      case 4:
        _navigateTo(AppRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 24),
              _buildFeaturedSection(context),
              const SizedBox(height: 28),
              _buildRecentlyAdded(context),
              const SizedBox(height: 28),
              _buildCategories(context),
              const SizedBox(height: 28),
              _buildPopularBooks(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedNavIndex,
        onTap: _onNavTap,
      ),
    );
  }

  // HEADER
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 12, top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Reader!',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'What would you like to read today?',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.grey600),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              _navigateTo(AppRoutes.notifications);
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              size: 27,
              color: AppColors.grey800,
            ),
          ),
        ],
      ),
    );
  }

  // SEARCH BAR
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomSearchBar(
        hint: 'Search books, authors...',
        readOnly: true,
        onTap: () {
          _navigateTo(AppRoutes.search);
        },
      ),
    );
  }

  // FEATURED BOOKS
  Widget _buildFeaturedSection(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 240,
          child: PageView.builder(
            itemCount: _featuredBooks.length,
            onPageChanged: (index) {
              setState(() {
                _featuredIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final book = _featuredBooks[index];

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
                              book['title']!,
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
                              book['author']!,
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
                              book['description']!,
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
                                  _openBookDetails(book);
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
                          child: Image.network(
                            book['image']!,
                            height: 165,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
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
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _featuredBooks.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _featuredIndex == index ? 20 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: _featuredIndex == index
                    ? AppColors.primary
                    : AppColors.grey300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // RECENTLY ADDED
  Widget _buildRecentlyAdded(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SectionHeader(title: 'Recently Added'),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 225,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: _recentBooks.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final book = _recentBooks[index];

              return SizedBox(
                width: 125,
                child: BookCard(
                  title: book['title']!,
                  subtitle: book['author']!,
                  imageUrl: book['image']!,
                  onTap: () => _openBookDetails(book),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // CATEGORIES
  Widget _buildCategories(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SectionHeader(title: 'Book Categories'),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 42,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final isSelected = _selectedCategoryIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategoryIndex = index;
                  });

                  _navigateTo(
                    AppRoutes.categories,
                    arguments: _categories[index],
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.primary50,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(
                    _categories[index],
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected ? AppColors.white : AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // POPULAR BOOKS
  Widget _buildPopularBooks(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SectionHeader(title: 'Popular Books'),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 225,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: _popularBooks.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final book = _popularBooks[index];

              return SizedBox(
                width: 125,
                child: BookCard(
                  title: book['title']!,
                  subtitle: book['author']!,
                  imageUrl: book['image']!,
                  onTap: () => _openBookDetails(book),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
