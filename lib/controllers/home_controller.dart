import 'package:frontend/controllers/async_controller.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/book_category.dart';
import 'package:frontend/services/library_service.dart';
import 'package:get/get.dart';

class HomeController extends AsyncController {
  final LibraryService _service;

  HomeController(this._service);

  final RxList<Book> featuredBooks = <Book>[].obs;
  final RxList<Book> recentlyAddedBooks = <Book>[].obs;
  final RxList<Book> popularBooks = <Book>[].obs;
  final RxList<BookCategory> categories = <BookCategory>[].obs;

  @override
  Future<void> fetch() async {
    featuredBooks.assignAll(await _service.getFeaturedBooks());
    recentlyAddedBooks.assignAll(await _service.getRecentlyAddedBooks());
    popularBooks.assignAll(await _service.getPopularBooks());
    categories.assignAll(await _service.getCategories());
  }

  List<String> get authorNames {
    final Set<String> names = {};
    for (final book in [...recentlyAddedBooks, ...popularBooks]) {
      final author = book.author?.trim() ?? '';
      if (author.isNotEmpty) {
        names.add(author);
      }
    }
    return names.toList();
  }
}
