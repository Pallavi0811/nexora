import '../models/order_model.dart';
import 'demo_data_service.dart';

class OrderService {
  static final List<OrderModel> _orders = List.from(DemoDataService.orders);

  static List<OrderModel> getAllOrders() => List.unmodifiable(_orders);

  static List<OrderModel> getOrdersByStatus(OrderStatus status) =>
      _orders.where((o) => o.status == status).toList();

  static Future<OrderModel> updateOrderStatus(String orderId, OrderStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final updated = _orders[index].copyWith(status: newStatus);
      _orders[index] = updated;
      return updated;
    }
    throw Exception('Order not found');
  }
}
