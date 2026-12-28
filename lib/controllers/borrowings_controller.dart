// lib/controllers/borrowings_controller.dart
import 'package:get/get.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/services/order_service.dart';

class BorrowingsController extends GetxController {
  final OrderService _orderService;

  BorrowingsController(this._orderService);

  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading.value = true;
      final List<OrderModel> list = await _orderService.getMyBorrowings();
      orders.assignAll(list);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load borrowings',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void openOrderDetails(OrderModel order) {
    Get.toNamed(AppRoutes.orderDetails, arguments: order);
  }

  void updateOrderLocally(OrderModel updatedOrder) {
    final int index = orders.indexWhere((o) => o.id == updatedOrder.id);
    if (index != -1) {
      orders[index] = updatedOrder;
      orders.refresh();
    }
  }

  void removeOrderLocally(int orderId) {
    orders.removeWhere((o) => o.id == orderId);
  }
}
