import 'package:flutter/material.dart';

class KelasTab extends StatelessWidget {
  const KelasTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.book, size: 80, color: Colors.green),
          SizedBox(height: 8),
          Text('Halaman Profil', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
