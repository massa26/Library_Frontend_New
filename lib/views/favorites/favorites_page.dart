import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/book_card.dart';
import '../../widgets/custom_search_bar.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _allBooks = [
    {
      'title': 'Atomic Habits',
      'author': 'James Clear',
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400',
    },
    {
      'title': 'The Psychology of Money',
      'author': 'Morgan Housel',
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=400',
    },
    {
      'title': 'The Alchemist',
      'author': 'Paulo Coelho',
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=400',
    },
    {
      'title': 'Rich Dad Poor Dad',
      'author': 'Robert Kiyosaki',
      'image':
          'https://images.unsplash.com/photo-1541963463532-d68292c34b19?w=400',
    },
  ];

  List<Map<String, String>> _filteredBooks = [];

  @override
  void initState() {
    super.initState();
    _filteredBooks = List.from(_allBooks);
  }

  void _filterBooks(String query) {
    setState(() {
      _filteredBooks = _allBooks.where((book) {
        final title = book['title']!.toLowerCase();
        final author = book['author']!.toLowerCase();
        final search = query.toLowerCase();

        return title.contains(search) || author.contains(search);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNavigationTap(int index) {
    switch (index) {
      case 0:
        Get.offNamed(AppRoutes.home);
        break;
      case 1:
        Get.offNamed(AppRoutes.categories);
        break;
      case 2:
        break;
      case 3:
        Get.offNamed(AppRoutes.cart);
        break;
      case 4:
        Get.offNamed(AppRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Favorites',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.grey900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your saved books in one place.',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.grey600),
                  ),
                  const SizedBox(height: 20),
                  CustomSearchBar(
                    controller: _searchController,
                    hint: 'Search your favorites...',
                    onChanged: _filterBooks,
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Saved Books',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.grey900,
                    ),
                  ),
                  Text(
                    '${_filteredBooks.length} Books',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.grey600),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: _filteredBooks.isEmpty
                  ? _buildEmptyState()
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: _filteredBooks.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 20,
                            childAspectRatio: 0.62,
                          ),
                      itemBuilder: (context, index) {
                        final book = _filteredBooks[index];

                        return BookCard(
                          title: book['title']!,
                          subtitle: book['author']!,
                          imageUrl: book['image']!,
                          onTap: () {
                            Get.toNamed(AppRoutes.bookDetails, arguments: book);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 2,
        onTap: _onNavigationTap,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 70,
              color: AppColors.grey300,
            ),
            const SizedBox(height: 16),
            Text(
              'No Favorites Found',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching for another book.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: AppColors.grey600),
            ),
          ],
        ),
      ),
    );
  }
}
