import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/routes/app_routes.dart';
import '../../controllers/cart_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../models/cart_item.dart';
import '../../widgets/async_content.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/custom_button.dart';

class CartPage extends GetView<CartController> {
  const CartPage({super.key});

  CartController get _cart => controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: AsyncContent(
                controller: _cart,
                builder: (context) => _cart.items.isEmpty
                    ? _buildEmptyCart()
                    : _buildFilledCart(context),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 58,
      child: Center(
        child: Text(
          'My Cart',
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: AppColors.grey900, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return const Center(
      child: EmptyStateWidget(
        icon: Icons.shopping_cart,
        title: 'Your cart is empty',
        subtitle: '',
        iconColor: AppColors.grey200,
        showCircleBackground: false,
      ),
    );
  }

  Widget _buildFilledCart(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        children: [
          _buildCartItems(context),
          const SizedBox(height: 16),
          const Divider(color: AppColors.grey200, height: 1),
          const SizedBox(height: 18),
          _buildTotalPayment(context),
          const SizedBox(height: 20),
          CustomButton(
            text: 'Checkout',
            onPressed: () {
              Get.toNamed(AppRoutes.confirmOrder);
            },
            height: 44,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildCartItems(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          for (final (index, item) in _cart.items.indexed) ...[
            if (index > 0)
              const Divider(height: 12, color: AppColors.grey200),
            _buildCartItem(context, item),
          ],
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, CartItem item) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '1x ${item.title}',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              formatPrice(item.price),
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.grey900,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 14),
            IconButton(
              onPressed: () => _cart.remove(item),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(
                Icons.delete_outline,
                size: 18,
                color: AppColors.grey500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _buildReturnDate(context, item),
      ],
    );
  }

  Widget _buildReturnDate(BuildContext context, CartItem item) {
    return InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: () async {
        final initial = item.returnDate.isBefore(DateTime.now())
            ? DateTime.now().add(const Duration(days: 1))
            : item.returnDate;
        final selected = await showDatePicker(
          context: context,
          initialDate: initial,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 90)),
        );
        if (selected != null) {
          final index = _cart.items.indexWhere((value) => value.id == item.id);
          if (index >= 0) {
            _cart.items[index] = CartItem(
              id: item.id,
              title: item.title,
              price: item.price,
              returnDate: selected,
            );
          }
        }
      },
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey200),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(children: [
          const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.grey500),
          const SizedBox(width: 7),
          Expanded(child: Text(
            'Return Date: ${formatDate(item.returnDate)}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.grey600),
          )),
          const Icon(Icons.keyboard_arrow_down, size: 17, color: AppColors.grey500),
        ]),
      ),
    );
  }

  Widget _buildTotalPayment(BuildContext context) {
    final totalStyle = Theme.of(context).textTheme.titleSmall
        ?.copyWith(color: AppColors.grey900, fontWeight: FontWeight.w700);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Total Payment', style: totalStyle),
        Text(formatPrice(_cart.total), style: totalStyle),
      ],
    );
  }
}
