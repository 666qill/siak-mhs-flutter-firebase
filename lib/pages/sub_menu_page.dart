import 'package:flutter/material.dart';

import 'riwayat_pendidikan_page.dart';

class SubMenuPage extends StatelessWidget {
  const SubMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Kampus ITTS',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Selamat datang di Sistem Akademik Mahasiswa.'),
        const SizedBox(height: 20),
        _MenuTile(
          icon: Icons.school,
          title: 'Riwayat Pendidikan',
          subtitle: 'Kelola data sekolah dan tahun lulus',
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const RiwayatPendidikanPage()),
            );
          },
        ),
        const _MenuTile(
          icon: Icons.assignment,
          title: 'Kartu Rencana Studi',
          subtitle: 'Menu contoh untuk pengembangan berikutnya',
        ),
        const _MenuTile(
          icon: Icons.grade,
          title: 'Nilai Akademik',
          subtitle: 'Menu contoh untuk pengembangan berikutnya',
        ),
      ],
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF00796B)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: onTap == null ? null : const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

