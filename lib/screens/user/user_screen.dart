import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/cart_item_model.dart';
import 'package:myapp/services/auth_service.dart';
import 'package:myapp/services/cart_service.dart';
import 'package:myapp/screens/user/home_screen.dart';
import 'package:myapp/providers/tab_provider.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabProvider = Provider.of<TabProvider>(context);

    const List<Widget> screens = [
      HomeScreen(),
      CartScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: tabProvider.selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        currentIndex: tabProvider.selectedIndex,
        onTap: (index) => tabProvider.setIndex(index),
      ),
    );
  }
}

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
                      return CartItemTile(cartItem: cartItem);
                    },
                  ),
                ),
                TotalPrice(total: cartService.totalPrice),
              ],
            ),
    );
  }
}

class CartItemTile extends StatelessWidget {
  final CartItem cartItem;

  const CartItemTile({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context, listen: false);
    final theme = Theme.of(context);

    return ListTile(
      leading: Image.network(cartItem.flower.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
      title: Text(cartItem.flower.name, style: theme.textTheme.titleMedium),
      subtitle: Text('\$${cartItem.flower.price.toStringAsFixed(2)}', style: theme.textTheme.bodySmall),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => cartService.removeFromCart(cartItem.flower)),
          Text(cartItem.quantity.toString(), style: theme.textTheme.titleMedium),
          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => cartService.addToCart(cartItem.flower)),
        ],
      ),
    );
  }
}

class TotalPrice extends StatelessWidget {
  final double total;

  const TotalPrice({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Total:', style: theme.textTheme.headlineSmall),
          Text('\$${total.toStringAsFixed(2)}', style: theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.primary)),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.user;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil de Usuario')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(user?.email ?? 'No disponible', style: theme.textTheme.titleLarge),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => authService.signOut(),
                icon: const Icon(Icons.logout),
                label: const Text('Cerrar Sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
