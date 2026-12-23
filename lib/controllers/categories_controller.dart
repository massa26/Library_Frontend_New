import 'package:get/get.dart';

import '../models/book.dart';
import '../models/book_category.dart';
import '../services/library_service.dart';
import 'async_controller.dart';

class CategoriesController extends AsyncController {
  CategoriesController(this._service);

  final LibraryService _service;

  final books = <Book>[].obs;
  final categories = <BookCategory>[].obs;

  @override
  Future<void> fetch() async {
    final (loadedBooks, loadedCategories) = await (
      _service.getCatalogBooks(),
      _service.getCatalogCategories(),
    ).wait;

    books.assignAll(loadedBooks);
    categories.assignAll(loadedCategories);
  }
}
