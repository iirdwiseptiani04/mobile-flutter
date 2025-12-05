import 'package:flutter/material.dart';

class Halaman_Utama extends StatefulWidget {
  const Halaman_Utama({super.key});

  @override
  State<Halaman_Utama> createState() => _Halaman_UtamaState();
}

class _Halaman_UtamaState extends State<Halaman_Utama> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _npmController = TextEditingController(); // Controller baru untuk NPM
  final TextEditingController _noHpController = TextEditingController(); // Controller baru untuk No HP
  final TextEditingController _gmailController = TextEditingController(); // Controller baru untuk Gmail
  final List<String> _prodiList = ['Informatika', 'Mesin', 'Sipil', 'Arsitek'];
  final List<String> _kelasList = ['A', 'B', 'C', 'D', 'E']; // List untuk pilihan kelas
  String? _selectedProdi;
  String? _selectedKelas; // Variabel untuk kelas yang dipilih
  String _jenisKelamin = 'Pria';

  @override
  void dispose() {
    _namaController.dispose();
    _alamatController.dispose();
    _npmController.dispose(); // Dispose controller NPM
    _noHpController.dispose(); // Dispose controller No HP
    _gmailController.dispose(); // Dispose controller Gmail
    super.dispose();
  }

  void _showModal() {
    final nama = _namaController.text.trim();
    final alamat = _alamatController.text.trim();
    final npm = _npmController.text.trim(); // Ambil nilai NPM
    final noHp = _noHpController.text.trim(); // Ambil nilai No HP
    final gmail = _gmailController.text.trim(); // Ambil nilai Gmail
    final prodi = _selectedProdi ?? '-';
    final kelas = _selectedKelas ?? '-'; // Ambil nilai kelas
    final jk = _jenisKelamin;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Data'),
        content: Text('Nama: $nama\nAlamat: $alamat\nNPM: $npm\nNo HP: $noHp\nGmail: $gmail\nProdi: $prodi\nKelas: $kelas\nJenis Kelamin: $jk'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Formulir Data',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  // Field Nama
                  const Text('Nama'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan nama Anda',
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Field Alamat
                  const Text('Alamat'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _alamatController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan alamat Anda',
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Field NPM
                  const Text('NPM'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _npmController,
                    keyboardType: TextInputType.number, // Keyboard angka untuk NPM
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan NPM Anda',
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Field No HP
                  const Text('No HP'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _noHpController,
                    keyboardType: TextInputType.phone, // Keyboard phone untuk No HP
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan nomor HP Anda',
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Field Gmail
                  const Text('Gmail'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _gmailController,
                    keyboardType: TextInputType.emailAddress, // Keyboard email untuk Gmail
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan email Anda',
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Field Prodi
                  const Text('Program Studi'),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    hint: const Text('Pilih Prodi'),
                    value: _selectedProdi,
                    items: _prodiList.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                    onChanged: (v) => setState(() => _selectedProdi = v),
                  ),
                  const SizedBox(height: 16),
                  // Field Kelas
                  const Text('Kelas'),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    hint: const Text('Pilih Kelas'),
                    value: _selectedKelas,
                    items: _kelasList.map((k) => DropdownMenuItem(value: k, child: Text(k))).toList(),
                    onChanged: (v) => setState(() => _selectedKelas = v),
                  ),
                  const SizedBox(height: 16),
                  // Field Jenis Kelamin
                  const Text('Jenis Kelamin'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Radio<String>(
                              value: 'Pria',
                              groupValue: _jenisKelamin,
                              onChanged: (v) => setState(() => _jenisKelamin = v!),
                            ),
                            const Text('Pria'),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Radio<String>(
                              value: 'Perempuan',
                              groupValue: _jenisKelamin,
                              onChanged: (v) => setState(() => _jenisKelamin = v!),
                            ),
                            const Text('Perempuan'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Tombol Submit
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _showModal,
                      child: const Text('Submit'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}