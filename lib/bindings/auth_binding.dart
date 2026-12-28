import 'package:frontend/controllers/congratulation_controller.dart';
import 'package:frontend/controllers/sign_in_controller.dart';
import 'package:frontend/controllers/sign_up_controller.dart';
import 'package:frontend/controllers/splash_controller.dart';
import 'package:frontend/services/auth_service.dart';
import 'package:get/get.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController>(
      () => SignUpController(Get.find<AuthService>()),
    );
  }
}

class SignInBinding extends Bindings {
  @override
  void dependencies() {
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