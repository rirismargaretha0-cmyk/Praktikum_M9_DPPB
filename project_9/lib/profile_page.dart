import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Bagian Foto Profil
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, size: 80, color: Colors.white),
              ),
            ),

            // Nama Pengguna
            const Center(
              child: Text(
                'Riris Ananta',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            
            // Jabatan/Status
            Center(
              child: Text(
                'Mahasiswa | Pengembang Flutter Pemula',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            
            const Divider(height: 40, color: Colors.indigo),

            // Informasi Kontak (Menggunakan Card)
            _buildInfoCard(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'riris.ananta@example.com',
            ),
            _buildInfoCard(
              icon: Icons.phone,
              title: 'Telepon',
              subtitle: '+62 812-3456-7890',
            ),
            _buildInfoCard(
              icon: Icons.location_on,
              title: 'Lokasi',
              subtitle: 'Batu, Malang, Indonesia',
            ),
            
            const SizedBox(height: 30),

            // Bagian Tombol Aksi
            ElevatedButton.icon(
              onPressed: () {
                // Aksi saat tombol diklik
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tombol Edit Profil diklik!')),
                );
              },
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profil'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi pembantu untuk membuat kartu informasi
  Widget _buildInfoCard({required IconData icon, required String title, required String subtitle}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo, size: 30),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}