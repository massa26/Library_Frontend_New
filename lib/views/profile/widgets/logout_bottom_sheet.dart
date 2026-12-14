// lib/views/profile/widgets/logout_bottom_sheet.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/profile_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/widgets/custom_button.dart';

class LogoutBottomSheet extends GetView<ProfileController> {
  const LogoutBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 56,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.grey200,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Logout',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.grey900,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'Are you sure you want to log out',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.grey800,
                  ),
            ),
            const SizedBox(height: 28),
            Obx(
              () => CustomButton(
                text: 'Logout',
                isLoading: controller.isLoggingOut.value,
                onPressed: controller.confirmLogout,
              ),
            ),
            const SizedBox(height: 14),
            CustomButton(
              text: 'Cancel',
              isSecondary: true,
              onPressed: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }
}