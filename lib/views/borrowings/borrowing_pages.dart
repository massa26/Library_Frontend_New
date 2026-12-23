import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cart_controller.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

class MyBorrowingsPage extends StatelessWidget {
  const MyBorrowingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final borrowed = Get.find<CartController>().borrowedItems;
    return Scaffold(
    backgroundColor: AppColors.white, appBar: const CustomAppBar(title: 'My Borrowings'),
    body: borrowed.isEmpty
      ? const Center(child: Text('You have no active borrowings.', style: TextStyle(color: AppColors.grey500)))
      : ListView(padding: const EdgeInsets.all(16), children: [
      const _StatusHeader(),
      const SizedBox(height: 12),
      ...borrowed.map((item) => Card(
        elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: AppColors.grey200)),
        child: ListTile(
          leading: const SizedBox(width: 48, height: 58, child: Icon(Icons.menu_book, color: AppColors.primary, size: 32)),
          title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text('Return date: ${item.returnDate.day}/${item.returnDate.month}/${item.returnDate.year}'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Get.toNamed(AppRoutes.orderDetails, arguments: item.title),
        ),
      )),
    ]),
  );
  }
}
class _StatusHeader extends StatelessWidget {
  const _StatusHeader();
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.primary50, borderRadius: BorderRadius.circular(12)),
    child: const Row(children: [Icon(Icons.library_books_outlined, color: AppColors.primary), SizedBox(width: 10),
      Expanded(child: Text('Your active borrowing list', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)))]));
}

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});
  @override Widget build(BuildContext context) {
    final title = Get.arguments is String ? Get.arguments as String : 'Borrowing details';
    return Scaffold(backgroundColor: AppColors.white, appBar: const CustomAppBar(title: 'Order Details'),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Icon(Icons.check_circle, color: AppColors.primary, size: 56),
        const SizedBox(height: 10),
        const Center(child: Text('Order confirmed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
        const SizedBox(height: 24),
        _InfoRow(label: 'Book', value: title),
        const _InfoRow(label: 'Status', value: 'Confirmed'),
        const _InfoRow(label: 'Payment', value: 'Pay on collection'),
        const _InfoRow(label: 'Order number', value: 'KB-2026-001'),
        const SizedBox(height: 24),
        CustomButton(text: 'View My Borrowings', onPressed: () => Get.offNamed(AppRoutes.myBorrowings)),
      ]));
  }
}
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label, value;
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(color: AppColors.grey500)), Flexible(child: Text(value, textAlign: TextAlign.end,
        style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.grey900)))]));
}

