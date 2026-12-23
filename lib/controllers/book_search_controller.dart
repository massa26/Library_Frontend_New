import 'package:get/get.dart';

import '../models/book.dart';
import '../services/library_service.dart';
import 'async_controller.dart';

class BookSearchController extends AsyncController {
  BookSearchController(this._service);

  final LibraryService _service;

  final books = <Book>[].obs;

  @override
  Future<void> fetch() async =>
      books.assignAll(await _service.getSearchableBooks());
}
