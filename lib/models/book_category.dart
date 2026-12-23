class BookCategory {
  const BookCategory({required this.id, required this.name});

  factory BookCategory.fromJson(Map<String, dynamic> json) => BookCategory(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
  );

  final String id;
  final String name;
}
