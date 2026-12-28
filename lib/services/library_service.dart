import 'package:frontend/models/author.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/book_category.dart';
import 'package:frontend/models/cart_item.dart';

abstract class LibraryService {
  Future<List<Book>> getFeaturedBooks();
  Future<List<Book>> getRecentlyAddedBooks();
  Future<List<Book>> getPopularBooks();
  Future<List<Book>> getCatalogBooks();
  Future<List<Book>> getSearchableBooks();
  Future<List<BookCategory>> getCategories();
  Future<List<Author>> getAuthors();
  Future<List<Book>> getBooksByAuthor(String authorName);
  Future<List<CartItem>> getCartItems();
}
