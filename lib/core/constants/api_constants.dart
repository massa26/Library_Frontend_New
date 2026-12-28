class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://10.0.2.2:8000/api';

  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String logout = '$baseUrl/logout';

  static const String books = '$baseUrl/books';
  static const String categories = '$baseUrl/categories';
  static const String authors = '$baseUrl/authors';
  static const String cart = '$baseUrl/cart';

  static const String profile = '$baseUrl/profile';
  static const String addresses = '$baseUrl/addresses';
  static const String favorites = '$baseUrl/favorites';

  static const String borrowings = '$baseUrl/borrowings';
  static const String orders = '$baseUrl/orders';
}
