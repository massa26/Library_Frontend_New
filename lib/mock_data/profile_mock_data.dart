// lib/mock_data/profile_mock_data.dart
import 'package:frontend/models/address_model.dart';
import 'package:frontend/models/book_model.dart';
import 'package:frontend/models/order_model.dart';
import 'package:frontend/models/user_model.dart';
import 'package:frontend/services/order_service.dart';
import 'package:frontend/services/profile_service.dart';

class MockProfileService extends ProfileService {
  static Map<String, dynamic> _userJson = {
    'id': 1,
    'name': 'John Doe',
    'phone_number': '(+1) 234 567 890',
    'avatar_url': null,
  };

  static Map<String, dynamic> _addressJson = {
    'id': 1,
    'street_title': 'Utama Street No.20',
    'full_address': 'state Street No.15, New York 10001, United States',
    'label': 'Home',
  };

  static final _favoritesJson = [
    {
      'id': 1,
      'title': 'In in amet ultrices sit.',
      'cover_url': 'https://covers.openlibrary.org/b/id/8231856-M.jpg',
      'price': 19.99,
      'is_favorite': true,
    },
    {
      'id': 2,
      'title': 'Bibendum facilisis.',
      'cover_url': 'https://covers.openlibrary.org/b/id/10521270-M.jpg',
      'price': 27.12,
      'is_favorite': true,
    },
    {
      'id': 3,
      'title': 'Nulla et diam cras.',
      'cover_url': 'https://covers.openlibrary.org/b/id/12547191-M.jpg',
      'price': 13.52,
      'is_favorite': true,
    },
    {
      'id': 4,
      'title': 'Risus malesuada in.',
      'cover_url': 'https://covers.openlibrary.org/b/id/10909258-M.jpg',
      'price': 31.00,
      'is_favorite': true,
    },
  ];

  @override
  Future<UserModel> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return UserModel.fromJson(_userJson);
  }

  @override
  Future<UserModel> updateProfile({
    required String name,
    required String phoneNumber,
    String? avatarUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));
    _userJson = {
      ..._userJson,
      'name': name.trim(),
      'phone_number': phoneNumber.trim(),
      'avatar_url': avatarUrl,
    };
    return UserModel.fromJson(_userJson);
  }

  @override
  Future<AddressModel> getAddress() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return AddressModel.fromJson(_addressJson);
  }

  @override
  Future<AddressModel> saveAddress({
    required String streetTitle,
    required String fullAddress,
    required String label,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));
    _addressJson = {
      ..._addressJson,
      'street_title': streetTitle.trim(),
      'full_address': fullAddress.trim(),
      'label': label,
    };
    return AddressModel.fromJson(_addressJson);
  }

  @override
  Future<List<BookModel>> getFavorites() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _favoritesJson
        .map((e) => BookModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> removeFavorite(int bookId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _favoritesJson.removeWhere((item) => item['id'] == bookId);
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}

class MockOrderService extends OrderService {
  static final _ordersJson = [
    {
      'id': 101,
      'order_number': '#101',
      'cover_url': 'https://covers.openlibrary.org/b/id/8231856-M.jpg',
      'books_count': 2,
      'status': 'Preparing',
      'payment_status': 'Unpaid',
      'total_payment': 59.98,
      'items': [
        {
          'id': 1,
          'quantity': 1,
          'book_title': 'Carrie Fisher',
          'return_date': 'Dec 15, 2026',
          'price': 19.99,
        },
        {
          'id': 2,
          'quantity': 1,
          'book_title': 'The Da vinci Code',
          'return_date': 'Dec 18, 2026',
          'price': 39.99,
        },
      ],
    },
    {
      'id': 102,
      'order_number': '#102',
      'cover_url': 'https://covers.openlibrary.org/b/id/10521270-M.jpg',
      'books_count': 4,
      'status': 'Sent',
      'payment_status': 'Paid',
      'total_payment': 84.50,
      'items': [
        {
          'id': 3,
          'quantity': 2,
          'book_title': 'Bibendum facilisis.',
          'return_date': 'Dec 20, 2026',
          'price': 54.24,
        },
        {
          'id': 4,
          'quantity': 2,
          'book_title': 'Clean Architecture',
          'return_date': 'Dec 22, 2026',
          'price': 30.26,
        },
      ],
    },
    {
      'id': 103,
      'order_number': '#103',
      'cover_url': 'https://covers.openlibrary.org/b/id/12547191-M.jpg',
      'books_count': 6,
      'status': 'Received',
      'payment_status': 'Paid',
      'total_payment': 112.00,
      'items': [
        {
          'id': 5,
          'quantity': 3,
          'book_title': 'Nulla et diam cras.',
          'return_date': 'Dec 25, 2026',
          'price': 40.56,
        },
        {
          'id': 6,
          'quantity': 3,
          'book_title': 'Design Patterns',
          'return_date': 'Dec 28, 2026',
          'price': 71.44,
        },
      ],
    },
  ];

  @override
  Future<List<OrderModel>> getMyBorrowings() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _ordersJson
        .map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<OrderModel> updateOrderStatus({
    required int orderId,
    required String newStatus,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final int index = _ordersJson.indexWhere((o) => o['id'] == orderId);
    if (index == -1) throw Exception('Order not found');
    _ordersJson[index] = {
      ..._ordersJson[index],
      'status': newStatus,
    };
    return OrderModel.fromJson(Map<String, dynamic>.from(_ordersJson[index]));
  }

  @override
  Future<void> cancelOrder(int orderId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _ordersJson.removeWhere((o) => o['id'] == orderId);
  }
}