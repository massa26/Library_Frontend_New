// lib/services/order_service.dart
import 'package:frontend/core/constants/api_constants.dart';
import 'package:frontend/models/order_model.dart';

class OrderService {
  Future<List<OrderModel>> getMyBorrowings() async {
    // TODO: HTTP GET to ApiConstants.borrowings -> List<OrderModel>
    throw UnimplementedError('Connect ${ApiConstants.borrowings} to Laravel API');
  }

  Future<OrderModel> updateOrderStatus({
    required int orderId,
    required String newStatus,
  }) async {
    // TODO: HTTP PATCH to '${ApiConstants.orders}/$orderId' -> OrderModel.fromJson(response['data'])
    throw UnimplementedError('Connect ${ApiConstants.orders} to Laravel API');
  }

  Future<void> cancelOrder(int orderId) async {
    // TODO: HTTP DELETE to '${ApiConstants.orders}/$orderId'
    throw UnimplementedError('Connect ${ApiConstants.orders} to Laravel API');
  }
}