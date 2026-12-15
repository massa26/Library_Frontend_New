// lib/models/home_book_model.dart

class HomeBookModel {
  final int? id;
  final String title;
  final String author;
  final String imageUrl;
  final String? category;
  final double? rating;
  final double? price;
  final bool? isAvailable;

  const HomeBookModel({
    this.id,
    required this.title,
    required this.author,
    required this.imageUrl,
    this.category,
    this.rating,
    this.price,
    this.isAvailable,
  });

  factory HomeBookModel.fromJson(Map<String, dynamic> json) {
    return HomeBookModel(
      id: json['id'] as int?,
      title: json['title'] as String? ?? '',
      author: json['author'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      category: json['category'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      price: (json['price'] as num?)?.toDouble(),
      isAvailable: json['is_available'] as bool?,
    );
  }
}
