import 'package:proyecto_1/models/producto.dart';
import 'package:flutter/material.dart';

class ProductoDetailPage extends StatelessWidget {
  final Producto producto;

  const ProductoDetailPage({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pink[200],
        title: const Text('Detalle del producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.pink[700],
                      ),
                ),
                const SizedBox(height: 12),
                Text('Código: ${producto.codigo}'),
                const SizedBox(height: 8),
                Text('Color: ${producto.color}'),
                const SizedBox(height: 8),
                Text('Precio: ₡${producto.precio.toStringAsFixed(2)}'),
                const SizedBox(height: 8),
                Text('Descuento: ${producto.descuento.toStringAsFixed(2)}%'),
                const SizedBox(height: 16),
                const Text(
                  'Descripción',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(producto.descripcion),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
