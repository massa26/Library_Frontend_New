// lib/controllers/auth/auth_binding.dart
import 'package:get/get.dart';
import 'package:frontend/controllers/auth/congratulation_controller.dart';
import 'package:frontend/controllers/auth/sign_in_controller.dart';
import 'package:frontend/controllers/auth/sign_up_controller.dart';
import 'package:frontend/controllers/auth/splash_controller.dart';
import 'package:frontend/services/auth_service.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AuthService>()) {
      Get.lazyPut<AuthService>(() => AuthService(), fenix: true);
    }
    Get.lazyPut<SignUpController>(
      () => SignUpController(Get.find<AuthService>()),
    );
  }
}

class SignInBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AuthService>()) {
      Get.lazyPut<AuthService>(() => AuthService(), fenix: true);
    }
    Get.lazyPut<SignInController>(
      () => SignInController(Get.find<AuthService>()),
    );
  }
}

class CongratulationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CongratulationController>(() => CongratulationController());
  }
}