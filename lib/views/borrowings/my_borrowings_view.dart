// lib/views/borrowings/my_borrowings_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frontend/controllers/borrowings_controller.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/views/borrowings/widgets/borrowing_order_tile.dart';
import 'package:frontend/widgets/custom_app_bar.dart';
import 'package:frontend/widgets/empty_state_widget.dart';
import 'package:frontend/widgets/loading_widget.dart';

class MyBorrowingsView extends GetView<BorrowingsController> {
  const MyBorrowingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'My Borrowings'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        if (controller.orders.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.article_outlined,
            title: 'No borrowings yet',
            subtitle: 'Your borrowed book orders will appear here.',
            showCircleBackground: true,
            iconColor: AppColors.primary,
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.grey200),
            ),
            clipBehavior: Clip.antiAlias,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.orders.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, color: AppColors.grey200),
              itemBuilder: (context, index) {
                final order = controller.orders[index];
                return BorrowingOrderTile(
                  order: order,
                  onTap: () => controller.openOrderDetails(order),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}