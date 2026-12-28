// lib/controllers/address_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/address_model.dart';
import 'package:frontend/services/profile_service.dart';

class AddressController extends GetxController {
  final ProfileService _profileService;

  AddressController(this._profileService);

  final List<String> addressLabels = ['Home', 'Offices', 'Other'];

  final RxString streetTitle = ''.obs;
  final RxString fullAddress = ''.obs;
  final RxString selectedLabel = 'Home'.obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;

  final TextEditingController streetInputController = TextEditingController();
  final TextEditingController fullAddressInputController =
      TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchAddress();
  }

  Future<void> fetchAddress() async {
    try {
      isLoading.value = true;
      final AddressModel address = await _profileService.getAddress();
      streetTitle.value = address.streetTitle;
      fullAddress.value = address.fullAddress;
      selectedLabel.value = address.label;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load address',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void selectLabel(String label) {
    selectedLabel.value = label;
  }

  void prepareEditFields() {
    streetInputController.text = streetTitle.value;
    fullAddressInputController.text = fullAddress.value;
  }

  void applyEditedAddress() {
    if (streetInputController.text.trim().isNotEmpty) {
      streetTitle.value = streetInputController.text.trim();
    }
    if (fullAddressInputController.text.trim().isNotEmpty) {
      fullAddress.value = fullAddressInputController.text.trim();
    }
    Get.back();
  }

  Future<void> saveAddress() async {
    try {
      isSaving.value = true;
      await _profileService.saveAddress(
        streetTitle: streetTitle.value,
        fullAddress: fullAddress.value,
        label: selectedLabel.value,
      );
      Get.back();
      Get.snackbar(
        'Address Saved',
        'Your delivery location has been updated',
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
      );
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    streetInputController.dispose();
    fullAddressInputController.dispose();
    super.onClose();
  }
}
