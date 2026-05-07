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
              return ListTile(
                leading: Image.network(flower.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                title: Text(flower.name),
                subtitle: Text('\$${flower.price.toStringAsFixed(2)}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _showFlowerForm(context, flower: flower)),
                    IconButton(icon: const Icon(Icons.delete), onPressed: () => firestoreService.delete(flower.id!)),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFlowerForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showFlowerForm(BuildContext context, {Flower? flower}) {
    showDialog(
      context: context,
      builder: (context) => _FlowerFormDialog(flower: flower),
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
  late String _name;
  late String _description;
  late double _price;
  late String _imageUrl;
  late int _stock;
  late String _provider;
  late String _presentation;
  late bool _isSeasonal;

  @override
  void initState() {
    super.initState();
    _name = widget.flower?.name ?? '';
    _description = widget.flower?.description ?? '';
    _price = widget.flower?.price ?? 0.0;
    _imageUrl = widget.flower?.imageUrl ?? '';
    _stock = widget.flower?.stock ?? 0;
    _provider = widget.flower?.provider ?? '';
    _presentation = widget.flower?.presentation ?? '';
    _isSeasonal = widget.flower?.isSeasonal ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService<Flower>>(context, listen: false);
    return AlertDialog(
      title: Text(widget.flower == null ? 'Añadir Flor' : 'Editar Flor'),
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
                validator: (value) => value!.isEmpty ? 'Introduce un nombre' : null,
              ),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Descripción'),
                onSaved: (value) => _description = value!,
                validator: (value) => value!.isEmpty ? 'Introduce una descripción' : null,
              ),
              TextFormField(
                initialValue: _price.toString(),
                decoration: const InputDecoration(labelText: 'Precio'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _price = double.parse(value!),
                validator: (value) => value!.isEmpty ? 'Introduce un precio' : null,
              ),
              TextFormField(
                initialValue: _imageUrl,
                decoration: const InputDecoration(labelText: 'URL de la Imagen'),
                onSaved: (value) => _imageUrl = value!,
                validator: (value) => value!.isEmpty ? 'Introduce una URL de imagen' : null,
              ),
              TextFormField(
                initialValue: _stock.toString(),
                decoration: const InputDecoration(labelText: 'Stock'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _stock = int.parse(value!),
                validator: (value) => value!.isEmpty ? 'Introduce un stock' : null,
              ),
              TextFormField(
                initialValue: _provider,
                decoration: const InputDecoration(labelText: 'Proveedor'),
                onSaved: (value) => _provider = value!,
                validator: (value) => value!.isEmpty ? 'Introduce un proveedor' : null,
              ),
              TextFormField(
                initialValue: _presentation,
                decoration: const InputDecoration(labelText: 'Presentación'),
                onSaved: (value) => _presentation = value!,
                validator: (value) => value!.isEmpty ? 'Introduce una presentación' : null,
              ),
              SwitchListTile(
                title: const Text('¿Es de temporada?'),
                value: _isSeasonal,
                onChanged: (value) => setState(() => _isSeasonal = value),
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
              final flower = Flower(
                id: widget.flower?.id,
                name: _name,
                description: _description,
                price: _price,
                imageUrl: _imageUrl,
                stock: _stock,
                provider: _provider,
                presentation: _presentation,
                isSeasonal: _isSeasonal,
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
    );
  }
}
