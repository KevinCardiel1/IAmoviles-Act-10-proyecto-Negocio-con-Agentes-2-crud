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
              return ListTile(
                title: Text(employee.name),
                subtitle: Text(employee.position),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _showEmployeeForm(context, employee: employee)),
                    IconButton(icon: const Icon(Icons.delete), onPressed: () => firestoreService.delete(employee.id!)),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showEmployeeForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showEmployeeForm(BuildContext context, {Employee? employee}) {
    showDialog(
      context: context,
      builder: (context) => _EmployeeFormDialog(employee: employee),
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
  late String _name;
  late String _position;
  late String _rfc;
  late String _schedule;
  late double _salary;

  @override
  void initState() {
    super.initState();
    _name = widget.employee?.name ?? '';
    _position = widget.employee?.position ?? '';
    _rfc = widget.employee?.rfc ?? '';
    _schedule = widget.employee?.schedule ?? '';
    _salary = widget.employee?.salary ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService<Employee>>(context, listen: false);
    return AlertDialog(
      title: Text(widget.employee == null ? 'Añadir Empleado' : 'Editar Empleado'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Nombre'),
                onSaved: (value) => _name = value!,
                validator: (value) => value!.isEmpty ? 'Por favor, introduce un nombre' : null,
              ),
              TextFormField(
                initialValue: _position,
                decoration: const InputDecoration(labelText: 'Puesto'),
                onSaved: (value) => _position = value!,
                validator: (value) => value!.isEmpty ? 'Por favor, introduce un puesto' : null,
              ),
              TextFormField(
                initialValue: _rfc,
                decoration: const InputDecoration(labelText: 'RFC'),
                onSaved: (value) => _rfc = value!,
                validator: (value) => value!.isEmpty ? 'Por favor, introduce un RFC' : null,
              ),
              TextFormField(
                initialValue: _schedule,
                decoration: const InputDecoration(labelText: 'Horario'),
                onSaved: (value) => _schedule = value!,
                validator: (value) => value!.isEmpty ? 'Por favor, introduce un horario' : null,
              ),
              TextFormField(
                initialValue: _salary.toString(),
                decoration: const InputDecoration(labelText: 'Salario'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _salary = double.parse(value!),
                validator: (value) => value!.isEmpty ? 'Por favor, introduce un salario' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              final newEmployee = Employee(
                id: widget.employee?.id, // Conserva el ID si se está editando
                name: _name,
                position: _position,
                rfc: _rfc,
                schedule: _schedule,
                salary: _salary,
              );
              if (widget.employee == null) {
                firestoreService.add(newEmployee);
              } else {
                // Asegúrate de que el método de actualización reciba el ID y el objeto
                firestoreService.update(newEmployee.id!, newEmployee);
              }
              Navigator.of(context).pop();
            }
          },
          child: Text(widget.employee == null ? 'Añadir' : 'Guardar'),
        ),
      ],
    );
  }
}
