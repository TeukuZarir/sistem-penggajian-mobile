import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'karyawan.dart';

class DB {
  static Database? _db;

 
  static Future<Database> getDB() async {
    if (_db != null) return _db!;
    
    String path = join(await getDatabasesPath(), 'gaji.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE karyawan (
            id TEXT PRIMARY KEY,
            nama TEXT,
            jabatan TEXT,
            gaji_pokok REAL,
            tunjangan REAL,
            potongan REAL,
            total_gaji REAL
          )
        ''');
      },
    );
    return _db!;
  }

  
  static Future<void> tambah(Karyawan k) async {
    final db = await getDB();
    await db.insert('karyawan', k.toMap());
  }

  
  static Future<List<Karyawan>> getAll() async {
    final db = await getDB();
    final List<Map<String, dynamic>> maps = await db.query('karyawan');
    return maps.map((map) => Karyawan.fromMap(map)).toList();
  }

  
  static Future<void> update(Karyawan k) async {
    final db = await getDB();
    await db.update(
      'karyawan',
      k.toMap(),
      where: 'id = ?',
      whereArgs: [k.id],
    );
  }

  
  static Future<void> hapus(String id) async {
    final db = await getDB();
    await db.delete(
      'karyawan',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  
  static Future<bool> cekID(String id) async {
    final db = await getDB();
    final result = await db.query(
      'karyawan',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }
}