// lib/services/profile_service.dart
import 'package:frontend/core/constants/api_constants.dart';
import 'package:frontend/models/address_model.dart';
import 'package:frontend/models/book_model.dart';
import 'package:frontend/models/user_model.dart';

class ProfileService {
  Future<UserModel> getProfile() async {
    // TODO: HTTP GET to ApiConstants.profile -> UserModel.fromJson(response['data'])
    throw UnimplementedError('Connect ${ApiConstants.profile} to Laravel API');
  }

  Future<UserModel> updateProfile({
    required String name,
    required String phoneNumber,
    String? avatarUrl,
  }) async {
    // TODO: HTTP POST/PUT to ApiConstants.profile -> UserModel.fromJson(response['data'])
    throw UnimplementedError('Connect ${ApiConstants.profile} to Laravel API');
  }

  Future<AddressModel> getAddress() async {
    // TODO: HTTP GET to ApiConstants.addresses -> AddressModel.fromJson(response['data'])
    throw UnimplementedError('Connect ${ApiConstants.addresses} to Laravel API');
  }

  Future<AddressModel> saveAddress({
    required String streetTitle,
    required String fullAddress,
    required String label,
  }) async {
    // TODO: HTTP POST/PUT to ApiConstants.addresses -> AddressModel.fromJson(response['data'])
    throw UnimplementedError('Connect ${ApiConstants.addresses} to Laravel API');
  }

  Future<List<BookModel>> getFavorites() async {
    // TODO: HTTP GET to ApiConstants.favorites -> List<BookModel>
    throw UnimplementedError('Connect ${ApiConstants.favorites} to Laravel API');
  }

  Future<void> removeFavorite(int bookId) async {
    // TODO: HTTP DELETE to '${ApiConstants.favorites}/$bookId'
    throw UnimplementedError('Connect ${ApiConstants.favorites} to Laravel API');
  }

  Future<void> logout() async {
    // TODO: HTTP POST to ApiConstants.logout
    throw UnimplementedError('Connect ${ApiConstants.logout} to Laravel API');
  }
}