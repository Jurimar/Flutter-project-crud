import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proyecto_1/models/producto.dart';
import 'package:proyecto_1/pages/producto_form_page.dart';
import 'package:proyecto_1/providers/producto_provider.dart';

class ProductoPage extends StatefulWidget {
  const ProductoPage({super.key});

  @override
  State<ProductoPage> createState() => _ProductoPageState();
}


const _categoriasFiltro = [
  'Todos',
  'Labios',
  'Ojos',
  'Rostro',
  'Skincare',
  'Fragancias',
];


class _ProductoPageState extends State<ProductoPage> {
  final TextEditingController _buscadorCtrl = TextEditingController();

  String _categoriaSeleccionada = 'Todos';


  @override
  void dispose() {
    _buscadorCtrl.dispose();
    super.dispose();
  }

  Future<void> _abrirFormulario(BuildContext context) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductoFormPage(),
      ),
    );

    if (result == true && mounted) {
      context.read<ProductoProvider>().cargarProductos();
    }
  }

  void _mostrarDetalleSheet(BuildContext context, Producto producto) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.pink[100],
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                producto.nombre,
                style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.pink[700],
                    ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Chip(
                    label: Text(
                      producto.categoria,
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.pink[50],
                    side: BorderSide(color: Colors.pink.shade100),
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(
                      producto.color,
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.pink[50],
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(
                      '₡${producto.precio.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.pink[50],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Código: ${producto.codigo}',
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 4),
              Text(
                'Descuento: ${producto.descuento.toStringAsFixed(2)}%',
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 16),
              const Text(
                'Descripción',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                producto.descripcion,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pink[200],
        title: const Text('Mis productos de maquillaje'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          //  Buscador
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _buscadorCtrl,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o color',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: Colors.pink.shade100),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: Colors.pink.shade100),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink),
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemBuilder: (context, index) {
                final cat = _categoriasFiltro[index];
                final bool seleccionado = _categoriaSeleccionada == cat;

                return ChoiceChip(
                  label: Text(cat),
                  selected: seleccionado,
                  selectedColor: Colors.pink[300],
                  backgroundColor: Colors.pink[100],
                  labelStyle: TextStyle(
                    color: seleccionado ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                  onSelected: (_) {
                    setState(() {
                      _categoriaSeleccionada = cat;
                    });
                  },
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: _categoriasFiltro.length,
            ),
        ),
        const SizedBox(height: 10),
          Expanded(
            child: Consumer<ProductoProvider>(
              builder: (context, provider, _) {
                final query = _buscadorCtrl.text.trim().toLowerCase();

                final productosFiltrados = provider.productos.where((p) {
                final cumpleBusqueda = p.nombre.toLowerCase().contains(query) ||
                                      p.color.toLowerCase().contains(query);

                final cumpleCategoria = (_categoriaSeleccionada == 'Todos') ||
                                        (p.categoria == _categoriaSeleccionada);

                return cumpleBusqueda && cumpleCategoria;
              }).toList();

                if (productosFiltrados.isEmpty) {
                  return const Center(
                    child: Text(
                      'No hay productos que coincidan.\nAgrega uno o cambia la búsqueda 💄',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: productosFiltrados.length,
                  itemBuilder: (context, index) {
                    final p = productosFiltrados[index];
                    return _ProductoCard(
                      producto: p,
                      onTap: () => _mostrarDetalleSheet(context, p),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: () => _abrirFormulario(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}


class _ProductoCard extends StatelessWidget {
  final Producto producto;
  final VoidCallback onTap;

  const _ProductoCard({
    required this.producto,
    required this.onTap,
  });


  
  IconData _iconoPorCategoria(String categoria) {
    switch (categoria) {
      case 'Labios':
        return Icons.favorite_rounded;
      case 'Ojos':
        return Icons.remove_red_eye_rounded;
      case 'Rostro':
        return Icons.face_retouching_natural_rounded;
      case 'Skincare':
        return Icons.spa_rounded;
      case 'Fragancias':
        return Icons.local_florist_rounded;
      default:
        return Icons.brush_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.pink.shade100),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              // Ícono
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Colors.pink.shade200,
                      Colors.pink.shade100,
                    ],
                  ),
                ),
                child: Icon(
                  _iconoPorCategoria(producto.categoria),
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              // Texto
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      producto.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      producto.descripcion,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Chip(
                          label: Text(
                            producto.categoria,
                            style: const TextStyle(fontSize: 11),
                          ),
                          backgroundColor: Colors.pink[50],
                          side: BorderSide(color: Colors.pink.shade100),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(width: 6),
                        Chip(
                          label: Text(
                            producto.color,
                            style: const TextStyle(fontSize: 11),
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(color: Colors.pink.shade50),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '₡${producto.precio.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.pink[700],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.keyboard_arrow_up_rounded,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
