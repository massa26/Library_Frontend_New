import 'package:flutter/material.dart';
import 'package:frontend/controllers/cart_controller.dart';
import 'package:frontend/controllers/checkout_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/models/cart_item.dart';
import 'package:frontend/widgets/async_content.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:get/get.dart';

class ConfirmOrderPage extends GetView<CheckoutController> {
  const ConfirmOrderPage({super.key});

  CartController get _cart => Get.find();

  void _openPaymentSheet(BuildContext context) {
    final selected = controller.selectedPayment.value;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.grey300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Choose Payment Method',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.grey900,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                _buildPaymentOptionTile(
                  context: context,
                  title: 'Cash on Delivery',
                  subtitle: 'Pay in cash when books arrive',
                  icon: Icons.payments_outlined,
                  isSelected: selected == 'Cash on Delivery',
                  onTap: () {
                    controller.selectPayment('Cash on Delivery');
                    Navigator.pop(sheetContext);
                  },
                ),
                const SizedBox(height: 10),
                _buildPaymentOptionTile(
                  context: context,
                  title: 'Library Wallet',
                  subtitle: 'Pay using your KITABI balance',
                  icon: Icons.account_balance_wallet_outlined,
                  isSelected: selected == 'Library Wallet',
                  onTap: () {
                    controller.selectPayment('Library Wallet');
                    Navigator.pop(sheetContext);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaymentOptionTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary50 : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.grey200,
            width: isSelected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryLight : AppColors.grey100,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.grey900,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.grey600),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isSelected ? AppColors.primary : AppColors.grey400,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Confirm Order'),
      body: SafeArea(
        top: false,
        child: AsyncContent(controller: controller, builder: _buildContent),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Obx(
            () => CustomButton(
              text: 'Confirm Order',
              height: 44,
              isLoading: controller.isSubmitting.value,
              onPressed: () => controller.confirmOrder(_cart),
            ),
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
    final address = controller.address.value;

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
                      address?.streetTitle ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey900,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      address?.fullAddress ?? '',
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
              onPressed: controller.changeAddress,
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
    final selected = controller.selectedPayment.value;
    final IconData paymentIcon = selected == 'Cash on Delivery'
        ? Icons.payments_outlined
        : selected == 'Library Wallet'
        ? Icons.account_balance_wallet_outlined
        : Icons.credit_card;

    return InkWell(
      onTap: () => _openPaymentSheet(context),
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(
            color: selected != null ? AppColors.primary : AppColors.grey200,
          ),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Icon(paymentIcon, color: AppColors.primary, size: 21),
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
                    selected ?? 'Choose your payment',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: selected != null
                          ? AppColors.primary
                          : AppColors.grey500,
                      fontWeight: selected != null
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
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
