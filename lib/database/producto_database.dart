import 'package:sqflite/sqflite.dart';
import 'package:proyecto_1/models/producto.dart';

class ProductoDatabase {
  static final ProductoDatabase instance = ProductoDatabase._init();
  static Database? _database;

  ProductoDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('productos_1.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/$filePath';

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';

    await db.execute('''
      CREATE TABLE productos (
        id $idType,
        nombre $textType,
        descripcion $textType,
        codigo $textType,
        precio $realType,
        descuento $realType,
        color $textType,
        categoria $textType
      )
    ''');

    // SEMILLA DE PRODUCTO
    final productosIniciales = <Producto>[
      Producto(
        nombre: 'Labial líquido nude',
        descripcion: 'Labial líquido de larga duración acabado mate, no reseca.',
        codigo: 'LAB-NUDE-01',
        precio: 8500,
        descuento: 10,
        color: 'Nude',
        categoria: 'Labios',
      ),
      Producto(
        nombre: 'Mascara de pestañas waterproof',
        descripcion: 'Alarga y da volumen, resistente al agua.',
        codigo: 'OJO-MASC-01',
        precio: 9900,
        descuento: 0,
        color: 'Negro',
        categoria: 'Ojos',
      ),
      Producto(
        nombre: 'Base líquida cobertura media',
        descripcion: 'Acabado natural, ideal para piel mixta.',
        codigo: 'ROS-BASE-01',
        precio: 14500,
        descuento: 5,
        color: 'Beige neutro',
        categoria: 'Rostro',
      ),
      Producto(
        nombre: 'Serum hidratante con ácido hialurónico',
        descripcion: 'Hidrata y rellena líneas finas, uso diario.',
        codigo: 'SKIN-SER-01',
        precio: 17500,
        descuento: 0,
        color: 'Transparente',
        categoria: 'Skincare',
      ),
      Producto(
        nombre: 'Perfume floral elegante',
        descripcion: 'Notas florales suaves con vainilla, ideal para el día.',
        codigo: 'FRAG-EDP-01',
        precio: 28500,
        descuento: 15,
        color: 'Rosa pálido',
        categoria: 'Fragancias',
      ),
    ];

    for (final p in productosIniciales) {
      await db.insert('productos', p.toMap());
    }
  }
}
