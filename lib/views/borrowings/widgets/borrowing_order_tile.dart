// lib/views/borrowings/widgets/borrowing_order_tile.dart
import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/models/order_model.dart';

class BorrowingOrderTile extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onTap;

  const BorrowingOrderTile({
    super.key,
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 54,
                height: 54,
                color: AppColors.grey100,
                child: order.coverUrl.isNotEmpty
                    ? Image.network(
                        order.coverUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.menu_book_rounded,
                          color: AppColors.grey400,
                        ),
                      )
                    : const Icon(
                        Icons.menu_book_rounded,
                        color: AppColors.grey400,
                      ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order ${order.orderNumber}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.grey900,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${order.booksCount} Books  •  ${order.status}  •  ${order.paymentStatus}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}