import 'package:get/get.dart';

import '../models/book.dart';
import '../models/book_category.dart';
import '../services/library_service.dart';
import 'async_controller.dart';

class HomeController extends AsyncController {
  HomeController(this._service);

  final LibraryService _service;

  final featuredBooks = <Book>[].obs;
  final recentlyAddedBooks = <Book>[].obs;
  final popularBooks = <Book>[].obs;
  final categories = <BookCategory>[].obs;

  @override
  Future<void> fetch() async {
    final (featured, recent, popular, loadedCategories) = await (
      _service.getFeaturedBooks(),
      _service.getRecentlyAddedBooks(),
      _service.getPopularBooks(),
      _service.getHomeCategories(),
    ).wait;

    featuredBooks.assignAll(featured);
    recentlyAddedBooks.assignAll(recent);
    popularBooks.assignAll(popular);
    categories.assignAll(loadedCategories);
  }
}
