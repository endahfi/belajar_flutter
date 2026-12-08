import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String isi;

  const DetailPage({super.key, required this.judul, required this.isi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(isi, style: TextStyle(fontSize: 16)),
      ),
    );
  }
}