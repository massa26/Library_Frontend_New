import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/checkout_controller.dart';
import '../services/library_service.dart';

/// Services and state that live as long as the app.
class AppBinding extends Bindings {
  @override
  void dependencies() {
    final service = Get.put<LibraryService>(
      MockLibraryService(),
      permanent: true,
    );
    Get.put(CartController(service), permanent: true);
    Get.put(CheckoutController(service), permanent: true);
  }
}
