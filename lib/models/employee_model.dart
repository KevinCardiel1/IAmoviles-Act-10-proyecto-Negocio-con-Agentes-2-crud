import 'package:cloud_firestore/cloud_firestore.dart';

class Employee {
  final String? id;
  final String name;
  final String position;
  final String rfc;
  final String schedule;
  final double salary;

  Employee({
    this.id,
    required this.name,
    required this.position,
    required this.rfc,
    required this.schedule,
    required this.salary,
  });

  factory Employee.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return Employee(
      id: snapshot.id,
      name: data['name'] ?? '',
      position: data['position'] ?? '',
      rfc: data['rfc'] ?? '',
      schedule: data['schedule'] ?? '',
      salary: (data['salary'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'position': position,
      'rfc': rfc,
      'schedule': schedule,
      'salary': salary,
    };
  }
}
