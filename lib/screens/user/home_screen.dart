import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/flower_model.dart';
import 'package:myapp/services/cart_service.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:myapp/providers/tab_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService<Flower>>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de Flores')),
      body: StreamBuilder<List<Flower>>(
        stream: firestoreService.getStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final flowers = snapshot.data ?? [];
          return GridView.builder(
            padding: const EdgeInsets.all(10.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 0.7,
            ),
            itemCount: flowers.length,
            itemBuilder: (context, index) {
              final flower = flowers[index];
              return FlowerCard(flower: flower);
            },
          );
        },
      ),
    );
  }
}

class FlowerCard extends StatelessWidget {
  final Flower flower;

  const FlowerCard({super.key, required this.flower});

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context, listen: false);
    final tabProvider = Provider.of<TabProvider>(context, listen: false);
    final theme = Theme.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
              child: Image.network(
                flower.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(flower.name, style: theme.textTheme.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text('\$${flower.price.toStringAsFixed(2)}', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.primary)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: ElevatedButton(
              onPressed: () {
                cartService.addToCart(flower);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${flower.name} añadido al carrito'),
                    backgroundColor: theme.colorScheme.secondary,
                    action: SnackBarAction(
                      label: 'VER',
                      textColor: theme.colorScheme.onSecondary,
                      onPressed: () => tabProvider.setIndex(1),
                    ),
                  ),
                );
              },
              child: const Text('Añadir al carrito'),
            ),
          ),
        ],
      ),
    );
  }
}
