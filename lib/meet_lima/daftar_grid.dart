// import 'package:belajar_flutter/meet_lima/detail_page.dart';
// import 'package:belajar_flutter/meet_lima/tambah_page.dart';
// import 'package:flutter/material.dart';

// // HALAMAN DAFTAR (VERSI GRIDVIEW)

// /// Halaman utama: menampilkan daftar catatan dalam bentuk grid (kotak-kotak 2 kolom).
// class DaftarGridPage extends StatefulWidget {
//   const DaftarGridPage({super.key});

//   @override
//   State<DaftarGridPage> createState() => _DaftarGridPageState();
// }

// class _DaftarGridPageState extends State<DaftarGridPage> {
//   // data utama disimpan di sini sebagai state (List of Map)
//   final List<Map<String, String>> _data = [
//     {'judul': 'Belajar Dart', 'isi': 'Variabel, fungsi, dan class.'},
//     {'judul': 'Belajar Flutter', 'isi': 'Widget, layout, dan navigasi.'},
//   ];

//   // membuka halaman Tambah dan menunggu hasilnya
//   Future<void> _bukaTambah() async {
//     final hasil = await Navigator.push<Map<String, String>>(
//       context,
//       // MaterialPageRoute(builder: (_) => const TambahPage()),
//     );
//     // hasil null bila pengguna menekan tombol kembali
//     if (hasil != null) {
//       setState(() => _data.add(hasil));
//     }
//   }

//   // berpindah ke Detail sambil mengirim data
//   void _bukaDetail(Map<String, String> c) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) =>
//             DetailPage(judul: c['judul'] ?? '', isi: c['isi'] ?? ''),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Catatan Saya')),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _bukaTambah,
//         child: const Icon(Icons.add),
//       ),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(12),
//         // crossAxisCount = jumlah kolom
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//         ),
//         itemCount: _data.length,
//         itemBuilder: (context, index) {
//           final c = _data[index];
//           return Card(
//             child: InkWell(
//               borderRadius: BorderRadius.circular(12),
//               onTap: () => _bukaDetail(c),
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       c['judul'] ?? '',
//                       style: const TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 8),
//                     Expanded(
//                       child: Text(
//                         c['isi'] ?? '',
//                         overflow: TextOverflow.fade,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }