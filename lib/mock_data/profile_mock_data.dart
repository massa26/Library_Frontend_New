import 'package:frontend/core/utils/formatters.dart';
import 'package:frontend/mock_data/library_mock_data.dart';
import 'package:frontend/models/address_model.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/models/user_model.dart';
import 'package:frontend/services/order_service.dart';
import 'package:frontend/services/profile_service.dart';

class MockProfileService extends ProfileService {
  static UserModel _user = const UserModel(
    id: 1,
    name: 'John Doe',
    phoneNumber: '(+1) 234 567 890',
    avatarUrl: null,
  );

  static String get currentUserName => _user.name;

  static void setCurrentUser({String? name, required String phoneNumber}) {
    _user = _user.copyWith(
      name: (name != null && name.trim().isNotEmpty) ? name.trim() : _user.name,
      phoneNumber: phoneNumber.trim(),
    );
  }

  static AddressModel _address = const AddressModel(
    id: 1,
    streetTitle: 'Utama Street No.20',
    fullAddress: 'State Street No.15, New York 10001, United States',
    label: 'Home',
  );

  static final List<Book> _favorites = [
    const Book(
      id: 'da-vinci-code',
      title: 'The Da Vinci Code',
      author: 'Dan Brown',
      category: 'Novels',
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      description: 'A fast-paced mystery woven through art, history, and hidden symbols.',
      price: 19.99,
      rating: 4.7,
    ),
    const Book(
      id: 'atomic-habits',
      title: 'Atomic Habits',
      author: 'James Clear',
      category: 'Self Love',
      imageUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      description:
          'An easy and proven way to build good habits and break bad ones.',
      price: 19.99,
      rating: 4.9,
    ),
    const Book(
      id: 'alchemist',
      title: 'The Alchemist',
      author: 'Paulo Coelho',
      category: 'Novels',
      imageUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      description:
          'A fable about following your dreams and listening to your heart.',
      price: 14.99,
      rating: 4.8,
    ),
    const Book(
      id: 'deep-work',
      title: 'Deep Work',
      author: 'Cal Newport',
      category: 'Business',
      imageUrl:
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
      description: 'Rules for focused success and meaningful productivity in a distracted world.',
      price: 21.00,
      rating: 4.7,
    ),
  ];

  @override
  Future<UserModel> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _user;
  }

  @override
  Future<UserModel> updateProfile({
    required String name,
    required String phoneNumber,
    String? avatarUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));
    _user = _user.copyWith(
      name: name.trim(),
      phoneNumber: phoneNumber.trim(),
      avatarUrl: avatarUrl,
      clearAvatar: avatarUrl == null,
    );
    return _user;
  }

  @override
  Future<AddressModel> getAddress() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _address;
  }

  @override
  Future<AddressModel> saveAddress({
    required String streetTitle,
    required String fullAddress,
    required String label,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));
    _address = _address.copyWith(
      streetTitle: streetTitle.trim(),
      fullAddress: fullAddress.trim(),
      label: label,
    );
    return _address;
  }

  @override
  Future<List<Book>> getFavorites() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<Book>.from(_favorites);
  }

  @override
  Future<void> addFavorite(Book book) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final exists = _favorites.any((item) => item.id == book.id);
    if (!exists) {
      _favorites.insert(0, book);
    }
  }

  @override
  Future<void> removeFavorite(String bookId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _favorites.removeWhere((item) => item.id == bookId);
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}

class MockOrderService extends OrderService {
  static int _nextOrderId = 104;

  static final List<OrderModel> _orders = [
    OrderModel(
      id: 101,
      orderNumber: '#101',
      coverUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
      booksCount: 2,
      status: 'Preparing',
      paymentStatus: 'Unpaid',
      totalPayment: 59.98,
      items: [
        OrderItemModel(
          id: 1,
          bookId: 'carrie-fisher',
          quantity: 1,
          bookTitle: 'Carrie Fisher',
          returnDate: formatDate(DateTime.now().add(const Duration(days: 1))),
          price: 19.99,
        ),
        OrderItemModel(
          id: 2,
          bookId: 'da-vinci-code',
          quantity: 1,
          bookTitle: 'The Da Vinci Code',
          returnDate: formatDate(DateTime.now().add(const Duration(days: 3))),
          price: 39.99,
        ),
      ],
    ),
    OrderModel(
      id: 102,
      orderNumber: '#102',
      coverUrl:
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
      booksCount: 4,
      status: 'Sent',
      paymentStatus: 'Paid',
      totalPayment: 84.50,
      items: [
        OrderItemModel(
          id: 3,
          bookId: 'atomic-habits',
          quantity: 2,
          bookTitle: 'Atomic Habits',
          returnDate: formatDate(DateTime.now().add(const Duration(days: 5))),
          price: 54.24,
        ),
        OrderItemModel(
          id: 4,
          bookId: 'deep-work',
          quantity: 2,
          bookTitle: 'Clean Architecture',
          returnDate: formatDate(DateTime.now().add(const Duration(days: 7))),
          price: 30.26,
        ),
      ],
    ),
    OrderModel(
      id: 103,
      orderNumber: '#103',
      coverUrl:
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
      booksCount: 6,
      status: 'Received',
      paymentStatus: 'Paid',
      totalPayment: 112.00,
      items: [
        OrderItemModel(
          id: 5,
          bookId: 'alchemist',
          quantity: 3,
          bookTitle: 'The Alchemist',
          returnDate: formatDate(DateTime.now().add(const Duration(days: 10))),
          price: 40.56,
        ),
        OrderItemModel(
          id: 6,
          bookId: 'new-technology',
          quantity: 3,
          bookTitle: 'Design Patterns',
          returnDate: formatDate(DateTime.now().add(const Duration(days: 14))),
          price: 71.44,
        ),
      ],
    ),
  ];

  @override
  Future<List<OrderModel>> getMyBorrowings() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<OrderModel>.from(_orders);
  }

  @override
  Future<OrderModel> createOrder({
    required List<OrderItemModel> items,
    required double totalPayment,
    required String paymentMethod,
    required AddressModel address,
    String coverUrl = '',
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final int newId = _nextOrderId++;
    final int booksCount = items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );
    final String paymentStatus = paymentMethod == 'Library Wallet'
        ? 'Paid'
        : 'Unpaid';

    String resolvedCover = coverUrl;
    if (resolvedCover.isEmpty && items.isNotEmpty) {
      final firstTitle = items.first.bookTitle.toLowerCase();
      for (final book in LibraryMockData.allBooks) {
        if (book.title.toLowerCase() == firstTitle) {
          resolvedCover = book.imageUrl;
          break;
        }
      }
    }

    final newOrder = OrderModel(
      id: newId,
      orderNumber: '#$newId',
      coverUrl: resolvedCover,
      booksCount: booksCount,
      status: 'Preparing',
      paymentStatus: paymentStatus,
      address: '${address.streetTitle}, ${address.fullAddress}',
      items: items,
      totalPayment: totalPayment,
    );

    _orders.insert(0, newOrder);
    return newOrder;
  }

  @override
  Future<OrderModel> updateOrderStatus({
    required int orderId,
    required String newStatus,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final int index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) throw Exception('Order not found');
    final updated = _orders[index].copyWith(status: newStatus);
    _orders[index] = updated;
    return updated;
  }

  @override
  Future<void> cancelOrder(int orderId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _orders.removeWhere((o) => o.id == orderId);
  }
}
