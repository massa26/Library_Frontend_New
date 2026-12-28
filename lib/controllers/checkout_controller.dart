import 'package:frontend/controllers/async_controller.dart';
import 'package:frontend/controllers/cart_controller.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/models/address_model.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/services/order_service.dart';
import 'package:frontend/services/profile_service.dart';
import 'package:get/get.dart';

class CheckoutController extends AsyncController {
  final ProfileService _profileService;
  final OrderService _orderService;

  CheckoutController(this._profileService, this._orderService);

  final Rxn<AddressModel> address = Rxn<AddressModel>();
  final RxnString selectedPayment = RxnString();
  final RxBool isSubmitting = false.obs;

  @override
  Future<void> fetch() async {
    address.value = await _profileService.getAddress();
  }

  void selectPayment(String method) {
    selectedPayment.value = method;
  }

  Future<void> changeAddress() async {
    await Get.toNamed(AppRoutes.address);
    await load();
  }

  Future<void> confirmOrder(CartController cart) async {
    if (cart.items.isEmpty) {
      Get.snackbar(
        'Cart is empty',
        'Add a book before confirming your order.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final currentAddress = address.value;
    if (currentAddress == null || currentAddress.fullAddress.trim().isEmpty) {
      Get.snackbar(
        'Address required',
        'Please add your delivery address first.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (selectedPayment.value == null) {
      Get.snackbar(
        'Payment required',
        'Please choose a payment method first.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isSubmitting.value = true;

      final List<OrderItemModel> orderItems = [];
      for (int i = 0; i < cart.items.length; i++) {
        final item = cart.items[i];
        orderItems.add(
          OrderItemModel(
            id: i + 1,
            bookId: item.id,
            quantity: 1,
            bookTitle: item.title,
            returnDate: formatDate(item.returnDate),
            price: item.price,
          ),
        );
      }

      await _orderService.createOrder(
        items: orderItems,
        totalPayment: cart.total,
        paymentMethod: selectedPayment.value!,
        address: currentAddress,
        coverUrl: cart.items.first.imageUrl,
      );

      cart.completeOrder();
      selectedPayment.value = null;
      Get.offNamed(AppRoutes.myBorrowings);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not confirm order. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}
