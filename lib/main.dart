import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proyecto_1/pages/producto_page.dart';
import 'package:proyecto_1/providers/producto_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductoProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Proyecto 1',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const ProductoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
