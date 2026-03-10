import 'package:proyecto_1/database/producto_database.dart';
import 'package:proyecto_1/models/producto.dart';

class ProductoService {
  final ProductoDatabase persistence = ProductoDatabase.instance;

  Future<List<Producto>> obtenerProductos() async {
    final db = await persistence.database;

    final result = await db.query(
      'productos',
      orderBy: 'id DESC',
    );

    return result.map((map) => Producto.fromMap(map)).toList();
  }

  Future<int> insertarProducto(Producto producto) async {
    final db = await persistence.database;
    return await db.insert('productos', producto.toMap());
  }

  Future<Producto?> obtenerProductoPorId(int id) async {
    final db = await persistence.database;

    final result = await db.query(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return Producto.fromMap(result.first);
    }
    return null;
  }

  Future<int> eliminarProducto(int id) async {
    final db = await persistence.database;

    return await db.delete(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> actualizarProducto(Producto producto) async {
    final db = await persistence.database;

    return await db.update(
      'productos',
      producto.toMap(),
      where: 'id = ?',
      whereArgs: [producto.id],
    );
  }
}
