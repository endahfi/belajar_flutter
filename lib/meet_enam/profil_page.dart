import 'package:flutter/material.dart';

class ProfilTab extends StatelessWidget {
  const ProfilTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person, size: 80, color: Colors.green),
          SizedBox(height: 8),
          Text('Halaman Profil', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
