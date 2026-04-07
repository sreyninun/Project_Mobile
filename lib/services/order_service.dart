import '../models/order.dart';

class OrderService {
  OrderService._private();
  static final OrderService instance = OrderService._private();

  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.add(order);
  }
}
