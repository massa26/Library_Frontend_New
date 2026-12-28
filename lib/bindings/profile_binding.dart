import 'package:frontend/controllers/address_controller.dart';
import 'package:frontend/controllers/favorites_controller.dart';
import 'package:frontend/controllers/my_account_controller.dart';
import 'package:frontend/controllers/profile_controller.dart';
import 'package:frontend/services/profile_service.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(
      () => ProfileController(Get.find<ProfileService>()),
    );
  }
}

class MyAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyAccountController>(
      () => MyAccountController(Get.find<ProfileService>()),
    );
  }
}

class AddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressController>(
      () => AddressController(Get.find<ProfileService>()),
    );
  }
}

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<FavoritesController>()) {
      Get.put<FavoritesController>(
        FavoritesController(Get.find<ProfileService>()),
        permanent: true,
      );
    }
  }
}