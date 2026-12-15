// lib/mock_data/home_mock_data.dart

import '../models/home_book_model.dart';

class HomeMockData {
  // Featured Books
  static const List<HomeBookModel> featuredBooks = [
    HomeBookModel(
      id: 1,
      title: 'Featured Book',
      author: 'Featured Author',
      imageUrl: '',
      category: 'Fiction',
      rating: 4.8,
      isAvailable: true,
    ),
  ];

  // Recently Added
  static const List<HomeBookModel> recentlyAdded = [
    HomeBookModel(
      id: 2,
      title: 'Book One',
      author: 'Author One',
      imageUrl: '',
      category: 'Fiction',
      rating: 4.5,
      isAvailable: true,
    ),
    HomeBookModel(
      id: 3,
      title: 'Book Two',
      author: 'Author Two',
      imageUrl: '',
      category: 'Science',
      rating: 4.0,
      isAvailable: true,
    ),
    HomeBookModel(
      id: 4,
      title: 'Book Three',
      author: 'Author Three',
      imageUrl: '',
      category: 'History',
      rating: 4.2,
      isAvailable: false,
    ),
  ];

  // Book Categories
  static const List<String> categories = [
    'Fiction',
    'Science',
    'History',
    'Romance',
    'Technology',
  ];

  // Popular Books
  static const List<HomeBookModel> popularBooks = [
    HomeBookModel(
      id: 5,
      title: 'Popular Book One',
      author: 'Author One',
      imageUrl: '',
      category: 'Fiction',
      rating: 4.9,
      isAvailable: true,
    ),
    HomeBookModel(
      id: 6,
      title: 'Popular Book Two',
      author: 'Author Two',
      imageUrl: '',
      category: 'Science',
      rating: 4.7,
      isAvailable: true,
    ),
  ];
}
