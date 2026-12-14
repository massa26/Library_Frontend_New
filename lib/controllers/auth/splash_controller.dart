// lib/controllers/auth/splash_controller.dart
import 'package:get/get.dart';
import 'package:frontend/core/routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future.delayed(const Duration(seconds: 2));
    // TODO: Check stored auth token; if already logged in navigate to AppRoutes.mainLayout
    Get.offNamed(AppRoutes.signUp);
  }
}