import 'package:frontend/core/constants/api_constants.dart';
import 'package:frontend/models/address_model.dart';
import 'package:frontend/models/book.dart';
import 'package:frontend/models/user_model.dart';

class ProfileService {
  Future<UserModel> getProfile() async {
    throw UnimplementedError('Connect ${ApiConstants.profile} to Laravel API');
  }

  Future<UserModel> updateProfile({
    required String name,
    required String phoneNumber,
    String? avatarUrl,
  }) async {
    throw UnimplementedError('Connect ${ApiConstants.profile} to Laravel API');
  }

  Future<AddressModel> getAddress() async {
    throw UnimplementedError('Connect ${ApiConstants.addresses} to Laravel API');
  }

  Future<AddressModel> saveAddress({
    required String streetTitle,
    required String fullAddress,
    required String label,
  }) async {
    throw UnimplementedError('Connect ${ApiConstants.addresses} to Laravel API');
  }

  Future<List<Book>> getFavorites() async {
    throw UnimplementedError('Connect ${ApiConstants.favorites} to Laravel API');
  }

  Future<void> addFavorite(Book book) async {
    throw UnimplementedError('Connect ${ApiConstants.favorites} to Laravel API');
  }

  Future<void> removeFavorite(String bookId) async {
    throw UnimplementedError('Connect ${ApiConstants.favorites} to Laravel API');
  }

  Future<void> logout() async {
    throw UnimplementedError('Connect ${ApiConstants.logout} to Laravel API');
  }
}