class CartItem {
  const CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.returnDate,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    id: json['id'].toString(),
    title: json['title'] as String? ?? '',
    price: (json['price'] as num?)?.toDouble() ?? 0,
    returnDate: DateTime.parse(json['return_date'] as String),
  );

  final String id;
  final String title;
  final double price;
  final DateTime returnDate;
}
