class Karyawan {
  String idKaryawan;
  String nama;
  String jabatan;
  double gajiPokok;
  double tunjangan;
  double potongan;
  double totalGaji;

  Karyawan({
    required this.idKaryawan,
    required this.nama,
    required this.jabatan,
    required this.gajiPokok,
    required this.tunjangan,
    required this.potongan,
    required this.totalGaji,
  });

  // Calculate total gaji
  static double calculateTotalGaji(
      double gajiPokok, double tunjangan, double potongan) {
    return gajiPokok + tunjangan - potongan;
  }

  // Convert to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id_karyawan': idKaryawan,
      'nama': nama,
      'jabatan': jabatan,
      'gaji_pokok': gajiPokok,
      'tunjangan': tunjangan,
      'potongan': potongan,
      'total_gaji': totalGaji,
    };
  }

  // Create from Map
  factory Karyawan.fromMap(Map<String, dynamic> map) {
    return Karyawan(
      idKaryawan: map['id_karyawan'],
      nama: map['nama'],
      jabatan: map['jabatan'],
      gajiPokok: map['gaji_pokok'],
      tunjangan: map['tunjangan'],
      potongan: map['potongan'],
      totalGaji: map['total_gaji'],
    );
  }
}