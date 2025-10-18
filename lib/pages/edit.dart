import 'package:flutter/material.dart';
import '../database.dart';
import '../karyawan.dart';

class EditPage extends StatefulWidget {
  final Karyawan karyawan;
  const EditPage({super.key, required this.karyawan});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController idController;
  late TextEditingController namaController;
  late TextEditingController jabatanController;
  late TextEditingController gajiController;
  late TextEditingController tunjanganController;
  late TextEditingController potonganController;
  
  double total = 0;

  @override
  void initState() {
    super.initState();
    
    idController = TextEditingController(text: widget.karyawan.id);
    namaController = TextEditingController(text: widget.karyawan.nama);
    jabatanController = TextEditingController(text: widget.karyawan.jabatan);
    gajiController = TextEditingController(text: widget.karyawan.gajiPokok.toString());
    tunjanganController = TextEditingController(text: widget.karyawan.tunjangan.toString());
    potonganController = TextEditingController(text: widget.karyawan.potongan.toString());
    
    hitungTotal();
  }

  
  void hitungTotal() {
    double gaji = double.tryParse(gajiController.text) ?? 0;
    double tunjangan = double.tryParse(tunjanganController.text) ?? 0;
    double potongan = double.tryParse(potonganController.text) ?? 0;
    
    setState(() {
      total = Karyawan.hitungTotal(gaji, tunjangan, potongan);
    });
  }

 
  void update() async {
    if (formKey.currentState!.validate()) {
      
      final karyawan = Karyawan(
        id: idController.text,
        nama: namaController.text,
        jabatan: jabatanController.text,
        gajiPokok: double.parse(gajiController.text),
        tunjangan: double.parse(tunjanganController.text),
        potongan: double.parse(potonganController.text),
        totalGaji: total,
      );

      
      await DB.update(karyawan);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data berhasil diupdate')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Karyawan'),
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
              enabled: false, 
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
              onPressed: update,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'UPDATE',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}