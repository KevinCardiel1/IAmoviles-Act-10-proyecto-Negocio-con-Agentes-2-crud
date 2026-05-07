import 'package:myapp/models/flower_model.dart';

class CartItem {
  final Flower flower;
  int quantity;

  CartItem({required this.flower, this.quantity = 1});

  double get totalPrice => flower.price * quantity;

  void increment() {
    quantity++;
  }

  void decrement() {
    if (quantity > 0) {
      quantity--;
    }
  }
}
