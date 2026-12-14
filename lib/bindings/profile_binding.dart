// lib/bindings/profile_binding.dart
import 'package:frontend/mock_data/profile_mock_data.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/address_controller.dart';
import 'package:frontend/controllers/favorites_controller.dart';
import 'package:frontend/controllers/my_account_controller.dart';
import 'package:frontend/controllers/profile_controller.dart';
import 'package:frontend/services/profile_service.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    // وقت الربط مع Laravel: استبدلي MockProfileService() بـ ProfileService()
    Get.lazyPut<ProfileService>(() => MockProfileService(), fenix: true);
    Get.lazyPut<ProfileController>(
      () => ProfileController(Get.find<ProfileService>()),
    );
  }
}

class MyAccountBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ProfileService>()) {
      Get.lazyPut<ProfileService>(() => MockProfileService(), fenix: true);
    }
    Get.lazyPut<MyAccountController>(
      () => MyAccountController(Get.find<ProfileService>()),
    );
  }
}

class AddressBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ProfileService>()) {
      Get.lazyPut<ProfileService>(() => MockProfileService(), fenix: true);
    }
    Get.lazyPut<AddressController>(
      () => AddressController(Get.find<ProfileService>()),
    );
  }
}

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ProfileService>()) {
      Get.lazyPut<ProfileService>(() => MockProfileService(), fenix: true);
    }
    Get.lazyPut<FavoritesController>(
      () => FavoritesController(Get.find<ProfileService>()),
    );
  }
}