import '../models/cart_item.dart';
import '../models/order.dart';
import 'order_service.dart';

/// Singleton service to manage cart items
class CartService {
  static final CartService instance = CartService._internal();
  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void addItem(CartItem item) {
    final index = _items.indexWhere(
      (cartItem) =>
          cartItem.product.id == item.product.id &&
          cartItem.selectedSize == item.selectedSize &&
          cartItem.selectedColor == item.selectedColor,
    );

    if (index != -1) {
      final existingItem = _items[index];
      _items[index] = existingItem.copyWith(
        quantity: existingItem.quantity + item.quantity,
      );
    } else {
      _items.add(item);
    }
  }

  void updateQuantityById(String id, int quantity) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      if (quantity < 1)
        removeItemById(id);
      else
        _items[index] = _items[index].copyWith(quantity: quantity);
    }
  }

  void removeItemById(String id) => _items.removeWhere((item) => item.id == id);

  void clear() => _items.clear();

  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);
  bool get isEmpty => _items.isEmpty;

  /// ✅ Create order and add to OrderService
  Order createOrder({
    required String userId,
    required String shippingAddress,
    required String paymentMethod,
    double shippingCost = 0,
  }) {
    if (_items.isEmpty) throw Exception('Cart is empty.');

    final newOrder = Order(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      items: List<CartItem>.from(_items),
      shippingCost: shippingCost,
      taxCost: 0,
      discountCost: 0,
      totalCost: totalPrice + shippingCost,
      status: 'pending',
      shippingAddress: shippingAddress,
      paymentMethod: paymentMethod,
      orderDate: DateTime.now(),
      deliveryDate: DateTime.now().add(const Duration(days: 5)),
      trackingNumber: 'TRK${DateTime.now().millisecondsSinceEpoch}',
    );

    OrderService.instance.addOrder(newOrder); // Add to orders
    clear(); // Clear cart

    return newOrder;
  }

  void clearCart() {}
}
