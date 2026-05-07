import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  WorkshopPage({super.key});

  final List<Map<String, String>> workshops = [
    {
      'judul': 'Workshop Flutter',
      'tanggal': '10 Mei 2026',
      'lokasi': 'Lab Komputer A',
      'kuota': '30 Peserta'
    },
    {
      'judul': 'UI/UX Design',
      'tanggal': '15 Mei 2026',
      'lokasi': 'Aula Kampus',
      'kuota': '25 Peserta'
    },
    {
      'judul': 'Cyber Security',
      'tanggal': '20 Mei 2026',
      'lokasi': 'Ruang Seminar',
      'kuota': '40 Peserta'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workshop Kampus'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: workshops.length,
        itemBuilder: (context, index) {
          final data = workshops[index];

          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['judul']!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text('Tanggal : ${data['tanggal']}'),
                  Text('Lokasi : ${data['lokasi']}'),
                  Text('Kuota : ${data['kuota']}'),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Daftar'),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}