import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/cart_controller.dart';
import '../../core/routes/app_routes.dart';
import '../../controllers/checkout_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../models/cart_item.dart';
import '../../widgets/async_content.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

class ConfirmOrderPage extends StatelessWidget {
  const ConfirmOrderPage({super.key});

  CartController get _cart => Get.find();
  CheckoutController get _checkout => Get.find();

  void _confirmOrder(BuildContext context) {
    if (_cart.items.isEmpty) {
      Get.snackbar('Cart is empty', 'Add a book before confirming your order.');
      return;
    }
    final firstTitle = _cart.items.first.title;
    _cart.completeOrder();
    Get.offNamed(AppRoutes.orderDetails, arguments: firstTitle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Confirm Order'),
      body: SafeArea(
        top: false,
        child: AsyncContent(controller: _checkout, builder: _buildContent),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: CustomButton(
            text: 'Confirm Order',
            height: 44,
            onPressed: () {
              _confirmOrder(context);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(context, 'ADDRESS'),
          const SizedBox(height: 10),
          _buildAddressCard(context),
          const SizedBox(height: 18),
          _buildSectionTitle(context, 'SUMMARY'),
          const SizedBox(height: 10),
          _buildSummaryCard(context),
          const SizedBox(height: 16),
          _buildPaymentCard(context),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: AppColors.grey900,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.location_on,
                  color: AppColors.primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _checkout.address.value?.title ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey900,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _checkout.address.value?.details ?? '',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: AppColors.grey600, height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => Get.toNamed(AppRoutes.address),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.grey50,
                foregroundColor: AppColors.grey900,
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 5,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                'Change',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          for (final item in _cart.items) _buildOrderItem(context, item),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppColors.grey200),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Payment',
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: AppColors.grey900, letterSpacing: 0),
              ),
              Text(
                formatPrice(_cart.total),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(BuildContext context, CartItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '1x ${item.title}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.grey900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Return: ${formatDate(item.returnDate)}',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.grey500, fontSize: 10),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            formatPrice(item.price),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.grey900,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentCard(BuildContext context) {
    return InkWell(
      onTap: () => Get.snackbar(
        'Payment',
        'Payment will be collected when you pick up the books.',
      ),
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.grey200),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            const Icon(Icons.credit_card, color: AppColors.primary, size: 21),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.grey900,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Choose your payment',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.grey500),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.grey600, size: 21),
          ],
        ),
      ),
    );
  }
}
