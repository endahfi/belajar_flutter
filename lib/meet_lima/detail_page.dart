import 'package:flutter/material.dart';

// HALAMAN 3: DETAIL (menerima data lewat constructor)

/// Halaman detail: data diterima lewat constructor.
/// Halaman Detail tetap memakai constructor karena membawa data.
class DetailPage extends StatelessWidget {
  final String judul;
  final String isi;

  const DetailPage({
    super.key,
    required this.judul,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          isi,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}