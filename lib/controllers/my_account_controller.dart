// lib/controllers/my_account_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/profile_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/user_model.dart';
import 'package:frontend/services/profile_service.dart';

class MyAccountController extends GetxController {
  final ProfileService _profileService;

  MyAccountController(this._profileService);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final RxnString avatarUrl = RxnString();
  final RxBool isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    final UserModel? initialUser = Get.arguments is UserModel
        ? Get.arguments as UserModel
        : (Get.isRegistered<ProfileController>()
            ? Get.find<ProfileController>().user.value
            : null);

    if (initialUser != null) {
      nameController.text = initialUser.name;
      phoneController.text = initialUser.phoneNumber;
      avatarUrl.value = initialUser.avatarUrl;
    }
  }

  void selectAvatarUrl(String? url) {
    avatarUrl.value = url;
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }
    return null;
  }

  Future<void> saveChanges() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    try {
      isSaving.value = true;
      final UserModel updated = await _profileService.updateProfile(
        name: nameController.text,
        phoneNumber: phoneController.text,
        avatarUrl: avatarUrl.value,
      );

      if (Get.isRegistered<ProfileController>()) {
        Get.find<ProfileController>().updateLocalUser(updated);
      }

      Get.back();
      Get.snackbar(
        'Saved',
        'Account details updated successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}