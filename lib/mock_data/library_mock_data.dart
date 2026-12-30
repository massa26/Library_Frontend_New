import 'package:frontend/models/author.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/book_category.dart';
import 'package:frontend/models/cart_item.dart';
import 'package:frontend/services/library_service.dart';

class LibraryMockData {
  LibraryMockData._();

  static const List<Book> featured = [
    Book(
      id: 'great-adventure',
      title: 'The Great Adventure',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600',
      author: 'John Smith',
      description: 'Discover amazing stories and new adventures.',
      price: 18.50,
      category: 'Novels',
    ),
    Book(
      id: 'art-of-reading',
      title: 'The Art of Reading',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=600',
      author: 'Emily Rose',
      description: 'Explore a world of knowledge and imagination.',
      price: 16.99,
      category: 'History',
    ),
    Book(
      id: 'beyond-the-pages',
      title: 'Beyond the Pages',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=600',
      author: 'David Miller',
      description: 'Find your next favorite book today.',
      price: 21.00,
      category: 'Novels',
    ),
  ];

  static const List<Book> recentlyAdded = [
    Book(
      id: 'atomic-habits',
      title: 'Atomic Habits',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'James Clear',
      description:
          'An easy and proven way to build good habits and break bad ones.',
      price: 19.99,
      category: 'Self Love',
    ),
    Book(
      id: 'psychology-of-money',
      title: 'The Psychology of Money',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Morgan Housel',
      description: 'Timeless lessons on wealth, greed, and everyday financial decisions.',
      price: 22.50,
      category: 'Business',
    ),
    Book(
      id: 'deep-work',
      title: 'Deep Work',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      author: 'Cal Newport',
      description: 'Rules for focused success and meaningful productivity in a distracted world.',
      price: 21.00,
      category: 'Business',
    ),
    Book(
      id: 'alchemist',
      title: 'The Alchemist',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Paulo Coelho',
      description:
          'A fable about following your dreams and listening to your heart.',
      price: 14.99,
      category: 'Novels',
    ),
  ];

  static const List<Book> popular = [
    Book(
      id: 'silent-patient',
      title: 'The Silent Patient',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'Alex Michaelides',
      description: 'A gripping psychological thriller about a famous painter and her silence.',
      price: 23.00,
      category: 'Novels',
    ),
    Book(
      id: 'rich-dad',
      title: 'Rich Dad Poor Dad',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Robert Kiyosaki',
      description: 'Practical perspectives on financial literacy and building independence.',
      price: 17.50,
      category: 'Business',
    ),
    Book(
      id: 'think-again',
      title: 'Think Again',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      author: 'Adam Grant',
      description: 'The power of knowing what you do not know and rethinking assumptions.',
      price: 20.00,
      category: 'Business',
    ),
    Book(
      id: 'power-of-now',
      title: 'The Power of Now',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Eckhart Tolle',
      description: 'A practical guide to mindfulness and living fully in the present moment.',
      price: 21.50,
      category: 'Self Love',
    ),
  ];

  static const List<Book> catalog = [
    Book(
      id: 'da-vinci-code',
      title: 'The Da Vinci Code',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'Dan Brown',
      description: 'A fast-paced mystery woven through art, history, and hidden symbols.',
      price: 19.99,
      category: 'Novels',
    ),
    Book(
      id: 'carrie-fisher',
      title: 'Carrie Fisher',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Carrie Fisher',
      description:
          'A candid and witty memoir capturing life behind the scenes.',
      price: 27.12,
      category: 'Novels',
    ),
    Book(
      id: 'good-sister',
      title: 'The Good Sister',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      author: 'Drusilla Campbell',
      description: 'A touching story about family bonds, loyalty, and unexpected choices.',
      price: 22.50,
      category: 'Romance',
    ),
    Book(
      id: 'waiting',
      title: 'The Waiting',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Michael Connelly',
      description:
          'A suspenseful detective novel driven by sharp investigation.',
      price: 27.12,
      category: 'Novels',
    ),
    Book(
      id: 'where-are-you',
      title: 'Where Are You',
      imageUrl:
          'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=500',
      author: 'Emily Rose',
      description:
          'Reflections on self-discovery, clarity, and finding inner peace.',
      price: 18.99,
      category: 'Self Love',
    ),
    Book(
      id: 'power-of-now',
      title: 'The Power of Now',
      imageUrl:
          'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=500',
      author: 'Eckhart Tolle',
      description: 'A practical guide to mindfulness and living fully in the present moment.',
      price: 21.50,
      category: 'Self Love',
    ),
    Book(
      id: 'brief-history',
      title: 'A Brief History',
      imageUrl:
          'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=500',
      author: 'Stephen Hawking',
      description: 'An accessible journey through space, time, and the origins of the universe.',
      price: 25.00,
      category: 'Science',
    ),
    Book(
      id: 'art-of-reading',
      title: 'The Art of Reading',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Emily Rose',
      description: 'Explore a world of knowledge and imagination.',
      price: 16.99,
      category: 'History',
    ),
    Book(
      id: 'think-again',
      title: 'Think Again',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'Adam Grant',
      description: 'The power of knowing what you do not know and rethinking assumptions.',
      price: 20.00,
      category: 'Business',
    ),
    Book(
      id: 'new-technology',
      title: 'New Technology',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'David Miller',
      description:
          'An overview of emerging software and modern computing innovations.',
      price: 29.99,
      category: 'Technology',
    ),
  ];

  static List<Book> get allBooks {
    final Map<String, Book> uniqueBooks = {};
    for (final book in [
      ...catalog,
      ...recentlyAdded,
      ...popular,
      ...featured,
    ]) {
      uniqueBooks.putIfAbsent(book.id, () => book);
    }
    return uniqueBooks.values.toList();
  }

  static const List<BookCategory> categories = [
    BookCategory(id: 'all', name: 'All'),
    BookCategory(id: 'novels', name: 'Novels'),
    BookCategory(id: 'self-love', name: 'Self Love'),
    BookCategory(id: 'science', name: 'Science'),
    BookCategory(id: 'romance', name: 'Romance'),
    BookCategory(id: 'history', name: 'History'),
    BookCategory(id: 'technology', name: 'Technology'),
    BookCategory(id: 'business', name: 'Business'),
  ];

  static const List<Author> authors = [
    Author(
      id: 'james-clear',
      name: 'James Clear',
      category: 'Non-Fiction',
      bio: 'A writer focused on habits, decision-making, and continuous improvement.',
    ),
    Author(
      id: 'morgan-housel',
      name: 'Morgan Housel',
      category: 'Non-Fiction',
      bio: 'Explores the psychology of money, investing, and financial behavior.',
    ),
    Author(
      id: 'cal-newport',
      name: 'Cal Newport',
      category: 'Non-Fiction',
      bio: 'Computer science professor and author on focused work and productivity.',
    ),
    Author(
      id: 'paulo-coelho',
      name: 'Paulo Coelho',
      category: 'Novelists',
      bio: 'Brazilian lyricist and novelist celebrated for inspiring allegorical stories.',
    ),
    Author(
      id: 'dan-brown',
      name: 'Dan Brown',
      category: 'Novelists',
      bio: 'Known for fast-paced mystery and thriller novels woven with history.',
    ),
    Author(
      id: 'alex-michaelides',
      name: 'Alex Michaelides',
      category: 'Novelists',
      bio: 'Bestselling author of psychological thrillers and screenplays.',
    ),
    Author(
      id: 'robert-kiyosaki',
      name: 'Robert Kiyosaki',
      category: 'Non-Fiction',
      bio: 'Entrepreneur and author focused on financial education.',
    ),
    Author(
      id: 'adam-grant',
      name: 'Adam Grant',
      category: 'Non-Fiction',
      bio: 'Organizational psychologist exploring motivation and rethinking ideas.',
    ),
    Author(
      id: 'eckhart-tolle',
      name: 'Eckhart Tolle',
      category: 'Non-Fiction',
      bio: 'Author writing on mindfulness, awareness, and living in the present.',
    ),
    Author(
      id: 'emily-rose',
      name: 'Emily Rose',
      category: 'Poets',
      bio: 'Contemporary poet and essayist exploring reading and self-reflection.',
    ),
    Author(
      id: 'david-miller',
      name: 'David Miller',
      category: 'Playwrights',
      bio: 'Playwright and technology writer crafting modern narratives.',
    ),
    Author(
      id: 'stephen-hawking',
      name: 'Stephen Hawking',
      category: 'Non-Fiction',
      bio: 'Theoretical physicist who brought cosmology to readers worldwide.',
    ),
  ];

  static List<CartItem> get cartItems => [
    CartItem(
      id: 'carrie-fisher',
      title: 'Carrie Fisher',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      price: 19.99,
      returnDate: DateTime.now().add(const Duration(days: 7)),
    ),
    CartItem(
      id: 'da-vinci-code',
      title: 'The Da Vinci Code',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      price: 39.99,
      returnDate: DateTime.now().add(const Duration(days: 14)),
    ),
  ];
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
  Future<List<Book>> getCatalogBooks() async => LibraryMockData.allBooks;

  @override
  Future<List<Book>> getSearchableBooks() async => LibraryMockData.allBooks;

  @override
  Future<List<BookCategory>> getCategories() async =>
      LibraryMockData.categories;

  @override
  Future<List<Author>> getAuthors() async => LibraryMockData.authors;

  @override
  Future<List<Book>> getBooksByAuthor(String authorName) async {
    final target = authorName.trim().toLowerCase();
    return LibraryMockData.allBooks
        .where((book) => (book.author ?? '').trim().toLowerCase() == target)
        .toList();
  }

  @override
  Future<List<CartItem>> getCartItems() async => LibraryMockData.cartItems;
}