import 'package:frontend/controllers/async_controller.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/book_category.dart';
import 'package:frontend/services/library_service.dart';
import 'package:get/get.dart';

class CategoriesController extends AsyncController {
  final LibraryService _service;

  CategoriesController(this._service);

  final RxList<Book> books = <Book>[].obs;
  final RxList<BookCategory> categories = <BookCategory>[].obs;
  final RxString selectedCategoryName = ''.obs;

  @override
  void onInit() {
    if (Get.arguments is String) {
      selectedCategoryName.value = Get.arguments as String;
    }
    super.onInit();
  }

  @override
  Future<void> fetch() async {
    final loadedBooks = await _service.getCatalogBooks();
    final loadedCategories = await _service.getCategories();
    books.assignAll(loadedBooks);
    categories.assignAll(loadedCategories);
  }

  int get selectedCategoryIndex {
    final index = categories.indexWhere(
      (category) => category.name == selectedCategoryName.value,
    );
    return index < 0 ? 0 : index;
  }

  List<Book> get filteredBooks {
    final selected = selectedCategoryIndex;
    if (selected == 0 || categories.isEmpty) return books;
    final name = categories[selected].name;
    return books.where((book) => book.category == name).toList();
  }

  void selectCategory(int index) {
    if (index >= 0 && index < categories.length) {
      selectedCategoryName.value = categories[index].name;
    }
  }
}
