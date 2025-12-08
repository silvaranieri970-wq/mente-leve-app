
// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mente Leve',
      home: Scaffold(
        appBar: AppBar(title: const Text('Mente Leve')),
        body: const Center(child: Text('Olá, Flutter!')),
      ),
    );
  }
}
