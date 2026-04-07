import 'product.dart';

class CartItem {
  final String id;
  final Product product;
  int quantity;
  final String? selectedSize;
  final String? selectedColor;
  final String? selectedImage; // <-- add this

  CartItem({
    required this.id,
    required this.product,
    this.quantity = 1,
    this.selectedSize,
    this.selectedColor,
    this.selectedImage, // <-- add this
  });

  double get totalPrice => product.price * quantity;

  CartItem copyWith({
    String? id,
    Product? product,
    int? quantity,
    String? selectedSize,
    String? selectedColor,
    String? selectedImage, // <-- add this
  }) {
    return CartItem(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedImage: selectedImage ?? this.selectedImage, // <-- add this
    );
  }
}
