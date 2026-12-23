import 'package:get/get.dart';

import '../models/cart_item.dart';
import '../models/book.dart';
import '../services/library_service.dart';
import 'async_controller.dart';

/// App-wide cart, shared by the cart and checkout pages.
class CartController extends AsyncController {
  CartController(this._service);

  final LibraryService _service;

  final items = <CartItem>[].obs;
  final borrowedItems = <CartItem>[].obs;

  double get total => items.fold<double>(0, (sum, item) => sum + item.price);

  @override
  Future<void> fetch() async {
    final loaded = await _service.getCartItems();
    items.assignAll(loaded);
    // Demo active loans for the populated notification and borrowing states.
    borrowedItems.assignAll(loaded);
  }

  void remove(CartItem item) => items.removeWhere((value) => value.id == item.id);

  bool containsBook(String id) => items.any((item) => item.id == id);

  void addBook(Book book, {DateTime? returnDate}) {
    if (containsBook(book.id)) return;
    items.add(CartItem(
      id: book.id,
      title: book.title,
      price: book.price ?? 0,
      returnDate: returnDate ?? DateTime.now().add(const Duration(days: 14)),
    ));
  }

  void completeOrder() {
    borrowedItems.addAll(items);
    items.clear();
  }

  void clear() => items.clear();
}
