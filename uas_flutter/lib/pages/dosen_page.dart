import 'package:flutter/material.dart';

import '../models/dosen.dart';
import '../services/api_service.dart';

class DosenPage extends StatefulWidget {
  const DosenPage({super.key});

  @override
  State<DosenPage> createState() => _DosenPageState();
}

class _DosenPageState extends State<DosenPage> {
  List<Dosen> dosen = [];

  final nidnController = TextEditingController();
  final namaController = TextEditingController();
  final bidangController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    final response = await ApiService.getDosen();

    setState(() {
      dosen = response.map((e) => Dosen.fromJson(e)).toList();
    });
  }

  Future<void> tambahData() async {
    final response = await ApiService.tambahDosen(
      nidnController.text,
      namaController.text,
      bidangController.text,
    );

    Navigator.pop(context);

    nidnController.clear();
    namaController.clear();
    bidangController.clear();

    await getData();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));
  }

  Future<void> updateData(int id) async {
    final response = await ApiService.updateDosen(
      id,
      nidnController.text,
      namaController.text,
      bidangController.text,
    );

    Navigator.pop(context);

    nidnController.clear();
    namaController.clear();
    bidangController.clear();

    await getData();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));
  }

  Future<void> hapusData(int id) async {
    final response = await ApiService.hapusDosen(id);

    Navigator.pop(context);

    await getData();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));
  }

  void showTambahDialog() {
    nidnController.clear();
    namaController.clear();
    bidangController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Tambah Dosen"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nidnController,
                decoration: const InputDecoration(labelText: "NIDN"),
              ),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: bidangController,
                decoration: const InputDecoration(labelText: "Bidang"),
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

  void showEditDialog(Dosen dsn) {
    nidnController.text = dsn.nidn;
    namaController.text = dsn.nama;
    bidangController.text = dsn.bidang;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Dosen"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nidnController,
                decoration: const InputDecoration(labelText: "NIDN"),
              ),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: bidangController,
                decoration: const InputDecoration(labelText: "Bidang"),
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
            onPressed: () => updateData(dsn.id),
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  void showHapusDialog(Dosen dsn) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Dosen"),
        content: Text("Yakin ingin menghapus ${dsn.nama}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => hapusData(dsn.id),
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
      body: dosen.isEmpty
          ? const Center(
              child: Text(
                "Belum ada data dosen",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: dosen.length,
              itemBuilder: (context, index) {
                final dsn = dosen[index];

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
                      backgroundColor: Colors.green,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(
                      dsn.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        "NIDN : ${dsn.nidn}\nBidang : ${dsn.bidang}",
                        style: const TextStyle(height: 1.5),
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            showEditDialog(dsn);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            showHapusDialog(dsn);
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
