import '../mock_data/home_mock_data.dart';
import '../models/home_book_model.dart';

class HomeService {
  Future<List<HomeBookModel>> getFeaturedBooks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return HomeMockData.featuredBooks;
  }

  Future<List<HomeBookModel>> getRecentlyAddedBooks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return HomeMockData.recentlyAdded;
  }

  Future<List<String>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return HomeMockData.categories;
  }

  Future<List<HomeBookModel>> getPopularBooks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return HomeMockData.popularBooks;
  }
}
