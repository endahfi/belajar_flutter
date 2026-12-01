import 'package:belajar_flutter/meet_lima/detail_page.dart';
import 'package:belajar_flutter/meet_lima/tambah_page.dart';
import 'package:flutter/material.dart';

// HALAMAN 1: DAFTAR

/// Halaman utama: menampilkan daftar catatan.
class DaftarPage extends StatefulWidget {
  const DaftarPage({super.key});

  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  // data utama disimpan di sini sebagai state (List of Map)
  final List<Map<String, String>> _data = [
    {'judul': 'Belajar Dart', 'isi': 'Variabel, fungsi, dan class.'},
    {'judul': 'Belajar Flutter', 'isi': 'Widget, layout, dan navigasi.'},
  ];

  // membuka halaman Tambah dan menunggu hasilnya
  Future<void> _bukaTambah() async {
    final hasil = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => const TambahPage()),
    );
    // hasil null bila pengguna menekan tombol kembali
    if (hasil != null) {
      setState(() => _data.add(hasil));
    }
  }

  // berpindah ke Detail sambil mengirim data
  void _bukaDetail(Map<String, String> c) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DetailPage(judul: c['judul'] ?? '', isi: c['isi'] ?? ''),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Catatan Saya')),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaTambah,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _data.length,
        itemBuilder: (context, index) {
          final c = _data[index];
          return ListTile(
            leading: const Icon(Icons.note),
            title: Text(c['judul'] ?? ''),
            subtitle: Text(
              c['isi'] ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _bukaDetail(c),
          );
        },
      ),
    );
  }
}
