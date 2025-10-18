import 'package:flutter/material.dart';
import '../database.dart';
import '../karyawan.dart';

class TambahPage extends StatefulWidget {
  const TambahPage({super.key});

  @override
  State<TambahPage> createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  final formKey = GlobalKey<FormState>();
  final idController = TextEditingController();
  final namaController = TextEditingController();
  final jabatanController = TextEditingController();
  final gajiController = TextEditingController();
  final tunjanganController = TextEditingController();
  final potonganController = TextEditingController();
  
  double total = 0;

  
  void hitungTotal() {
    double gaji = double.tryParse(gajiController.text) ?? 0;
    double tunjangan = double.tryParse(tunjanganController.text) ?? 0;
    double potongan = double.tryParse(potonganController.text) ?? 0;
    
    setState(() {
      total = Karyawan.hitungTotal(gaji, tunjangan, potongan);
    });
  }

 
  void simpan() async {
    if (formKey.currentState!.validate()) {
      
      bool idAda = await DB.cekID(idController.text);
      if (idAda) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('ID sudah digunakan!'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      
      final karyawan = Karyawan(
        id: idController.text,
        nama: namaController.text,
        jabatan: jabatanController.text,
        gajiPokok: double.parse(gajiController.text),
        tunjangan: double.parse(tunjanganController.text),
        potongan: double.parse(potonganController.text),
        totalGaji: total,
      );

      
      await DB.tambah(karyawan);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data berhasil disimpan')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Karyawan'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            
            TextFormField(
              controller: idController,
              decoration: const InputDecoration(
                labelText: 'ID Karyawan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'ID wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            
            TextFormField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Karyawan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            
            TextFormField(
              controller: jabatanController,
              decoration: const InputDecoration(
                labelText: 'Jabatan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.work),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Jabatan wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            
            TextFormField(
              controller: gajiController,
              decoration: const InputDecoration(
                labelText: 'Gaji Pokok',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
              onChanged: (_) => hitungTotal(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Gaji Pokok wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            
            TextFormField(
              controller: tunjanganController,
              decoration: const InputDecoration(
                labelText: 'Tunjangan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.add_circle),
              ),
              keyboardType: TextInputType.number,
              onChanged: (_) => hitungTotal(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Tunjangan wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            
            TextFormField(
              controller: potonganController,
              decoration: const InputDecoration(
                labelText: 'Potongan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.remove_circle),
              ),
              keyboardType: TextInputType.number,
              onChanged: (_) => hitungTotal(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Potongan wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'TOTAL GAJI:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Rp ${total.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            
            ElevatedButton(
              onPressed: simpan,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'SIMPAN',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}