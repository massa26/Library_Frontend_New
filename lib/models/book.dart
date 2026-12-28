class Book {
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

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: (json['id'] ?? '').toString(),
      title: json['title'] as String? ?? '',
      imageUrl: (json['image_url'] ?? json['cover_url'] ?? '') as String,
      author: (json['author'] ?? json['author_name']) as String?,
      description: json['description'] as String?,
      category: json['category'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble(),
      pages: (json['pages'] as num?)?.toInt(),
      language: json['language'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageUrl,
      'author': author,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'pages': pages,
      'language': language,
      'status': status,
    };
  }

  bool matches(String query) {
    final lower = query.toLowerCase();
    return title.toLowerCase().contains(lower) ||
        (author?.toLowerCase().contains(lower) ?? false) ||
        (category?.toLowerCase().contains(lower) ?? false);
  }
}
