import 'package:flutter/material.dart';
import 'package:frontend/controllers/order_details_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:get/get.dart';

class OrderDetailsView extends GetView<OrderDetailsController> {
  const OrderDetailsView({super.key});

  void _confirmCancel(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          title: const Text('Cancel Order'),
          content: const Text(
            'Are you sure you want to cancel this borrowing order?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Keep Order'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                controller.cancelOrder();
              },
              style: TextButton.styleFrom(foregroundColor: AppColors.danger),
              child: const Text('Cancel Order'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      body: SafeArea(
        child: Obx(() {
          final OrderModel? order = controller.order.value;
          if (order == null) {
            return const EmptyStateWidget(
              icon: Icons.receipt_long_rounded,
              title: 'Order not found',
              subtitle: 'We could not load details for this borrowing order.',
              iconColor: AppColors.primary,
              showCircleBackground: true,
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 26),
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Order Details',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Order ${order.orderNumber}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.grey800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'Status: ${order.status}  •  Payment: ${order.paymentStatus}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.grey900,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.grey200),
                  ),
                  child: Column(
                    children: [
                      ...order.items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${item.quantity}x',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: AppColors.grey800),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.bookTitle,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Return: ${item.returnDate}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: AppColors.grey600),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                formatPrice(item.price),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: AppColors.grey900,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 16, color: AppColors.grey200),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Payment',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            formatPrice(order.totalPayment),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Order Status',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.grey900,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: controller.selectedStatus.value,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.grey900,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.grey200),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.grey200),
                    ),
                  ),
                  items: controller.statusOptions
                      .map(
                        (status) => DropdownMenuItem<String>(
                          value: status,
                          child: Text(
                            status,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: controller.changeSelectedStatus,
                ),
                const SizedBox(height: 36),
                CustomButton(
                  text: 'Update Status',
                  isLoading: controller.isUpdating.value,
                  onPressed: controller.updateStatus,
                ),
                const SizedBox(height: 16),
                CustomButton(
                  text: 'Cancel Order',
                  backgroundColor: AppColors.danger,
                  isLoading: controller.isCancelling.value,
                  onPressed: () => _confirmCancel(context),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}