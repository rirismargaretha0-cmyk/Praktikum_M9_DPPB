import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // --- Fungsi Pembantu untuk Membangun Kolom Tombol ---
  // Fungsi ini mengembalikan widget Column yang berisi Icon dan Text.
  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      // Mengambil ukuran minimum yang diperlukan pada sumbu utama (vertikal)
      mainAxisSize: MainAxisSize.min, 
      // Menyusun widget di tengah sumbu silang (horizontal)
      mainAxisAlignment: MainAxisAlignment.center, 
      children: [
        Icon(icon, color: color),
        // Container untuk memberikan margin di atas teks (memisahkan ikon dan teks)
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ), // TextStyle
          ), // Text
        ), // Container
      ],
    ); // Column
  }

  @override
  Widget build(BuildContext context) {
    // Tentukan warna primer tema untuk digunakan pada tombol
    Color color = Theme.of(context).primaryColor;

    // --- IMPLEMENTASI IMAGE SECTION (SOAL 4) ---
    // Widget untuk menampilkan gambar dari aset lokal
    Widget imageSection = Image.asset(
      'assets/images/Gunung.webp', // Pastikan nama file ini sudah benar di pubspec.yaml
      width: 600,
      height: 240,
      fit: BoxFit.cover, // Memastikan gambar menutupi area yang ditetapkan
    );

    // --- IMPLEMENTASI TITLE SECTION (SOAL 1) ---
    Widget titleSection = Container(
      padding: const EdgeInsets.all(
        32,
      ), // Padding 32 piksel untuk seluruh baris
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // *** Judul Utama ***
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Wisata Gunung Bromo',
                    style: TextStyle(
                      fontWeight: FontWeight.bold),
                  ),
                ),
                // *** Subjudul Lokasi ***
                const Text(
                  'Batu, Malang, Indonesia',
                  style: TextStyle(
                    color: Colors.grey, // Warna abu-abu
                  ),
                ),
              ],
            ),
          ),
          // *** Rating Bintang dan Angka ***
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
        ],
      ),
    );

    // --- IMPLEMENTASI BUTTON SECTION (SOAL 2) ---
    // Baris yang berisi tiga kolom tombol
    Widget buttonSection = Row(
      // Menyebar ruang kosong secara merata di antara dan sekitar kolom
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Memanggil fungsi pembantu untuk setiap tombol
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    ); // Row

    // --- IMPLEMENTASI TEXT SECTION (SOAL 3) ---
    // Widget untuk menampilkan deskripsi wisata
    Widget textSection = Container(
      // Menambahkan padding di sepanjang setiap tepi container
      padding: const EdgeInsets.all(32), 
      child: const Text(
        'Gunung Bromo, ikon wisata Jawa Timur, adalah bagian dari Taman Nasional Bromo Tengger Semeru. Terkenal dengan pemandangan matahari terbitnya yang spektakuler dan kawah yang masih aktif. Kawasan ini dihuni oleh suku Tengger, yang memegang teguh tradisi leluhur mereka. Keindahan padang pasir berbisik dan bukit Teletubbies menjadikannya destinasi wajib.\n\n'
        'Nama: Riris\n'
        'NIM: 707012400077',
        // softWrap = true memastikan teks akan membungkus pada batas kata
        softWrap: true, 
      ),
    );

    return MaterialApp(
      title:
        'Flutter Layout: Riris - 707012400077', // Judul aplikasi
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter Layout Demo')),
        
        // MENGGUNAKAN LISTVIEW AGAR DAPAT SCROLL, MENGGANTIKAN COLUMN
        body: ListView(
          children: [
            imageSection,    // 1. Gambar
            titleSection,    // 2. Judul dan Rating
            buttonSection,   // 3. Tombol Aksi
            textSection,     // 4. Deskripsi Teks
          ],
        ),
      ),
    );
  }
}