// lib/core/routes/app_pages.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_routes.dart';
import 'package:frontend/bindings/auth_binding.dart';
import 'package:frontend/bindings/borrowings_binding.dart';
import 'package:frontend/bindings/profile_binding.dart';
import 'package:frontend/views/auth/congratulation_view.dart';
import 'package:frontend/views/auth/sign_in_view.dart';
import 'package:frontend/views/auth/sign_up_view.dart';
import 'package:frontend/views/auth/splash_view.dart';
import 'package:frontend/views/borrowings/my_borrowings_view.dart';
import 'package:frontend/views/borrowings/order_details_view.dart';
import 'package:frontend/views/profile/address_view.dart';
import 'package:frontend/views/profile/favorites_view.dart';
import 'package:frontend/views/profile/my_account_view.dart';
import 'package:frontend/views/profile/profile_view.dart';


class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static final List<GetPage> routes = [
// 1. Onboarding / Splash
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    // 2. Authentication (Sign Up & Sign In)
    GetPage(
      name: AppRoutes.signUp,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: AppRoutes.signIn,
      page: () => const SignInView(),
      binding: SignInBinding(),
    ),
    GetPage(
      name: AppRoutes.congratulation,
      page: () => const CongratulationView(),
      binding: CongratulationBinding(),
    ),
    // 3. Main Navigation & Home
    GetPage(
      name: AppRoutes.mainLayout,
      page: () => const _PlaceholderPage(title: 'Main Layout'),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const _PlaceholderPage(title: 'Home'),
    ),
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

    // 4. Categories, Search & Notifications
    GetPage(
      name: AppRoutes.categories,
      page: () => const _PlaceholderPage(title: 'Categories'),
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => const _PlaceholderPage(title: 'Search'),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const _PlaceholderPage(title: 'Notifications'),
    ),
// 5. Cart & Orders
    GetPage(
      name: AppRoutes.cart,
      page: () => const _PlaceholderPage(title: 'My Cart'),
    ),
    GetPage(
      name: AppRoutes.confirmOrder,
      page: () => const _PlaceholderPage(title: 'Confirm Order'),
    ),
    GetPage(
      name: AppRoutes.myBorrowings,
      page: () => const MyBorrowingsView(),
      binding: BorrowingsBinding(),
    ),
    GetPage(
      name: AppRoutes.orderDetails,
      page: () => const OrderDetailsView(),
      binding: OrderDetailsBinding(),
    ),

    // 6. Profile & Account
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.myAccount,
      page: () => const MyAccountView(),
      binding: MyAccountBinding(),
    ),
    GetPage(
      name: AppRoutes.address,
      page: () => const AddressView(),
      binding: AddressBinding(),
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const FavoritesView(),
      binding: FavoritesBinding(),
    ),


  ];
}

/// شاشة مؤقتة لأي مسار لسا ما انبنت شاشته الحقيقية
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
