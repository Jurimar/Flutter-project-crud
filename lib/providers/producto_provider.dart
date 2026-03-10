import 'package:flutter/material.dart';
import 'package:proyecto_1/models/producto.dart';
import 'package:proyecto_1/services/producto_service.dart';

class ProductoProvider extends ChangeNotifier {
  final ProductoService service = ProductoService();

  List<Producto> _productos = [];
  List<Producto> get productos => _productos;

  ProductoProvider() {
    cargarProductos();
  }

  Future<void> cargarProductos() async {
    _productos = await service.obtenerProductos();
    notifyListeners();
  }

  Future<void> agregarProducto(Producto producto) async {
    await service.insertarProducto(producto);
    await cargarProductos();
  }

  Future<void> eliminarProducto(int id) async {
    await service.eliminarProducto(id);
    await cargarProductos();
  }
}
