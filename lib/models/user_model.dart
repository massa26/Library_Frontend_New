// lib/models/user_model.dart
class UserModel {
  final int? id;
  final String name;
  final String phoneNumber;
  final String? avatarUrl;

  const UserModel({
    this.id,
    required this.name,
    required this.phoneNumber,
    this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      name: (json['name'] ?? '') as String,
      phoneNumber: (json['phone_number'] ?? json['phone'] ?? '') as String,
      avatarUrl: json['avatar_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'phone_number': phoneNumber,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
    };
  }
}

class AuthResponseModel {
  final UserModel user;
  final String? token;
  final String? message;

  const AuthResponseModel({
    required this.user,
    this.token,
    this.message,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      user: UserModel.fromJson((json['user'] ?? <String, dynamic>{}) as Map<String, dynamic>),
      token: json['token'] as String?,
      message: json['message'] as String?,
    );
  }
}