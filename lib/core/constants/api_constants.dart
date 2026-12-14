// lib/core/constants/api_constants.dart
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // Auth Endpoints
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String logout = '$baseUrl/logout';

  // Profile & Account Endpoints
  static const String profile = '$baseUrl/profile';
  static const String addresses = '$baseUrl/addresses';
  static const String favorites = '$baseUrl/favorites';

  // Borrowings & Orders Endpoints
  static const String borrowings = '$baseUrl/borrowings';
  static const String orders = '$baseUrl/orders';
}