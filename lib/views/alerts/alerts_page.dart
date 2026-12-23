import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../controllers/cart_controller.dart';
import '../../mock_data/library_mock_data.dart';
import '../../widgets/book_image.dart';
import '../../widgets/empty_state_widget.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = Get.find<CartController>().borrowedItems;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(children: [
          SizedBox(height: 58, child: Row(children: [
            const SizedBox(width: 18),
            GestureDetector(onTap: Get.back, child: const Icon(Icons.arrow_back, size: 22)),
            const Expanded(child: Center(child: Text('Notification', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)))),
            const SizedBox(width: 40),
          ])),
          Expanded(child: items.isEmpty
            ? const Center(child: EmptyStateWidget(
                icon: Icons.notifications_none_rounded, title: 'There is no notifications',
                subtitle: '', iconColor: AppColors.grey200, showCircleBackground: false))
            : ListView(padding: const EdgeInsets.fromLTRB(18, 8, 18, 24), children: [
                const Text('Due Soon', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.grey900)),
                const SizedBox(height: 12),
                ...items.map((item) {
                  final days = item.returnDate.difference(DateTime.now()).inDays;
                  final books = LibraryMockData.searchable.where((b) => b.id == item.id).toList();
                  final image = books.isNotEmpty ? books.first.imageUrl : '';
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(border: Border.all(color: AppColors.grey200), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      SizedBox(width: 54, height: 72, child: ClipRRect(borderRadius: BorderRadius.circular(6),
                        child: BookImage(url: image, fallback: const ColoredBox(color: AppColors.grey100,
                          child: Icon(Icons.menu_book, color: AppColors.primary))))),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.grey900)),
                        const SizedBox(height: 5),
                        Text(days < 0 ? 'Return date has passed' : 'Return in $days days',
                          style: const TextStyle(fontSize: 12, color: AppColors.orange)),
                        const SizedBox(height: 4),
                        Text('Return date: ${item.returnDate.day}/${item.returnDate.month}/${item.returnDate.year}',
                          style: const TextStyle(fontSize: 11, color: AppColors.grey500)),
                      ])),
                    ]),
                  );
                }),
                const SizedBox(height: 10),
                const Text('This Month', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.grey900)),
                const SizedBox(height: 8),
                const Text('Keep track of your return dates to avoid late fees.',
                  style: TextStyle(color: AppColors.grey500, height: 1.5)),
              ])),
        ]),
      ),
    );
  }
}
