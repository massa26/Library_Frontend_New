// lib/models/address_model.dart
class AddressModel {
  final int id;
  final String streetTitle;
  final String fullAddress;
  final String label; // 'Home', 'Offices', 'Other'

  const AddressModel({
    required this.id,
    required this.streetTitle,
    required this.fullAddress,
    required this.label,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] ?? 0,
      streetTitle: json['street_title'] ?? json['streetTitle'] ?? '',
      fullAddress: json['full_address'] ?? json['fullAddress'] ?? '',
      label: json['label'] ?? 'Home',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'street_title': streetTitle,
      'full_address': fullAddress,
      'label': label,
    };
  }

  AddressModel copyWith({
    int? id,
    String? streetTitle,
    String? fullAddress,
    String? label,
  }) {
    return AddressModel(
      id: id ?? this.id,
      streetTitle: streetTitle ?? this.streetTitle,
      fullAddress: fullAddress ?? this.fullAddress,
      label: label ?? this.label,
    );
  }
}
