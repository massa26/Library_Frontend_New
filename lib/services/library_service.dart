import '../mock_data/library_mock_data.dart';
import '../models/address.dart';
import '../models/book.dart';
import '../models/book_category.dart';
import '../models/cart_item.dart';

/// The single data contract of the app. To go online, implement it with Dio
/// (using the models' `fromJson`) and swap the registration in `AppBinding`.
abstract interface class LibraryService {
  Future<List<Book>> getFeaturedBooks();
  Future<List<Book>> getRecentlyAddedBooks();
  Future<List<Book>> getPopularBooks();
  Future<List<Book>> getCatalogBooks();
  Future<List<Book>> getSearchableBooks();
  Future<List<BookCategory>> getHomeCategories();
  Future<List<BookCategory>> getCatalogCategories();
  Future<List<CartItem>> getCartItems();
  Future<Address> getAddress();
}

class MockLibraryService implements LibraryService {
  @override
  Future<List<Book>> getFeaturedBooks() async => LibraryMockData.featured;

  @override
  Future<List<Book>> getRecentlyAddedBooks() async =>
      LibraryMockData.recentlyAdded;

  @override
  Future<List<Book>> getPopularBooks() async => LibraryMockData.popular;

  @override
  Future<List<Book>> getCatalogBooks() async => LibraryMockData.catalog;

  @override
  Future<List<Book>> getSearchableBooks() async => LibraryMockData.searchable;

  @override
  Future<List<BookCategory>> getHomeCategories() async =>
      LibraryMockData.homeCategories;

  @override
  Future<List<BookCategory>> getCatalogCategories() async =>
      LibraryMockData.catalogCategories;

  @override
  Future<List<CartItem>> getCartItems() async => LibraryMockData.cartItems;

  @override
  Future<Address> getAddress() async => LibraryMockData.address;
}
