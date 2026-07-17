import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../services/api_service.dart';

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  List<Mahasiswa> mahasiswa = [];

  final nimController = TextEditingController();
  final namaController = TextEditingController();
  final prodiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    final response = await ApiService.getMahasiswa();

    setState(() {
      mahasiswa = response.map((e) => Mahasiswa.fromJson(e)).toList();
    });
  }

  // ================= TAMBAH =================
  Future<void> tambahData() async {
    final response = await ApiService.tambahMahasiswa(
      nimController.text,
      namaController.text,
      prodiController.text,
    );

    Navigator.pop(context);

    nimController.clear();
    namaController.clear();
    prodiController.clear();

    await getData();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));
  }

  // ================= UPDATE =================
  Future<void> updateData(int id) async {
    final response = await ApiService.updateMahasiswa(
      id,
      nimController.text,
      namaController.text,
      prodiController.text,
    );

    Navigator.pop(context);

    nimController.clear();
    namaController.clear();
    prodiController.clear();

    await getData();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));
  }

  // ================= HAPUS =================
  Future<void> hapusData(int id) async {
    final response = await ApiService.hapusMahasiswa(id);

    Navigator.pop(context);

    await getData();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));
  }

  // ================= DIALOG TAMBAH =================
  void showTambahDialog() {
    nimController.clear();
    namaController.clear();
    prodiController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Tambah Mahasiswa"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nimController,
                decoration: const InputDecoration(labelText: "NIM"),
              ),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: prodiController,
                decoration: const InputDecoration(labelText: "Prodi"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(onPressed: tambahData, child: const Text("Simpan")),
        ],
      ),
    );
  }

  // ================= DIALOG EDIT =================
  void showEditDialog(Mahasiswa mhs) {
    nimController.text = mhs.nim;
    namaController.text = mhs.nama;
    prodiController.text = mhs.prodi;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Mahasiswa"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nimController,
                decoration: const InputDecoration(labelText: "NIM"),
              ),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: prodiController,
                decoration: const InputDecoration(labelText: "Prodi"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => updateData(mhs.id),
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  // ================= DIALOG HAPUS =================
  void showHapusDialog(Mahasiswa mhs) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Mahasiswa"),
        content: Text("Yakin ingin menghapus ${mhs.nama}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => hapusData(mhs.id),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: mahasiswa.isEmpty
          ? const Center(
              child: Text(
                "Belum ada data mahasiswa",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: mahasiswa.length,
              itemBuilder: (context, index) {
                final mhs = mahasiswa[index];

                return Card(
                  elevation: 5,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.indigo,
                      child: Icon(Icons.school, color: Colors.white),
                    ),
                    title: Text(
                      mhs.nama,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        "NIM : ${mhs.nim}\nProdi : ${mhs.prodi}",
                        style: const TextStyle(height: 1.5),
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            showEditDialog(mhs);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            showHapusDialog(mhs);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.indigo,
        onPressed: showTambahDialog,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Tambah",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
