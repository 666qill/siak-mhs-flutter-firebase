import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'item_card.dart';

class RiwayatPendidikanPage extends StatefulWidget {
  const RiwayatPendidikanPage({super.key});

  @override
  State<RiwayatPendidikanPage> createState() => _RiwayatPendidikanPageState();
}

class _RiwayatPendidikanPageState extends State<RiwayatPendidikanPage> {
  final namaController = TextEditingController();
  final tahunController = TextEditingController();
  final collection =
      FirebaseFirestore.instance.collection('riwayatPendidikan');

  @override
  void dispose() {
    namaController.dispose();
    tahunController.dispose();
    super.dispose();
  }

  Future<void> _save({String? documentId}) async {
    final namaSekolah = namaController.text.trim();
    final tahunLulus = int.tryParse(tahunController.text.trim());

    if (namaSekolah.isEmpty || tahunLulus == null) {
      _showMessage('Nama sekolah dan tahun lulus wajib diisi.');
      return;
    }

    final data = {
      'namasekolah': namaSekolah,
      'tahunlulus': tahunLulus,
      'namaMahasiswa': 'Dwi cahya r',
      'nim': '1002240032',
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (documentId == null) {
      await collection.add({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
      });
      _showMessage('Riwayat pendidikan berhasil ditambahkan.');
    } else {
      await collection.doc(documentId).update(data);
      _showMessage('Riwayat pendidikan berhasil diubah.');
    }

    namaController.clear();
    tahunController.clear();
    if (mounted) Navigator.of(context).maybePop();
  }

  void _openForm({DocumentSnapshot<Map<String, dynamic>>? document}) {
    if (document != null) {
      final data = document.data() ?? {};
      namaController.text = '${data['namasekolah'] ?? ''}';
      tahunController.text = '${data['tahunlulus'] ?? ''}';
    } else {
      namaController.clear();
      tahunController.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                document == null
                    ? 'Tambah Riwayat Pendidikan'
                    : 'Ubah Riwayat Pendidikan',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: 'Nama Sekolah'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tahunController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tahun Lulus'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _save(documentId: document?.id),
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _delete(String documentId) async {
    await collection.doc(documentId).delete();
    _showMessage('Riwayat pendidikan berhasil dihapus.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pendidikan')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: collection.orderBy('tahunlulus', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(
              child: Text('Belum ada data riwayat pendidikan.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 88),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data();
              return ItemCard(
                namaSekolah: '${data['namasekolah'] ?? '-'}',
                tahunLulus: data['tahunlulus'] is int
                    ? data['tahunlulus'] as int
                    : int.tryParse('${data['tahunlulus']}') ?? 0,
                onEdit: () => _openForm(document: doc),
                onDelete: () => _delete(doc.id),
              );
            },
          );
        },
      ),
    );
  }
}

