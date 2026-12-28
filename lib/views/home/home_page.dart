import 'package:flutter/material.dart';
import 'package:frontend/controllers/home_controller.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/views/home/widgets/book_rail.dart';
import 'package:frontend/views/home/widgets/category_chips.dart';
import 'package:frontend/views/home/widgets/featured_carousel.dart';
import 'package:frontend/widgets/async_content.dart';
import 'package:frontend/widgets/bottom_nav_bar.dart';
import 'package:frontend/widgets/custom_search_bar.dart';
import 'package:frontend/widgets/section_header.dart';
import 'package:get/get.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  void _openBookDetails(Book book) {
    Get.toNamed(AppRoutes.bookDetails, arguments: book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: AsyncContent(controller: controller, builder: _buildContent),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 20),
          _buildSearchBar(),
          const SizedBox(height: 24),
          FeaturedCarousel(
            books: controller.featuredBooks.toList(),
            onBorrow: _openBookDetails,
          ),
          const SizedBox(height: 28),
          BookRail(
            title: 'Recently Added',
            books: controller.recentlyAddedBooks.toList(),
            onBookTap: _openBookDetails,
          ),
          const SizedBox(height: 28),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SectionHeader(title: 'Book Categories'),
          ),
          const SizedBox(height: 16),
          CategoryChips(
            categories: controller.categories.toList(),
            onSelected: (category) =>
                Get.toNamed(AppRoutes.categories, arguments: category.name),
          ),
          const SizedBox(height: 28),
          BookRail(
            title: 'Popular Books',
            books: controller.popularBooks.toList(),
            onBookTap: _openBookDetails,
          ),
          const SizedBox(height: 28),
          _buildAuthorsSection(context),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildAuthorsSection(BuildContext context) {
    final authors = controller.authorNames;
    if (authors.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SectionHeader(
            title: 'Authors',
            onSeeAll: () => Get.toNamed(AppRoutes.authors),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 92,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: authors.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final name = authors[index];
              return GestureDetector(
                onTap: () =>
                    Get.toNamed(AppRoutes.authorDetails, arguments: name),
                child: SizedBox(
                  width: 72,
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(
                          Icons.person_outline,
                          color: AppColors.primary,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.grey900,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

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
            onPressed: () => Get.toNamed(AppRoutes.notifications),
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

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomSearchBar(
        hint: 'Search books, authors...',
        readOnly: true,
        onTap: () => Get.toNamed(AppRoutes.search),
      ),
    );
  }
}
