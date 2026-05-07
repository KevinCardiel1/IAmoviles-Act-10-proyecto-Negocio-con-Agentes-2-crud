import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/cart_item_model.dart';
import 'package:myapp/services/cart_service.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Carrito de Compras')),
      body: cartService.items.isEmpty
          ? const Center(child: Text('Tu carrito está vacío'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartService.items.length,
                    itemBuilder: (context, index) {
                      final cartItem = cartService.items[index];
                      return _buildCartItemTile(context, cartItem);
                    },
                  ),
                ),
                _buildTotalPrice(context, cartService),
              ],
            ),
    );
  }

  Widget _buildCartItemTile(BuildContext context, CartItem cartItem) {
    final cartService = Provider.of<CartService>(context, listen: false);

    return ListTile(
      leading: Image.network(cartItem.flower.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
      title: Text(cartItem.flower.name),
      subtitle: Text('\$${cartItem.flower.price.toStringAsFixed(2)}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.remove), onPressed: () => cartService.removeFromCart(cartItem.flower)),
          Text(cartItem.quantity.toString()),
          IconButton(icon: const Icon(Icons.add), onPressed: () => cartService.addToCart(cartItem.flower)),
          IconButton(icon: const Icon(Icons.delete), onPressed: () => cartService.removeItemFromCart(cartItem.flower.id!)),
        ],
      ),
    );
  }

  Widget _buildTotalPrice(BuildContext context, CartService cartService) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Total:', style: Theme.of(context).textTheme.headlineSmall),
          Text('\$${cartService.totalPrice.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}
