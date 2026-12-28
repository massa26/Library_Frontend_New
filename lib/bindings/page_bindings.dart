import 'package:frontend/controllers/authors_controller.dart';
import 'package:frontend/controllers/book_search_controller.dart';
import 'package:frontend/controllers/categories_controller.dart';
import 'package:frontend/controllers/checkout_controller.dart';
import 'package:get/get.dart';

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

class AuthorsBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AuthorsController>()) {
      Get.lazyPut(() => AuthorsController(Get.find()));
    }
  }
}

class CheckoutBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CheckoutController>()) {
      Get.lazyPut(() => CheckoutController(Get.find(), Get.find()));
    }
  }
}
