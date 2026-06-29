import 'package:flutter/material.dart';

class JadwalKuliahPage extends StatelessWidget {
  const JadwalKuliahPage({super.key});

  static const schedules = [
    ('Senin', 'Pemrograman Mobile', '08.00 - 10.00'),
    ('Selasa', 'Basis Data', '10.00 - 12.00'),
    ('Rabu', 'Rekayasa Perangkat Lunak', '13.00 - 15.00'),
    ('Kamis', 'Jaringan Komputer', '09.00 - 11.00'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Jadwal Kuliah',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        for (final item in schedules)
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_note, color: Color(0xFF00796B)),
              title: Text(item.$2),
              subtitle: Text('${item.$1}, ${item.$3}'),
            ),
          ),
      ],
    );
  }
}

