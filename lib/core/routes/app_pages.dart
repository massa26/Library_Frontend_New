import 'package:get/get.dart';

import '../../bindings/home_binding.dart';
import '../../bindings/page_bindings.dart';
import '../../views/alerts/alerts_page.dart';
import '../../views/book_details/book_details_page.dart';
import '../../views/cart/cart_page.dart';
import '../../views/categories/categories_page.dart';
import '../../views/auth/auth_pages.dart';
import '../../views/authors/authors_pages.dart';
import '../../views/borrowings/borrowing_pages.dart';
import '../../views/confirm_order/confirm_order_page.dart';
import '../../views/home/home_page.dart';
import '../../views/search/search_page.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();
  static const String initial = AppRoutes.home;

  static final List<GetPage> routes = [
    GetPage(name: AppRoutes.splash, page: () => const AuthPage(signUp: false)),
    GetPage(name: AppRoutes.signUp, page: () => const AuthPage(signUp: true)),
    GetPage(name: AppRoutes.signIn, page: () => const AuthPage(signUp: false)),
    GetPage(
      name: AppRoutes.congratulation,
      page: () => const CongratulationPage(),
    ),
    GetPage(name: AppRoutes.mainLayout, page: () => const HomePage()),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(name: AppRoutes.bookDetails, page: () => const BookDetailsPage()),
    GetPage(name: AppRoutes.authors, page: () => const AuthorsPage()),
    GetPage(
      name: AppRoutes.authorDetails,
      page: () => const AuthorDetailsPage(),
    ),
    GetPage(
      name: AppRoutes.categories,
      page: () => const CategoriesPage(),
      binding: CategoriesBinding(),
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => const SearchPage(),
      binding: SearchBinding(),
    ),
    GetPage(name: AppRoutes.notifications, page: () => const AlertsPage()),
    GetPage(name: AppRoutes.cart, page: () => const CartPage()),
    GetPage(
      name: AppRoutes.confirmOrder,
      page: () => const ConfirmOrderPage(),
      binding: CheckoutBinding(),
    ),
    GetPage(name: AppRoutes.myBorrowings, page: () => const MyBorrowingsPage()),
    GetPage(name: AppRoutes.orderDetails, page: () => const OrderDetailsPage()),
  ];
}
