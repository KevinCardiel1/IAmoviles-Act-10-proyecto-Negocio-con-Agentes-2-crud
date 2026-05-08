import 'package:cloud_firestore/cloud_firestore.dart';

class Flower {
  final String? id;
  final String nombre;
  final String presentacion;
  final String proveedor;
  final int stock;
  final bool esTemporada;

  Flower({
    this.id,
    required this.nombre,
    required this.presentacion,
    required this.proveedor,
    required this.stock,
    required this.esTemporada,
  });

  factory Flower.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Flower(
      id: snapshot.id,
      nombre: data['nombre'] ?? '',
      presentacion: data['presentacion'] ?? '',
      proveedor: data['proveedor'] ?? '',
      stock: (data['stock'] as num?)?.toInt() ?? 0,
      esTemporada: data['esTemporada'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'nombre': nombre,
      'presentacion': presentacion,
      'proveedor': proveedor,
      'stock': stock,
      'esTemporada': esTemporada,
    };
  }
}
