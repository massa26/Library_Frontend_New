// lib/models/book_model.dart
class BookModel {
  final int id;
  final String title;
  final String authorName;
  final String coverUrl;
  final double price;
  final bool isFavorite;

  const BookModel({
    required this.id,
    required this.title,
    this.authorName = '',
    required this.coverUrl,
    required this.price,
    this.isFavorite = true,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      authorName: json['author_name'] ?? json['authorName'] ?? '',
      coverUrl: json['cover_url'] ?? json['coverUrl'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      isFavorite: json['is_favorite'] ?? json['isFavorite'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author_name': authorName,
      'cover_url': coverUrl,
      'price': price,
      'is_favorite': isFavorite,
    };
  }
}