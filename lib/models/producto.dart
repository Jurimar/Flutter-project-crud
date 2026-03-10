import 'package:equatable/equatable.dart';

class Producto extends Equatable {
  final int? id;
  final String nombre;
  final String descripcion;
  final String codigo;
  final double precio;
  final double descuento;
  final String color;
  final String categoria; 

  const Producto({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.codigo,
    required this.precio,
    required this.descuento,
    required this.color,
    required this.categoria, 
  });

  factory Producto.fromMap(Map<String, Object?> map) {
    return Producto(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      descripcion: map['descripcion'] as String,
      codigo: map['codigo'] as String,
      precio: (map['precio'] as num).toDouble(),
      descuento: (map['descuento'] as num).toDouble(),
      color: map['color'] as String,
      categoria: map['categoria'] as String,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'codigo': codigo,
      'precio': precio,
      'descuento': descuento,
      'color': color,
      'categoria': categoria, 
    };
  }

  @override
  List<Object?> get props =>
      [id, nombre, descripcion, codigo, precio, descuento, color, categoria];
}
