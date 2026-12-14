// lib/controllers/auth/congratulation_controller.dart
import 'package:get/get.dart';
import 'package:frontend/core/routes/app_routes.dart';

class CongratulationController extends GetxController {
  void getStarted() {
    Get.offAllNamed(AppRoutes.mainLayout);
  }
}