import 'package:frontend/core/routes/app_routes.dart';
import 'package:get/get.dart';

class CongratulationController extends GetxController {
  void getStarted() {
    Get.offAllNamed(AppRoutes.home);
  }
}
