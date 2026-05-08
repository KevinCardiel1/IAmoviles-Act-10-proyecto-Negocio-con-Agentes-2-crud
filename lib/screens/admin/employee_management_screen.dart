import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/employee_model.dart';
import 'package:myapp/services/firestore_service.dart';

class EmployeeManagementScreen extends StatelessWidget {
  const EmployeeManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService<Employee>>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Empleados')),
      body: StreamBuilder<List<Employee>>(
        stream: firestoreService.getStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final employees = snapshot.data ?? [];
          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final employee = employees[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: ListTile(
                  title: Text(employee.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${employee.puesto} - ${employee.horario}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () =>
                              _showEmployeeForm(context, employee: employee)),
                      IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () =>
                              firestoreService.delete(employee.id!)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showEmployeeForm(context),
        child: const Icon(Icons.add),
        tooltip: 'Añadir Empleado',
      ),
    );
  }

  void _showEmployeeForm(BuildContext context, {Employee? employee}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: _EmployeeFormDialog(employee: employee),
      ),
    );
  }
}

class _EmployeeFormDialog extends StatefulWidget {
  final Employee? employee;

  const _EmployeeFormDialog({this.employee});

  @override
  State<_EmployeeFormDialog> createState() => _EmployeeFormDialogState();
}

class _EmployeeFormDialogState extends State<_EmployeeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _nombre;
  late String _puesto;
  late String _rfc;
  late String _horario;
  late double _salario;

  @override
  void initState() {
    super.initState();
    _nombre = widget.employee?.nombre ?? '';
    _puesto = widget.employee?.puesto ?? '';
    _rfc = widget.employee?.rfc ?? '';
    _horario = widget.employee?.horario ?? '';
    _salario = widget.employee?.salario ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService =
        Provider.of<FirestoreService<Employee>>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  widget.employee == null
                      ? 'Añadir Empleado'
                      : 'Editar Empleado',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              TextFormField(
                initialValue: _nombre,
                decoration: const InputDecoration(
                    labelText: 'Nombre', border: OutlineInputBorder()),
                onSaved: (value) => _nombre = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, introduce un nombre' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _puesto,
                decoration: const InputDecoration(
                    labelText: 'Puesto', border: OutlineInputBorder()),
                onSaved: (value) => _puesto = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, introduce un puesto' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _rfc,
                decoration: const InputDecoration(
                    labelText: 'RFC', border: OutlineInputBorder()),
                onSaved: (value) => _rfc = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, introduce un RFC' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _horario,
                decoration: const InputDecoration(
                    labelText: 'Horario', border: OutlineInputBorder()),
                onSaved: (value) => _horario = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, introduce un horario' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _salario.toString(),
                decoration: const InputDecoration(
                    labelText: 'Salario', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                onSaved: (value) => _salario = double.parse(value!),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, introduce un salario' : null,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancelar')),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        final newEmployee = Employee(
                          id: widget.employee?.id,
                          nombre: _nombre,
                          puesto: _puesto,
                          rfc: _rfc,
                          horario: _horario,
                          salario: _salario,
                        );
                        if (widget.employee == null) {
                          firestoreService.add(newEmployee);
                        } else {
                          firestoreService.update(newEmployee.id!, newEmployee);
                        }
                        Navigator.of(context).pop();
                      }
                    },
                    child: Text(widget.employee == null ? 'Añadir' : 'Guardar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
