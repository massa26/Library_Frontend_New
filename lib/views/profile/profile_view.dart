// lib/views/profile/profile_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/profile_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/views/profile/widgets/profile_menu_tile.dart';
import 'package:frontend/widgets/bottom_nav_bar.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/loading_widget.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Profile', showBack: false),
      body: Obx(() {
        if (controller.isLoading.value && controller.user.value == null) {
          return const LoadingWidget();
        }

        final user = controller.user.value;
        final String? avatarUrl = user?.avatarUrl;
        final bool hasAvatar = avatarUrl != null && avatarUrl.isNotEmpty;

        return SingleChildScrollView(
          child: Column(
            children: [
              const Divider(height: 1, color: AppColors.grey200),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.primaryLight,
                      child: hasAvatar
                          ? ClipOval(
                              child: Image.network(
                                avatarUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => const Icon(
                                  Icons.person_rounded,
                                  size: 32,
                                  color: AppColors.primary,
                                ),
                              ),
                            )
                          : const Icon(
                              Icons.person_rounded,
                              size: 32,
                              color: AppColors.primary,
                            ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.name ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.grey900,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user?.phoneNumber ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.grey500),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: controller.showLogoutBottomSheet,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Logout',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.grey200),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    ProfileMenuTile(
                      icon: Icons.person_rounded,
                      title: 'My Account',
                      onTap: controller.goToMyAccount,
                    ),
                    const SizedBox(height: 8),
                    ProfileMenuTile(
                      icon: Icons.location_on_rounded,
                      title: 'Address',
                      onTap: controller.goToAddress,
                    ),
                    const SizedBox(height: 8),
                    ProfileMenuTile(
                      icon: Icons.favorite_rounded,
                      title: 'My Favorites',
                      onTap: controller.goToFavorites,
                    ),
                    const SizedBox(height: 8),
                    ProfileMenuTile(
                      icon: Icons.article_rounded,
                      title: 'My Borrowings',
                      onTap: controller.goToMyBorrowings,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
      bottomNavigationBar: const BottomNavBar(currentIndex: 4),
    );
  }
}
