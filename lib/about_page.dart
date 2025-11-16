import 'package:flutter/material.dart';
import 'package:h1d023076_tugas7/sidemenu.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      drawer: const Sidemenu(),
      appBar: AppBar(
        title: const Text('Tentang Destinasi'),
        backgroundColor: Colors.teal[700],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero image with overlay title
            Container(
              height: 220,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  // Ganti URL ini dengan asset lokal jika perlu
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1350&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.45), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      'Jelajahi Destinasi\nFavoritmu',
                      
                    ),
                  ),
                ),
              ),
            ),

            // Card with app description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tentang Aplikasi',
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Aplikasi ini dibuat sebagai tugas ke-7 Flutter dengan tema destinasi. '
                        'Menampilkan rute, fitur login, side menu navigasi, dan penyimpanan lokal untuk preferensi pengguna.',
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Features list styled as destination-themed tiles
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _FeatureTile(
                    color: Colors.orange.shade100,
                    icon: Icons.map,
                    title: 'Rute & Peta',
                    subtitle: 'Temukan rute dan lokasi menarik dengan tampilan peta.',
                  ),
                  const SizedBox(height: 8),
                  _FeatureTile(
                    color: Colors.blue.shade50,
                    icon: Icons.login,
                    title: 'Login Aman',
                    subtitle: 'Masuk untuk menyimpan favorit dan pengaturan pribadi.',
                  ),
                  const SizedBox(height: 8),
                  _FeatureTile(
                    color: Colors.green.shade50,
                    icon: Icons.menu,
                    title: 'Side Menu',
                    subtitle: 'Akses cepat ke halaman utama, profil, dan pengaturan.',
                  ),
                  const SizedBox(height: 8),
                  _FeatureTile(
                    color: Colors.purple.shade50,
                    icon: Icons.save,
                    title: 'Penyimpanan Lokal',
                    subtitle: 'Menyimpan data pengguna secara lokal untuk pengalaman offline.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Call to action
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal[700],
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  // Contoh: kembali ke home / start browsing
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.explore),
                label: const Text('Mulai Jelajah'),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: Colors.black87),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
        ),
      ),
    );
  }
}
