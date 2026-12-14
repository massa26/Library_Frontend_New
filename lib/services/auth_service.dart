// lib/services/auth_service.dart
import 'package:frontend/models/user_model.dart';

class AuthService {
  /// Sends a registration request to the Laravel REST API.
  Future<AuthResponseModel> register({
    required String name,
    required String phoneNumber,
    required String password,
  }) async {
    // TODO: Connect to ApiConstants.register via HTTP POST and parse AuthResponseModel.fromJson(responseBody)
    await Future.delayed(const Duration(milliseconds: 800));

    return AuthResponseModel(
      user: UserModel(
        name: name.trim(),
        phoneNumber: phoneNumber.trim(),
      ),
      message: 'Account created successfully',
    );
  }

  /// Sends a login request to the Laravel REST API.
  Future<AuthResponseModel> login({
    required String phoneNumber,
    required String password,
  }) async {
    // TODO: Connect to ApiConstants.login via HTTP POST and parse AuthResponseModel.fromJson(responseBody)
    await Future.delayed(const Duration(milliseconds: 800));

    return AuthResponseModel(
      user: UserModel(
        name: '',
        phoneNumber: phoneNumber.trim(),
      ),
      message: 'Logged in successfully',
    );
  }
}