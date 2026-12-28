import 'package:frontend/controllers/async_controller.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/cart_item.dart';
import 'package:frontend/services/library_service.dart';
import 'package:get/get.dart';

class CartController extends AsyncController {
  final LibraryService _service;

  CartController(this._service);

  final RxList<CartItem> items = <CartItem>[].obs;
  final RxList<CartItem> borrowedItems = <CartItem>[].obs;

  double get total => items.fold<double>(0, (sum, item) => sum + item.price);

  @override
  Future<void> fetch() async {
    items.assignAll(await _service.getCartItems());
  }

  void remove(CartItem item) {
    items.removeWhere((value) => value.id == item.id);
  }

  bool containsBook(String id) {
    return items.any((item) => item.id == id);
  }

  void addBook(Book book, {DateTime? returnDate}) {
    if (containsBook(book.id)) return;
    items.add(
      CartItem(
        id: book.id,
        title: book.title,
        imageUrl: book.imageUrl,
        price: book.price ?? 0,
        returnDate: returnDate ?? DateTime.now().add(const Duration(days: 14)),
      ),
    );
  }

  void updateReturnDate(String id, DateTime returnDate) {
    final index = items.indexWhere((value) => value.id == id);
    if (index == -1) return;
    final current = items[index];
    items[index] = CartItem(
      id: current.id,
      title: current.title,
      imageUrl: current.imageUrl,
      price: current.price,
      returnDate: returnDate,
    );
  }

  void completeOrder() {
    borrowedItems.insertAll(0, items);
    items.clear();
  }

  void clear() {
    items.clear();
  }
}
