import 'package:get/get.dart';

import 'app_routes.dart';

// Implemented screens
import '../../views/home/home_page.dart';
import '../../views/categories/categories_page.dart';
import '../../views/search/search_page.dart';
import '../../views/alerts/alerts_page.dart';
import '../../views/cart/cart_page.dart';
import '../../views/confirm_order/confirm_order_page.dart';

// Placeholder widget
import 'package:flutter/material.dart';

class AppPages {
  AppPages._();

  // Start from Home
  static const String initial = AppRoutes.home;

  static final List<GetPage> routes = [
    // Splash & Authentication
    GetPage(
      name: AppRoutes.splash,
      page: () => const _PlaceholderPage(title: 'Splash Screen'),
    ),
    GetPage(
      name: AppRoutes.signUp,
      page: () => const _PlaceholderPage(title: 'Sign Up'),
    ),
    GetPage(
      name: AppRoutes.signIn,
      page: () => const _PlaceholderPage(title: 'Sign In'),
    ),
    GetPage(
      name: AppRoutes.congratulation,
      page: () => const _PlaceholderPage(title: 'Congratulation'),
    ),

    // Main Navigation & Home
    GetPage(
      name: AppRoutes.mainLayout,
      page: () => const _PlaceholderPage(title: 'Main Layout'),
    ),
    GetPage(name: AppRoutes.home, page: () => const HomePage()),
    GetPage(
      name: AppRoutes.bookDetails,
      page: () => const _PlaceholderPage(title: 'Book Details'),
    ),
    GetPage(
      name: AppRoutes.authors,
      page: () => const _PlaceholderPage(title: 'Authors'),
    ),
    GetPage(
      name: AppRoutes.authorDetails,
      page: () => const _PlaceholderPage(title: 'Author Details'),
    ),

    // Categories, Search & Notifications
    GetPage(name: AppRoutes.categories, page: () => const CategoriesPage()),
    GetPage(name: AppRoutes.search, page: () => const SearchPage()),
    GetPage(name: AppRoutes.notifications, page: () => const AlertsPage()),

    // Cart & Orders
    GetPage(name: AppRoutes.cart, page: () => const CartPage()),
    GetPage(name: AppRoutes.confirmOrder, page: () => const ConfirmOrderPage()),
    GetPage(
      name: AppRoutes.myBorrowings,
      page: () => const _PlaceholderPage(title: 'My Borrowings'),
    ),
    GetPage(
      name: AppRoutes.orderDetails,
      page: () => const _PlaceholderPage(title: 'Order Details'),
    ),

    // Profile & Account
    GetPage(
      name: AppRoutes.profile,
      page: () => const _PlaceholderPage(title: 'Profile'),
    ),
    GetPage(
      name: AppRoutes.myAccount,
      page: () => const _PlaceholderPage(title: 'My Account'),
    ),
    GetPage(
      name: AppRoutes.address,
      page: () => const _PlaceholderPage(title: 'Address'),
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const _PlaceholderPage(title: 'Favorites'),
    ),
  ];
}

class _PlaceholderPage extends StatelessWidget {
  final String title;

  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          '$title\n(Coming Soon)',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
