// lib/controllers/profile_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/user_model.dart';
import 'package:frontend/services/profile_service.dart';
import 'package:frontend/views/profile/widgets/logout_bottom_sheet.dart';

class ProfileController extends GetxController {
  final ProfileService _profileService;

  ProfileController(this._profileService);

  final Rxn<UserModel> user = Rxn<UserModel>();
  final RxBool isLoading = false.obs;
  final RxBool isLoggingOut = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      user.value = await _profileService.getProfile();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load profile',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void updateLocalUser(UserModel updatedUser) {
    user.value = updatedUser;
  }

  void goToMyAccount() {
    Get.toNamed(AppRoutes.myAccount, arguments: user.value);
  }

  void goToAddress() {
    Get.toNamed(AppRoutes.address);
  }

  void goToFavorites() {
    Get.toNamed(AppRoutes.favorites);
  }

  void goToMyBorrowings() {
    Get.toNamed(AppRoutes.myBorrowings);
  }

  void showLogoutBottomSheet() {
    Get.bottomSheet(
      const LogoutBottomSheet(),
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    );
  }

  Future<void> confirmLogout() async {
    try {
      isLoggingOut.value = true;
      await _profileService.logout();
      if (Get.isBottomSheetOpen ?? false) {
        Get.back();
      }
      Get.offAllNamed(AppRoutes.signIn);
    } catch (e) {
      Get.snackbar(
        'Logout Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isLoggingOut.value = false;
    }
  }
}