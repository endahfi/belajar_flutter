// HALAMAN 2: TAMBAH (TextField)

import 'package:flutter/material.dart';

/// Halaman untuk mengetik catatan baru.
class TambahPage extends StatefulWidget {
  const TambahPage({super.key});

  @override
  State<TambahPage> createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  // controller membaca isi TextField kapan saja
  final TextEditingController _judul = TextEditingController();
  final TextEditingController _isi = TextEditingController();

  // controller wajib dibuang agar tidak boros memori
  @override
  void dispose() {
    _judul.dispose();
    _isi.dispose();
    super.dispose();
  }

  /// Mengirim catatan kembali ke halaman Daftar lewat pop.
  void _simpan() {
    final judul = _judul.text.trim();
    if (judul.isEmpty) return;
    Navigator.pop(context, {'judul': judul, 'isi': _isi.text.trim()});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Catatan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _judul,
              decoration: const InputDecoration(
                labelText: 'Judul',
                hintText: 'Tulis judul catatan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _isi,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Isi catatan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _simpan,
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}