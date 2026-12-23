class Address {
  const Address({required this.title, required this.details});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    title: json['title'] as String? ?? '',
    details: json['details'] as String? ?? '',
  );

  final String title;
  final String details;
}
