import 'package:belajar_flutter/meet_lima/daftar_page.dart';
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
      // theme: ThemeData(
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      // home: HalamanUtama(),
      initialRoute: '/',
      routes: {
        '/':(_)=> const DaftarPage(),
        '/tambah':(_)=> const TambahPage(),
      },
    );
  }
}
