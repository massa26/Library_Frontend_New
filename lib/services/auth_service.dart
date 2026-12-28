// lib/services/auth_service.dart
import 'package:frontend/core/constants/api_constants.dart';
import 'package:frontend/models/user_model.dart';

class AuthService {
  Future<AuthResponseModel> register({
    required String name,
    required String phoneNumber,
    required String password,
  }) async {
    // TODO: HTTP POST to ApiConstants.register -> AuthResponseModel.fromJson(response)
    throw UnimplementedError('Connect ${ApiConstants.register} to Laravel API');
  }

  Future<AuthResponseModel> login({
    required String phoneNumber,
    required String password,
  }) async {
    // TODO: HTTP POST to ApiConstants.login -> AuthResponseModel.fromJson(response)
    throw UnimplementedError('Connect ${ApiConstants.login} to Laravel API');
  }
}
