import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/custom_button.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartItem {
  const _CartItem({
    required this.title,
    required this.price,
    required this.returnDate,
  });

  final String title;
  final double price;
  final String returnDate;
}

class _CartPageState extends State<CartPage> {
  final List<_CartItem> _cartItems = [
    const _CartItem(
      title: 'Carrie Fisher',
      price: 19.99,
      returnDate: 'Dec 15, 2026',
    ),
    const _CartItem(
      title: 'The Da Vinci Code',
      price: 39.99,
      returnDate: 'Dec 18, 2026',
    ),
  ];

  double get _totalPayment {
    return _cartItems.fold(0, (total, item) => total + item.price);
  }

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _onNavTap(int index) {
    switch (index) {
      case 0:
        Get.offNamed(AppRoutes.home);
        break;
      case 1:
        Get.offNamed(AppRoutes.categories);
        break;
      case 2:
        Get.offNamed(AppRoutes.favorites);
        break;
      case 3:
        break;
      case 4:
        Get.offNamed(AppRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: _cartItems.isEmpty
                  ? _buildEmptyCart()
                  : _buildFilledCart(context),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: 3, onTap: _onNavTap),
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
          _buildCartItems(),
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

  Widget _buildCartItems() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _cartItems.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 12, color: AppColors.grey200),
        itemBuilder: (context, index) {
          return _buildCartItem(context, _cartItems[index], index);
        },
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, _CartItem item, int index) {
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
              '\$${item.price.toStringAsFixed(2)}',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.grey900,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 14),
            IconButton(
              onPressed: () => _removeItem(index),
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
        _buildReturnDate(context, item.returnDate),
      ],
    );
  }

  Widget _buildReturnDate(BuildContext context, String returnDate) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.calendar_today_outlined,
            size: 13,
            color: AppColors.grey500,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              'Return Date: $returnDate',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.grey600),
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 17,
            color: AppColors.grey500,
          ),
        ],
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
        Text('\$${_totalPayment.toStringAsFixed(2)}', style: totalStyle),
      ],
    );
  }
}
