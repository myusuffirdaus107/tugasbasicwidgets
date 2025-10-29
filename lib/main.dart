import 'package:flutter/material.dart';

void main() {
  runApp(const LatihanGabung());
}

class LatihanGabung extends StatefulWidget {
  const LatihanGabung({super.key});

  @override
  _LatihanGabungState createState() => _LatihanGabungState();
}

class _LatihanGabungState extends State<LatihanGabung> {
  bool tampilGambar = true;
  bool temaGelap = false;

  final List<Map<String, String>> mahasiswa = [
    {'nama': 'Arys', 'jurusan': 'Teknik Informatika'},
    {'nama': 'Wildan', 'jurusan': 'Teknik Informatika'},
    {'nama': 'Ucupp', 'jurusan': 'Teknik Informatika'},
    {'nama': 'Kisur', 'jurusan': 'Teknik Informatika'},
    {'nama': 'Ray', 'jurusan': 'Teknik Informatika'},

  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: temaGelap ? Brightness.dark : Brightness.light,
        primarySwatch: Colors.teal,
        fontFamily: 'Poppins',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 18),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Logo akan tapil saat dark mode'),
          actions: [
            IconButton(
              icon: Icon(temaGelap ? Icons.light_mode : Icons.dark_mode),
              onPressed: () => setState(() => temaGelap = !temaGelap),
            ),
          ],
        ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              if (tampilGambar)
                Image.asset('assets/images/logo.png', width: 100),
              const SizedBox(height: 10),
              Text(
                'Nama Anggota',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: temaGelap ? Colors.teal[200] : Colors.teal[800],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: mahasiswa.map((mhs) {
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(mhs['nama']!),
                        subtitle: Text(' ${mhs['jurusan']}'),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(tampilGambar ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => tampilGambar = !tampilGambar),
        ),
      ),
    );
  }
}
