import 'package:flutter/material.dart';

import 'riwayat_pendidikan_page.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 64,
          backgroundImage: AssetImage('assets/images/profile.jpeg'),
        ),
        const SizedBox(height: 20),
        const Text(
          'Sayyid Aqil Munziliin',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'NIM 1002240051',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20),
        ),
        const SizedBox(height: 4),
        const Text(
          'Mahasiswa ITTS',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const RiwayatPendidikanPage()),
            );
          },
          icon: const Icon(Icons.school),
          label: const Text('Riwayat Pendidikan'),
        ),
      ],
    );
  }
}

