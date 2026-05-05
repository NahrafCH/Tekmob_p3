import 'package:flutter/material.dart';
import 'kontak_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum 3 - 22 Kontak',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const KontakListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}