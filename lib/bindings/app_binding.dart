import 'package:frontend/controllers/cart_controller.dart';
import 'package:frontend/controllers/favorites_controller.dart';
import 'package:frontend/mock_data/auth_mock_data.dart';
import 'package:frontend/mock_data/library_mock_data.dart';
import 'package:frontend/mock_data/profile_mock_data.dart';
import 'package:frontend/services/auth_service.dart';
import 'package:frontend/services/library_service.dart';
import 'package:frontend/services/order_service.dart';
import 'package:frontend/services/profile_service.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthService>(MockAuthService(), permanent: true);

    final libraryService = Get.put<LibraryService>(
      MockLibraryService(),
      permanent: true,
    );
    Get.put(CartController(libraryService), permanent: true);

    final profileService = Get.put<ProfileService>(
      MockProfileService(),
      permanent: true,
    );
    Get.put(FavoritesController(profileService), permanent: true);

    Get.put<OrderService>(MockOrderService(), permanent: true);
  }
}