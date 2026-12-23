import '../models/address.dart';
import '../models/book.dart';
import '../models/book_category.dart';
import '../models/cart_item.dart';

/// Temporary data. Replaced by the API once a real service is implemented.
abstract final class LibraryMockData {
  static const List<Book> featured = [
    Book(
      id: 'great-adventure',
      title: 'The Great Adventure',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600',
      author: 'John Smith',
      description: 'Discover amazing stories and new adventures.',
    ),
    Book(
      id: 'art-of-reading',
      title: 'The Art of Reading',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=600',
      author: 'Emily Rose',
      description: 'Explore a world of knowledge and imagination.',
    ),
    Book(
      id: 'beyond-the-pages',
      title: 'Beyond the Pages',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=600',
      author: 'David Miller',
      description: 'Find your next favorite book today.',
    ),
  ];

  static const List<Book> recentlyAdded = [
    Book(
      id: 'atomic-habits',
      title: 'Atomic Habits',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'James Clear',
    ),
    Book(
      id: 'psychology-of-money',
      title: 'The Psychology',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Morgan Housel',
    ),
    Book(
      id: 'deep-work',
      title: 'Deep Work',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      author: 'Cal Newport',
    ),
    Book(
      id: 'alchemist',
      title: 'The Alchemist',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Paulo Coelho',
    ),
  ];

  static const List<Book> popular = [
    Book(
      id: 'silent-patient',
      title: 'The Silent Patient',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'Alex Michaelides',
    ),
    Book(
      id: 'rich-dad',
      title: 'Rich Dad Poor Dad',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Robert Kiyosaki',
    ),
    Book(
      id: 'think-again',
      title: 'Think Again',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      author: 'Adam Grant',
    ),
    Book(
      id: 'power-of-now',
      title: 'The Power of Now',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Eckhart Tolle',
    ),
  ];

  static const List<Book> catalog = [
    Book(
      id: 'da-vinci-code',
      title: 'The Da Vinci Code',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      price: 19.99,
      category: 'Novels',
    ),
    Book(
      id: 'carrie-fisher',
      title: 'Carrie Fisher',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      price: 27.12,
      category: 'Novels',
    ),
    Book(
      id: 'good-sister',
      title: 'The Good Sister',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      price: 22.50,
      category: 'Romance',
    ),
    Book(
      id: 'waiting',
      title: 'The Waiting',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      price: 27.12,
      category: 'Novels',
    ),
    Book(
      id: 'where-are-you',
      title: 'Where Are You',
      imageUrl:
          'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=500',
      price: 18.99,
      category: 'Self Love',
    ),
    Book(
      id: 'power-of-now',
      title: 'The Power of Now',
      imageUrl:
          'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=500',
      price: 21.50,
      category: 'Self Love',
    ),
    Book(
      id: 'brief-history',
      title: 'A Brief History',
      imageUrl:
          'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=500',
      price: 25.00,
      category: 'Science',
    ),
    Book(
      id: 'art-of-reading',
      title: 'The Art of Reading',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      price: 16.99,
      category: 'History',
    ),
    Book(
      id: 'think-again',
      title: 'Think Again',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      price: 20.00,
      category: 'Business',
    ),
    Book(
      id: 'new-technology',
      title: 'New Technology',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      price: 29.99,
      category: 'Technology',
    ),
  ];

  static const List<Book> searchable = [
    Book(
      id: 'da-vinci-code',
      title: 'The Da Vinci Code',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'Dan Brown',
    ),
    Book(
      id: 'carrie-fisher',
      title: 'Carrie Fisher',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Carrie Fisher',
    ),
    Book(
      id: 'good-sister',
      title: 'The Good Sister',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      author: 'Drusilla Campbell',
    ),
    Book(
      id: 'waiting',
      title: 'The Waiting',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      author: 'Michael Connelly',
    ),
    Book(
      id: 'atomic-habits',
      title: 'Atomic Habits',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      author: 'James Clear',
    ),
    Book(
      id: 'power-of-now',
      title: 'The Power of Now',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      author: 'Eckhart Tolle',
    ),
  ];

  static const List<BookCategory> homeCategories = [
    BookCategory(id: 'all', name: 'All'),
    BookCategory(id: 'fiction', name: 'Fiction'),
    BookCategory(id: 'science', name: 'Science'),
    BookCategory(id: 'history', name: 'History'),
    BookCategory(id: 'technology', name: 'Technology'),
    BookCategory(id: 'romance', name: 'Romance'),
  ];

  static const List<BookCategory> catalogCategories = [
    BookCategory(id: 'all', name: 'All'),
    BookCategory(id: 'novels', name: 'Novels'),
    BookCategory(id: 'self-love', name: 'Self Love'),
    BookCategory(id: 'science', name: 'Science'),
    BookCategory(id: 'romance', name: 'Romance'),
    BookCategory(id: 'history', name: 'History'),
    BookCategory(id: 'technology', name: 'Technology'),
    BookCategory(id: 'business', name: 'Business'),
  ];

  /// Shown when the details page is opened without a book.
  static const Book defaultBook = Book(
    id: 'atomic-habits',
    title: 'Atomic Habits',
    author: 'James Clear',
    imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600',
    description:
        'An easy and proven way to build good habits and break bad ones.',
    rating: 4.8,
    price: 19.99,
    category: 'Self Development',
    pages: 320,
    language: 'English',
    status: 'Available',
  );

  // DateTime has no const constructor, hence a getter.
  static List<CartItem> get cartItems => [
    CartItem(
      id: 'carrie-fisher',
      title: 'Carrie Fisher',
      price: 19.99,
      returnDate: DateTime(2026, 12, 23),
    ),
    CartItem(
      id: 'da-vinci-code',
      title: 'The Da Vinci Code',
      price: 39.99,
      returnDate: DateTime(2026, 12, 28),
    ),
  ];

  static const Address address = Address(
    title: 'Utama Street No.20',
    details: 'Dumbo Street No.20, Dumbo, New York 10001, United States',
  );
}
