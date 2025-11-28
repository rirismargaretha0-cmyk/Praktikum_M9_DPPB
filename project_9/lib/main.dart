import 'package:flutter/material.dart';
import 'profile_page.dart'; // Import halaman Profil
import 'settings_page.dart'; // Import halaman Pengaturan

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp adalah widget inti yang mendefinisikan tampilan aplikasi
    return MaterialApp(
      title: 'Aplikasi Tata Letak 3 Halaman',
      theme: ThemeData(
        primarySwatch: Colors.indigo, // Skema warna utama
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomePage(), // Halaman awal aplikasi
    );
  }
}

// HomePage adalah StatefulWidget karena perlu mengelola perubahan state (pergantian halaman)
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Indeks halaman yang sedang aktif saat ini
  int _selectedIndex = 0; 

  // Daftar halaman/widget yang akan ditampilkan di body Scaffold
  static const List<Widget> _widgetOptions = <Widget>[
    // Halaman 0: Home (Konten statis)
    _BerandaContent(),
    // Halaman 1: Profil (Widget dari file profile_page.dart)
    ProfilePage(),
    // Halaman 2: Pengaturan (Widget dari file settings_page.dart)
    SettingsPage(),
  ];

  // Fungsi yang dipanggil saat item BottomNavigationBar diklik
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // Memperbarui indeks halaman
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Tata Letak Sederhana'),
        backgroundColor: Colors.indigo,
      ),
      // Menampilkan widget yang dipilih dari list _widgetOptions
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      // Bottom Navigation Bar sebagai navigasi utama
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
        currentIndex: _selectedIndex, // Menandai item yang sedang aktif
        selectedItemColor: Colors.indigo[800], // Warna ikon yang aktif
        unselectedItemColor: Colors.grey[600], // Warna ikon yang tidak aktif
        onTap: _onItemTapped, // Mengaktifkan fungsi perpindahan halaman
      ),
    );
  }
}

// Widget sederhana untuk konten Beranda (Halaman 0)
class _BerandaContent extends StatelessWidget {
  const _BerandaContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.flutter_dash, size: 80, color: Colors.indigo),
          const SizedBox(height: 20),
          Text(
            'Selamat Datang di Aplikasi Layout Flutter!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
          ),
          const SizedBox(height: 10),
          const Text(
            'Silakan gunakan menu navigasi di bawah untuk berpindah antar halaman (Beranda, Profil, dan Pengaturan).',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}