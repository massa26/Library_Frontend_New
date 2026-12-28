class OrderItemModel {
  final int id;
  final String bookId;
  final int quantity;
  final String bookTitle;
  final String returnDate;
  final double price;

  const OrderItemModel({
    required this.id,
    this.bookId = '',
    required this.quantity,
    required this.bookTitle,
    required this.returnDate,
    required this.price,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'] ?? 0,
      bookId: (json['book_id'] ?? json['bookId'] ?? '').toString(),
      quantity: json['quantity'] ?? 1,
      bookTitle: json['book_title'] ?? json['bookTitle'] ?? '',
      returnDate: json['return_date'] ?? json['returnDate'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'book_id': bookId,
      'quantity': quantity,
      'book_title': bookTitle,
      'return_date': returnDate,
      'price': price,
    };
  }
}

class OrderModel {
  final int id;
  final String orderNumber;
  final String coverUrl;
  final int booksCount;
  final String status;
  final String paymentStatus;
  final String address;
  final List<OrderItemModel> items;
  final double totalPayment;

  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.coverUrl,
    required this.booksCount,
    required this.status,
    required this.paymentStatus,
    this.address = '',
    required this.items,
    required this.totalPayment,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> rawItems = json['items'] ?? [];
    return OrderModel(
      id: json['id'] ?? 0,
      orderNumber: json['order_number'] ?? json['orderNumber'] ?? '#000',
      coverUrl: json['cover_url'] ?? json['coverUrl'] ?? '',
      booksCount: json['books_count'] ?? json['booksCount'] ?? rawItems.length,
      status: json['status'] ?? 'Preparing',
      paymentStatus:
          json['payment_status'] ?? json['paymentStatus'] ?? 'Unpaid',
      address: json['address'] ?? '',
      items: rawItems.map((e) => OrderItemModel.fromJson(e)).toList(),
      totalPayment:
          ((json['total_payment'] ?? json['totalPayment']) as num?)
              ?.toDouble() ??
          0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_number': orderNumber,
      'cover_url': coverUrl,
      'books_count': booksCount,
      'status': status,
      'payment_status': paymentStatus,
      'address': address,
      'items': items.map((e) => e.toJson()).toList(),
      'total_payment': totalPayment,
    };
  }

  OrderModel copyWith({
    int? id,
    String? orderNumber,
    String? coverUrl,
    int? booksCount,
    String? status,
    String? paymentStatus,
    String? address,
    List<OrderItemModel>? items,
    double? totalPayment,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      coverUrl: coverUrl ?? this.coverUrl,
      booksCount: booksCount ?? this.booksCount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      address: address ?? this.address,
      items: items ?? this.items,
      totalPayment: totalPayment ?? this.totalPayment,
    );
  }
}
