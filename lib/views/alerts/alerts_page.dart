import 'package:flutter/material.dart';
import 'package:frontend/controllers/borrowings_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/widgets/book_image.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:frontend/widgets/loading_widget.dart';
import 'package:get/get.dart';

class AlertsPage extends GetView<BorrowingsController> {
  const AlertsPage({super.key});

  String _dueLabel(String returnDateText) {
    final returnDate = parseDate(returnDateText);
    if (returnDate == null) return 'Return date: $returnDateText';

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(returnDate.year, returnDate.month, returnDate.day);
    final days = dueDay.difference(today).inDays;

    if (days < 0) return 'Return date has passed';
    if (days == 0) return 'Return today';
    if (days == 1) return 'Return tomorrow';
    return 'Return in $days days';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Notification'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        final hasItems = controller.orders.any((o) => o.items.isNotEmpty);
        if (!hasItems) {
          return const EmptyStateWidget(
            icon: Icons.notifications_none_rounded,
            title: 'There are no notifications',
            subtitle:
                'Return reminders for your borrowed books will appear here.',
            iconColor: AppColors.primary,
            showCircleBackground: true,
          );
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Text(
              'Due Soon',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 12),
            for (final order in controller.orders)
              for (final item in order.items)
                _buildReminderCard(order, item),
            const SizedBox(height: 10),
            Text(
              'Reminder',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Keep track of your return dates to avoid late fees.',
              style: TextStyle(color: AppColors.grey500, height: 1.5),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildReminderCard(OrderModel order, OrderItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 54,
            height: 72,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: BookImage(
                url: order.coverUrl,
                fallback: const ColoredBox(
                  color: AppColors.grey100,
                  child: Icon(Icons.menu_book, color: AppColors.primary),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.bookTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.grey900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _dueLabel(item.returnDate),
                  style: const TextStyle(fontSize: 12, color: AppColors.orange),
                ),
                const SizedBox(height: 4),
                Text(
                  'Order ${order.orderNumber}  •  Return: ${item.returnDate}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.grey500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
