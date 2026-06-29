import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.namaSekolah,
    required this.tahunLulus,
    required this.onEdit,
    required this.onDelete,
  });

  final String namaSekolah;
  final int tahunLulus;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.school, color: Color(0xFF00796B)),
        title: Text(
          namaSekolah,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('Lulus tahun: $tahunLulus'),
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(
              tooltip: 'Ubah',
              onPressed: onEdit,
              icon: const Icon(Icons.edit),
            ),
            IconButton(
              tooltip: 'Hapus',
              onPressed: onDelete,
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}

