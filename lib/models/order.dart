import 'cart_item.dart';

class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double shippingCost;
  final double taxCost;
  final double discountCost;
  final double totalCost;
  final String status; // pending, processing, shipped, delivered, cancelled
  final String shippingAddress;
  final String paymentMethod;
  final DateTime orderDate;
  final DateTime? deliveryDate;
  final String trackingNumber;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.shippingCost,
    required this.taxCost,
    required this.discountCost,
    required this.totalCost,
    required this.status,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.orderDate,
    this.deliveryDate,
    required this.trackingNumber,
  });

  int get itemCount => items.length;

  Order copyWith({
    String? id,
    String? userId,
    List<CartItem>? items,
    double? shippingCost,
    double? taxCost,
    double? discountCost,
    double? totalCost,
    String? status,
    String? shippingAddress,
    String? paymentMethod,
    DateTime? orderDate,
    DateTime? deliveryDate,
    String? trackingNumber,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      shippingCost: shippingCost ?? this.shippingCost,
      taxCost: taxCost ?? this.taxCost,
      discountCost: discountCost ?? this.discountCost,
      totalCost: totalCost ?? this.totalCost,
      status: status ?? this.status,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderDate: orderDate ?? this.orderDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      trackingNumber: trackingNumber ?? this.trackingNumber,
    );
  }
}
