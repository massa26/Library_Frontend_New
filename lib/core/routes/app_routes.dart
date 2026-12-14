// lib/core/routes/app_routes.dart
class AppRoutes {
  AppRoutes._();

  // 1. Onboarding / Splash
  static const String splash = '/splash';

  // 2. Authentication (Sign Up & Sign In)
  static const String signUp = '/sign-up';
  static const String signIn = '/sign-in';
  static const String congratulation = '/congratulation';
  // 3. Main Navigation & Home
  static const String mainLayout = '/main-layout'; // الشاشة الحاضنة للـ Bottom Navigation Bar
  static const String home = '/home';
  static const String bookDetails = '/book-details';
  static const String authors = '/authors';
  static const String authorDetails = '/author-details';

  // 4. Categories, Search & Notifications
  static const String categories = '/categories';
  static const String search = '/search';
  static const String notifications = '/notifications';

  // 5. Cart & Orders
  static const String cart = '/cart';
  static const String confirmOrder = '/confirm-order';
  static const String myBorrowings = '/my-borrowings';
  static const String orderDetails = '/order-details';

  // 6. Profile & Account
  static const String profile = '/profile';
  static const String myAccount = '/my-account';
  static const String address = '/address';
  static const String favorites = '/favorites';


}