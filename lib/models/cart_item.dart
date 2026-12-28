class CartItem {
  final String id;
  final String title;
  final String imageUrl;
  final double price;
  final DateTime returnDate;

  const CartItem({
    required this.id,
    required this.title,
    this.imageUrl = '',
    required this.price,
    required this.returnDate,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: (json['id'] ?? '').toString(),
      title: json['title'] as String? ?? '',
      imageUrl: (json['image_url'] ?? '') as String,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      returnDate: DateTime.parse(json['return_date'] as String),
    );
  }
}
