import 'package:cloud_firestore/cloud_firestore.dart';

class Employee {
  final String? id;
  final String nombre;
  final String puesto;
  final String rfc;
  final String horario;
  final double salario;

  Employee({
    this.id,
    required this.nombre,
    required this.puesto,
    required this.rfc,
    required this.horario,
    required this.salario,
  });

  factory Employee.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Employee(
      id: snapshot.id,
      nombre: data['nombre'] ?? '',
      puesto: data['puesto'] ?? '',
      rfc: data['rfc'] ?? '',
      horario: data['horario'] ?? '',
      salario: (data['salario'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'nombre': nombre,
      'puesto': puesto,
      'rfc': rfc,
      'horario': horario,
      'salario': salario,
    };
  }
}
