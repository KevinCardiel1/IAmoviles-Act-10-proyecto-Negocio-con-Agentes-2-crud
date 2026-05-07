import 'package:flutter/foundation.dart';
import 'package:myapp/models/cart_item_model.dart';
import 'package:myapp/models/flower_model.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  void addToCart(Flower flower) {
    try {
      final existingItem = _items.firstWhere((item) => item.flower.id == flower.id);
      existingItem.increment();
    } catch (e) {
      _items.add(CartItem(flower: flower));
    }
    notifyListeners();
  }

  void removeFromCart(Flower flower) {
    try {
      final existingItem = _items.firstWhere((item) => item.flower.id == flower.id);
      if (existingItem.quantity > 1) {
        existingItem.decrement();
      } else {
        _items.remove(existingItem);
      }
      notifyListeners();
    } catch (e) {
      // Flower not in cart, do nothing
    }
  }

  void removeItemFromCart(String flowerId) {
    _items.removeWhere((item) => item.flower.id == flowerId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
