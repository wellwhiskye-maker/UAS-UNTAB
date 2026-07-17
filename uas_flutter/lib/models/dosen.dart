class Dosen {
  final int id;
  final String nidn;
  final String nama;
  final String bidang;

  Dosen({
    required this.id,
    required this.nidn,
    required this.nama,
    required this.bidang,
  });

  factory Dosen.fromJson(Map<String, dynamic> json) {
    return Dosen(
      id: json["id"],
      nidn: json["nidn"],
      nama: json["nama"],
      bidang: json["bidang"],
    );
  }
}
