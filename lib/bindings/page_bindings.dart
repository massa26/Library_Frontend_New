import 'package:get/get.dart';

import '../controllers/book_search_controller.dart';
import '../controllers/categories_controller.dart';
import '../controllers/checkout_controller.dart';

class CategoriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CategoriesController(Get.find()));
  }
}

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookSearchController(Get.find()));
  }
}

class CheckoutBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CheckoutController>()) {
      Get.lazyPut(() => CheckoutController(Get.find()));
    }
  }
}
