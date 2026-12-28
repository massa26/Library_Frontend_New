import 'package:flutter/material.dart';
import 'package:frontend/controllers/authors_controller.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/author.dart';
import 'package:frontend/widgets/async_content.dart';
import 'package:frontend/widgets/book_card.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/custom_search_bar.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:frontend/widgets/horizontal_filter_tabs.dart';
import 'package:frontend/widgets/loading_widget.dart';
import 'package:frontend/widgets/star_rating_bar.dart';
import 'package:get/get.dart';

class AuthorsPage extends GetView<AuthorsController> {
  const AuthorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Authors'),
      body: AsyncContent(controller: controller, builder: _buildContent),
    );
  }

  Widget _buildContent(BuildContext context) {
    final filtered = controller.filteredAuthors;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
      children: [
        CustomSearchBar(
          controller: controller.searchController,
          hint: 'Search authors',
          onChanged: controller.onSearchChanged,
          onClear: controller.clearSearch,
          showClearButton: controller.searchQuery.value.isNotEmpty,
        ),
        const SizedBox(height: 16),
        HorizontalFilterTabs(
          tabs: controller.tabs,
          selectedIndex: controller.selectedTabIndex.value,
          onTabSelected: controller.selectTab,
        ),
        const SizedBox(height: 16),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 48),
            child: EmptyStateWidget(
              icon: Icons.person_search_rounded,
              title: 'No authors found',
              subtitle: 'Try a different name or category.',
              iconColor: AppColors.primary,
              showCircleBackground: true,
            ),
          )
        else
          ...filtered.map(
            (author) => ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 6),
              leading: const CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.primaryLight,
                child: Icon(
                  Icons.person_outline,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
              title: Text(
                author.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.grey900,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  author.bio,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: AppColors.grey500,
              ),
              onTap: () =>
                  Get.toNamed(AppRoutes.authorDetails, arguments: author),
            ),
          ),
      ],
    );
  }
}

class AuthorDetailsPage extends GetView<AuthorsController> {
  const AuthorDetailsPage({super.key});

  Author _resolveAuthor() {
    final args = Get.arguments;
    if (args is Author) return args;
    if (args is String && args.trim().isNotEmpty) {
      return controller.findAuthorByName(args);
    }
    if (controller.authors.isNotEmpty) return controller.authors.first;
    return const Author(
      id: 'unknown',
      name: 'Author',
      category: 'Author',
      bio: 'Author details are currently unavailable.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Author Details'),
      body: AsyncContent(controller: controller, builder: _buildContent),
    );
  }

  Widget _buildContent(BuildContext context) {
    final author = _resolveAuthor();

    if (controller.loadedAuthorName.value != author.name) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.loadAuthorBooks(author.name);
      });
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 52,
                backgroundColor: AppColors.primaryLight,
                child: Icon(
                  Icons.person_outline,
                  size: 56,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(author.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 5),
              Text(
                author.category,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.grey500),
              ),
              const SizedBox(height: 10),
              StarRatingBar(rating: author.rating, starSize: 18),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('About', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          author.bio,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.grey600, height: 1.6),
        ),
        const SizedBox(height: 24),
        Text('Books', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Obx(() {
          if (controller.isLoadingBooks.value ||
              controller.loadedAuthorName.value != author.name) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: LoadingWidget(),
            );
          }

          final books = controller.authorBooks;
          if (books.isEmpty) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'No books available for this author yet.',
                style: TextStyle(color: AppColors.grey500),
              ),
            );
          }

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: books.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              final book = books[index];
              return BookCard(
                title: book.title,
                subtitle: book.author,
                imageUrl: book.imageUrl,
                onTap: () =>
                    Get.toNamed(AppRoutes.bookDetails, arguments: book),
              );
            },
          );
        }),
      ],
    );
  }
}
