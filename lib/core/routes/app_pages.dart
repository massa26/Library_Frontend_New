import 'package:frontend/bindings/auth_binding.dart';
import 'package:frontend/bindings/borrowings_binding.dart';
import 'package:frontend/bindings/home_binding.dart';
import 'package:frontend/bindings/page_bindings.dart';
import 'package:frontend/bindings/profile_binding.dart';
import 'package:frontend/core/routes/app_routes.dart';
import 'package:frontend/views/alerts/alerts_page.dart';
import 'package:frontend/views/auth/congratulation_view.dart';
import 'package:frontend/views/auth/sign_in_view.dart';
import 'package:frontend/views/auth/sign_up_view.dart';
import 'package:frontend/views/auth/splash_view.dart';
import 'package:frontend/views/authors/authors_pages.dart';
import 'package:frontend/views/book_details/book_details_page.dart';
import 'package:frontend/views/borrowings/my_borrowings_view.dart';
import 'package:frontend/views/borrowings/order_details_view.dart';
import 'package:frontend/views/cart/cart_page.dart';
import 'package:frontend/views/categories/categories_page.dart';
import 'package:frontend/views/confirm_order/confirm_order_page.dart';
import 'package:frontend/views/home/home_page.dart';
import 'package:frontend/views/profile/address_view.dart';
import 'package:frontend/views/profile/favorites_view.dart';
import 'package:frontend/views/profile/my_account_view.dart';
import 'package:frontend/views/profile/profile_view.dart';
import 'package:frontend/views/search/search_page.dart';
import 'package:get/get.dart';

class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static final List<GetPage> routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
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
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(name: AppRoutes.bookDetails, page: () => const BookDetailsPage()),
    GetPage(
      name: AppRoutes.authors,
      page: () => const AuthorsPage(),
      binding: AuthorsBinding(),
    ),
    GetPage(
      name: AppRoutes.authorDetails,
      page: () => const AuthorDetailsPage(),
      binding: AuthorsBinding(),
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
    GetPage(
      name: AppRoutes.notifications,
      page: () => const AlertsPage(),
      binding: BorrowingsBinding(),
    ),
    GetPage(name: AppRoutes.cart, page: () => const CartPage()),
    GetPage(
      name: AppRoutes.confirmOrder,
      page: () => const ConfirmOrderPage(),
      binding: CheckoutBinding(),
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
