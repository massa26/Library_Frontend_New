// lib/core/constants/api_constants.dart
class ApiConstants {
  ApiConstants._();

  // TODO: Replace with your actual Laravel server URL when backend integration starts
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // Auth Endpoints
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String logout = '$baseUrl/logout';
}