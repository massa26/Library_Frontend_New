// lib/mock_data/auth_mock_data.dart
import 'package:frontend/models/user_model.dart';
import 'package:frontend/services/auth_service.dart';

class MockAuthService extends AuthService {
  @override
  Future<AuthResponseModel> register({
    required String name,
    required String phoneNumber,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return AuthResponseModel.fromJson({
      'token': 'mock_token_123',
      'user': {
        'id': 1,
        'name': name.trim(),
        'phone_number': phoneNumber.trim(),
        'avatar_url': null,
      },
    });
  }

  @override
  Future<AuthResponseModel> login({
    required String phoneNumber,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return AuthResponseModel.fromJson({
      'token': 'mock_token_123',
      'user': {
        'id': 1,
        'name': 'John Doe',
        'phone_number': phoneNumber.trim(),
        'avatar_url': null,
      },
    });
  }
}