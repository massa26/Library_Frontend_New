import 'package:flutter/material.dart';
import 'package:frontend/controllers/cart_controller.dart';
import 'package:frontend/controllers/favorites_controller.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/validators.dart';
import 'package:frontend/services/auth_service.dart';
import 'package:get/get.dart';

class SignInController extends GetxController {
  final AuthService _authService;

  SignInController(this._authService);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isPasswordHidden = true.obs;
  final RxBool isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  String? validatePhone(String? value) => Validators.phone(value);

  String? validatePassword(String? value) => Validators.password(value);

  Future<void> login() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    try {
      isLoading.value = true;
      await _authService.login(
        phoneNumber: phoneController.text,
        password: passwordController.text,
      );
      if (Get.isRegistered<CartController>()) {
        Get.find<CartController>().load();
      }
      if (Get.isRegistered<FavoritesController>()) {
        Get.find<FavoritesController>().fetchFavorites();
      }
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Get.snackbar(
        'Login Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void goToSignUp() {
    if (Get.key.currentState?.canPop() ?? false) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.signUp);
    }
  }

  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) {
      Get.back();
    }
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}