import 'package:flutter/material.dart';

// (Pertemuan 6): data buku masih berupa list judul biasa
class BerandaTab extends StatelessWidget {
  const BerandaTab({super.key});

  static const buku = [
    'Dart Dasar',
    'Flutter Pemula',
    'Fiqih Wanita',
    'Adab Penuntut Ilmu',
    'Kisah Para Nabi',
    'Tafsir Juz Amma',
    'Belajar Hadits',
    'Sirah Nabawiyah',
  ];

  @override
  Widget build(BuildContext context) {
    // MediaQuery dipanggil di dalam build()
    final size = MediaQuery.of(context).size;
    final kolom = size.width >= 600 ? 4 : 2; // breakpoint 600

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Expanded vs Flexible
          Row(
            children: [
              const Expanded(
                flex: 2,
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('Koleksi buku'),
                  ),
                ),
              ),
              Flexible(
                flex: 1,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text('${buku.length} buku'),
                  ),
                ),
              ),
            ],
          ),

          // Grid responsif: 2 kolom di ponsel, 4 kolom di layar lebar
          Expanded(
            child: GridView.count(
              crossAxisCount: kolom,
              children: [
                for (final judul in buku)
                  Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.book, size: 40, color: Colors.green),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(judul, textAlign: TextAlign.center),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
