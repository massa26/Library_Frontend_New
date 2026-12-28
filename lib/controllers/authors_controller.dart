import 'package:flutter/material.dart';
import 'package:frontend/controllers/async_controller.dart';
import 'package:frontend/models/author.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/services/library_service.dart';
import 'package:get/get.dart';

class AuthorsController extends AsyncController {
  final LibraryService _service;

  AuthorsController(this._service);

  final RxList<Author> authors = <Author>[].obs;
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxInt selectedTabIndex = 0.obs;

  final List<String> tabs = const [
    'All',
    'Non-Fiction',
    'Novelists',
    'Poets',
    'Playwrights',
  ];

  @override
  Future<void> fetch() async {
    authors.assignAll(await _service.getAuthors());
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  List<Author> get filteredAuthors {
    final selectedCategory = selectedTabIndex.value == 0
        ? ''
        : tabs[selectedTabIndex.value];
    final query = searchQuery.value.trim().toLowerCase();

    return authors.where((author) {
      final matchesCategory =
          selectedCategory.isEmpty || author.category == selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          author.name.toLowerCase().contains(query) ||
          author.bio.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  Author findAuthorByName(String name) {
    final target = name.trim().toLowerCase();
    for (final author in authors) {
      if (author.name.trim().toLowerCase() == target) {
        return author;
      }
    }
    return Author(
      id: target,
      name: name,
      category: 'Author',
      bio: '$name is an author featured in our library collection.',
    );
  }

  final RxList<Book> authorBooks = <Book>[].obs;
  final RxBool isLoadingBooks = false.obs;
  final RxString loadedAuthorName = ''.obs;

  Future<List<Book>> getBooksByAuthor(String authorName) {
    return _service.getBooksByAuthor(authorName);
  }

  Future<void> loadAuthorBooks(String authorName) async {
    if (loadedAuthorName.value == authorName) return;
    loadedAuthorName.value = authorName;
    try {
      isLoadingBooks.value = true;
      authorBooks.assignAll(await _service.getBooksByAuthor(authorName));
    } catch (_) {
      authorBooks.clear();
    } finally {
      isLoadingBooks.value = false;
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
