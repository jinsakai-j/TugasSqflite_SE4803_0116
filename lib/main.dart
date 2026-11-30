import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:sqflitemobile/app_binding.dart';
import 'package:sqflitemobile/presentation/pages/barang_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Tugas Sqflite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      initialBinding: AppBinding(),
      home: const BarangPage(),
    );
  }
}
