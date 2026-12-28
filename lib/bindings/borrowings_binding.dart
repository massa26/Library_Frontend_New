import 'package:frontend/controllers/borrowings_controller.dart';
import 'package:frontend/controllers/order_details_controller.dart';
import 'package:frontend/services/order_service.dart';
import 'package:get/get.dart';

class BorrowingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BorrowingsController>(
      () => BorrowingsController(Get.find<OrderService>()),
    );
  }
}

class OrderDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailsController>(
      () => OrderDetailsController(Get.find<OrderService>()),
    );
  }
}