import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Product> _favorites = [];

  List<Product> get favorites => _favorites;

  int get count => _favorites.length;

  bool isFavorite(Product product) {
    return _favorites.any((p) => p.id == product.id);
  }

  void toggleFavorite(Product product) {
    final index = _favorites.indexWhere((p) => p.id == product.id);

    if (index != -1) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(product);
    }

    notifyListeners();
  }
}
