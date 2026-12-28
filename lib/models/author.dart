class Author {
  final String id;
  final String name;
  final String category;
  final String bio;
  final double rating;

  const Author({
    required this.id,
    required this.name,
    required this.category,
    required this.bio,
    this.rating = 4.8,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: (json['id'] ?? '').toString(),
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
    );
  }
}
