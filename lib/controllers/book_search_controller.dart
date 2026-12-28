import 'package:flutter/material.dart';
import 'package:frontend/controllers/async_controller.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/services/library_service.dart';
import 'package:get/get.dart';

class BookSearchController extends AsyncController {
  final LibraryService _service;

  BookSearchController(this._service);

  final RxList<Book> books = <Book>[].obs;
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  @override
  Future<void> fetch() async {
    books.assignAll(await _service.getSearchableBooks());
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  List<Book> get filteredBooks {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return const [];
    return books.where((book) => book.matches(query)).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
