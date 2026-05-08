import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/flower_model.dart';
import 'package:myapp/services/firestore_service.dart';

class FlowerManagementScreen extends StatelessWidget {
  const FlowerManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService<Flower>>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Flores')),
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
          return ListView.builder(
            itemCount: flowers.length,
            itemBuilder: (context, index) {
              final flower = flowers[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: ListTile(
                  title: Text(flower.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle:
                      Text('${flower.presentacion} - Stock: ${flower.stock}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () =>
                              _showFlowerForm(context, flower: flower)),
                      IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => firestoreService.delete(flower.id!)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFlowerForm(context),
        child: const Icon(Icons.add),
        tooltip: 'Añadir Flor',
      ),
    );
  }

  void _showFlowerForm(BuildContext context, {Flower? flower}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: _FlowerFormDialog(flower: flower),
      ),
    );
  }
}

class _FlowerFormDialog extends StatefulWidget {
  final Flower? flower;

  const _FlowerFormDialog({this.flower});

  @override
  State<_FlowerFormDialog> createState() => _FlowerFormDialogState();
}

class _FlowerFormDialogState extends State<_FlowerFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _nombre;
  late String _presentacion;
  late String _proveedor;
  late int _stock;
  late bool _esTemporada;

  @override
  void initState() {
    super.initState();
    _nombre = widget.flower?.nombre ?? '';
    _presentacion = widget.flower?.presentacion ?? '';
    _proveedor = widget.flower?.proveedor ?? '';
    _stock = widget.flower?.stock ?? 0;
    _esTemporada = widget.flower?.esTemporada ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService =
        Provider.of<FirestoreService<Flower>>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.flower == null ? 'Añadir Flor' : 'Editar Flor',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              TextFormField(
                initialValue: _nombre,
                decoration: const InputDecoration(
                    labelText: 'Nombre', border: OutlineInputBorder()),
                onSaved: (value) => _nombre = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Introduce un nombre' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _presentacion,
                decoration: const InputDecoration(
                    labelText: 'Presentación', border: OutlineInputBorder()),
                onSaved: (value) => _presentacion = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Introduce una presentación' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _proveedor,
                decoration: const InputDecoration(
                    labelText: 'Proveedor', border: OutlineInputBorder()),
                onSaved: (value) => _proveedor = value!,
                validator: (value) =>
                    value!.isEmpty ? 'Introduce un proveedor' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _stock.toString(),
                decoration: const InputDecoration(
                    labelText: 'Stock', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                onSaved: (value) => _stock = int.parse(value!),
                validator: (value) =>
                    value!.isEmpty ? 'Introduce un stock' : null,
              ),
              SwitchListTile(
                title: const Text('¿Es de temporada?'),
                value: _esTemporada,
                onChanged: (value) => setState(() => _esTemporada = value),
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
                        final flower = Flower(
                          id: widget.flower?.id,
                          nombre: _nombre,
                          presentacion: _presentacion,
                          proveedor: _proveedor,
                          stock: _stock,
                          esTemporada: _esTemporada,
                        );
                        if (widget.flower == null) {
                          firestoreService.add(flower);
                        } else {
                          firestoreService.update(flower.id!, flower);
                        }
                        Navigator.of(context).pop();
                      }
                    },
                    child: Text(widget.flower == null ? 'Añadir' : 'Guardar'),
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
