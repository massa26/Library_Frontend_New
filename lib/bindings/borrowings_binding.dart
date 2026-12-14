// lib/bindings/borrowings_binding.dart
import 'package:frontend/mock_data/profile_mock_data.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/borrowings_controller.dart';
import 'package:frontend/controllers/order_details_controller.dart';
import 'package:frontend/services/order_service.dart';

class BorrowingsBinding extends Bindings {
  @override
  void dependencies() {
    // وقت الربط مع Laravel: استبدلي MockOrderService() بـ OrderService()
    Get.lazyPut<OrderService>(() => MockOrderService(), fenix: true);
    Get.lazyPut<BorrowingsController>(
      () => BorrowingsController(Get.find<OrderService>()),
    );
  }
}

class OrderDetailsBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<OrderService>()) {
      Get.lazyPut<OrderService>(() => MockOrderService(), fenix: true);
    }
    Get.lazyPut<OrderDetailsController>(
      () => OrderDetailsController(Get.find<OrderService>()),
    );
  }
}