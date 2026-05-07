import 'package:cloud_firestore/cloud_firestore.dart';

class Flower {
  final String? id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int stock;
  final String provider;
  final String presentation;
  final bool isSeasonal;

  Flower({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.stock,
    required this.provider,
    required this.presentation,
    required this.isSeasonal,
  });

  factory Flower.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Flower(
      id: snapshot.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: data['imageUrl'] ?? '',
      stock: (data['stock'] as num?)?.toInt() ?? 0,
      provider: data['provider'] ?? '',
      presentation: data['presentation'] ?? '',
      isSeasonal: data['isSeasonal'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'stock': stock,
      'provider': provider,
      'presentation': presentation,
      'isSeasonal': isSeasonal,
    };
  }
}
