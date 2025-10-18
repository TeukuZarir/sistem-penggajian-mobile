
class Karyawan {
  String id;
  String nama;
  String jabatan;
  double gajiPokok;
  double tunjangan;
  double potongan;
  double totalGaji;

  Karyawan({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.gajiPokok,
    required this.tunjangan,
    required this.potongan,
    required this.totalGaji,
  });

  
  static double hitungTotal(double gaji, double tunjangan, double potongan) {
    return gaji + tunjangan - potongan;
  }

  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'jabatan': jabatan,
      'gaji_pokok': gajiPokok,
      'tunjangan': tunjangan,
      'potongan': potongan,
      'total_gaji': totalGaji,
    };
  }

  
  factory Karyawan.fromMap(Map<String, dynamic> map) {
    return Karyawan(
      id: map['id'],
      nama: map['nama'],
      jabatan: map['jabatan'],
      gajiPokok: map['gaji_pokok'],
      tunjangan: map['tunjangan'],
      potongan: map['potongan'],
      totalGaji: map['total_gaji'],
    );
  }
}