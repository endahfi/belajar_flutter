import 'package:belajar_flutter/meet_lima/daftar_grid.dart';
import 'package:belajar_flutter/meet_lima/tambah_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: HalamanUtama(),
      // Named routes (slide 9)
      // Jangan memakai home bersamaan dengan route '/'
      initialRoute: '/',
      routes: {
        '/': (_) => const DaftarGridPage(),
        '/tambah': (_) => const TambahPage(),
      },
    );
  }
}
