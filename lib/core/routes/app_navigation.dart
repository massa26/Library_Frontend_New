import 'package:get/get.dart';

import 'app_routes.dart';

/// Bottom-bar navigation. Keeps the stack at most [home, current tab].
abstract final class AppNavigation {
  static const _tabs = [
    AppRoutes.home,
    AppRoutes.categories,
    AppRoutes.favorites,
    AppRoutes.cart,
    AppRoutes.profile,
  ];

  static void switchTab({required int from, required int to}) {
    if (from == to) return;

    // Profile and Favorites are temporarily disabled.
    if (to == 2 || to == 4) return;

    if (to == 0) {
      Get.until((route) => route.isFirst);
    } else if (from == 0) {
      Get.toNamed(_tabs[to]);
    } else {
      Get.offNamed(_tabs[to]);
    }
  }
}
