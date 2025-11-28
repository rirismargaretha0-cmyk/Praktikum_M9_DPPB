import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = false;
  bool _isNotificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          // Judul Bagian Umum
          _buildSectionTitle('Umum'),
          
          // Opsi 1: Mode Gelap (Dark Mode)
          Card(
            elevation: 2,
            child: SwitchListTile(
              title: const Text('Mode Gelap'),
              subtitle: const Text('Aktifkan tema gelap untuk aplikasi'),
              secondary: const Icon(Icons.dark_mode, color: Colors.indigo),
              value: _isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  _isDarkMode = value;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(_isDarkMode ? 'Mode Gelap Aktif' : 'Mode Terang Aktif')),
                  );
                });
              },
            ),
          ),

          // Judul Bagian Notifikasi
          _buildSectionTitle('Notifikasi'),

          // Opsi 2: Notifikasi
          Card(
            elevation: 2,
            child: SwitchListTile(
              title: const Text('Terima Notifikasi'),
              subtitle: const Text('Aktifkan semua pemberitahuan aplikasi'),
              secondary: const Icon(Icons.notifications, color: Colors.indigo),
              value: _isNotificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  _isNotificationsEnabled = value;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(_isNotificationsEnabled ? 'Notifikasi Aktif' : 'Notifikasi Dinonaktifkan')),
                  );
                });
              },
            ),
          ),

          // Opsi 3: Ganti Bahasa
          Card(
            elevation: 2,
            child: ListTile(
              title: const Text('Ganti Bahasa'),
              subtitle: const Text('Saat ini: Bahasa Indonesia'),
              leading: const Icon(Icons.language, color: Colors.indigo),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halaman Ganti Bahasa belum diimplementasikan.')),
                );
              },
            ),
          ),
          
          const Divider(height: 30),

          // Bagian Informasi
          _buildSectionTitle('Informasi'),
          
          Card(
            elevation: 2,
            child: ListTile(
              title: const Text('Tentang Aplikasi'),
              leading: const Icon(Icons.info_outline, color: Colors.indigo),
              onTap: () {
                 ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Versi 1.0.0')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  // Fungsi pembantu untuk membuat judul bagian
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 20, 8, 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.indigo[700],
        ),
      ),
    );
  }
}