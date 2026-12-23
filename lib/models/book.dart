class Book {
  const Book({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.author,
    this.description,
    this.category,
    this.price,
    this.rating,
    this.pages,
    this.language,
    this.status,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json['id'].toString(),
    title: json['title'] as String? ?? '',
    imageUrl: json['image_url'] as String? ?? '',
    author: json['author'] as String?,
    description: json['description'] as String?,
    category: json['category'] as String?,
    price: (json['price'] as num?)?.toDouble(),
    rating: (json['rating'] as num?)?.toDouble(),
    pages: (json['pages'] as num?)?.toInt(),
    language: json['language'] as String?,
    status: json['status'] as String?,
  );

  final String id;
  final String title;
  final String imageUrl;
  final String? author;
  final String? description;
  final String? category;
  final double? price;
  final double? rating;
  final int? pages;
  final String? language;
  final String? status;

  /// Case-insensitive match on title or author. [query] must be lower-case.
  bool matches(String query) =>
      title.toLowerCase().contains(query) ||
      (author?.toLowerCase().contains(query) ?? false);
}
