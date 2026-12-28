// lib/controllers/order_details_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/borrowings_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/services/order_service.dart';

class OrderDetailsController extends GetxController {
  final OrderService _orderService;

  OrderDetailsController(this._orderService);

  final List<String> statusOptions = ['Preparing', 'Sent', 'Received'];

  final Rxn<OrderModel> order = Rxn<OrderModel>();
  final RxString selectedStatus = 'Preparing'.obs;
  final RxBool isUpdating = false.obs;
  final RxBool isCancelling = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is OrderModel) {
      final OrderModel incoming = Get.arguments as OrderModel;
      order.value = incoming;
      selectedStatus.value = statusOptions.contains(incoming.status)
          ? incoming.status
          : statusOptions.first;
    }
  }

  void changeSelectedStatus(String? value) {
    if (value != null) {
      selectedStatus.value = value;
    }
  }

  Future<void> updateStatus() async {
    final OrderModel? current = order.value;
    if (current == null) return;

    try {
      isUpdating.value = true;
      final OrderModel updated = await _orderService.updateOrderStatus(
        orderId: current.id,
        newStatus: selectedStatus.value,
      );
      order.value = updated;

      if (Get.isRegistered<BorrowingsController>()) {
        Get.find<BorrowingsController>().updateOrderLocally(updated);
      }

      Get.snackbar(
        'Status Updated',
        'Order ${updated.orderNumber} is now ${updated.status}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isUpdating.value = false;
    }
  }

  Future<void> cancelOrder() async {
    final OrderModel? current = order.value;
    if (current == null) return;

    try {
      isCancelling.value = true;
      await _orderService.cancelOrder(current.id);

      if (Get.isRegistered<BorrowingsController>()) {
        Get.find<BorrowingsController>().removeOrderLocally(current.id);
      }

      Get.back();
      Get.snackbar(
        'Order Cancelled',
        'Order ${current.orderNumber} has been removed from your borrowings',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.danger,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isCancelling.value = false;
    }
  }
}
