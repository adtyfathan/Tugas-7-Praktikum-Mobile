import 'package:flutter/material.dart';
import 'sidemenu.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String namauser = 'Pengunjung';

  final List<Map<String, String>> destinations = [
    {
      'title': 'Pantai Pasir Putih',
      'location': 'Bali',
      'image': 'https://picsum.photos/seed/pantai/800/450',
      'desc':
          'Pantai berpasir putih dengan air jernih, cocok untuk berenang dan bersantai sambil menikmati sunset.'
    },
    {
      'title': 'Gunung Gema',
      'location': 'Jawa Barat',
      'image': 'https://picsum.photos/seed/gunung/800/450',
      'desc':
          'Trekking ringan dengan pemandangan lembah hijau dan spot foto yang instagramable.'
    },
    {
      'title': 'Danau Tenang',
      'location': 'Sumatera Utara',
      'image': 'https://picsum.photos/seed/danau/800/450',
      'desc':
          'Danau yang tenang dikelilingi pohon-pohon pinus, ideal untuk piknik keluarga dan berperahu.'
    },
    {
      'title': 'Kota Tua',
      'location': 'Jakarta',
      'image': 'https://picsum.photos/seed/kotatua/800/450',
      'desc':
          'Area bersejarah dengan bangunan kolonial, kafe, dan museum yang menarik untuk berjalan kaki.'
    },
    {
      'title': 'Air Terjun Alam',
      'location': 'Sulawesi',
      'image': 'https://picsum.photos/seed/airterjun/800/450',
      'desc':
          'Air terjun bertingkat dengan kolam alami, suasana sejuk dan jalur trekking yang asri.'
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  void _loadUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString('user');
    if (stored != null && stored.isNotEmpty) {
      setState(() {
        namauser = stored;
      });
    }
  }

  void _showDestinationDetail(Map<String, String> dest) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dest['title'] ?? '',
                    style:
                        const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(dest['location'] ?? '',
                    style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(dest['image'] ?? '',
                      height: 180, width: double.infinity, fit: BoxFit.cover),
                ),
                const SizedBox(height: 12),
                Text(dest['desc'] ?? '',
                    style: const TextStyle(fontSize: 16, height: 1.4)),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Bookmark ditambahkan untuk ${dest['title']}')),
                    );
                  },
                  icon: const Icon(Icons.bookmark_add),
                  label: const Text('Simpan'),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Bisa ditambahkan fitur search
            },
          )
        ],
      ),
      drawer: const Sidemenu(),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white24,
                    child: Text(
                      namauser.isNotEmpty ? namauser[0].toUpperCase() : 'P',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Selamat datang,',
                            style: TextStyle(color: Colors.white.withOpacity(0.9))),
                        const SizedBox(height: 4),
                        Text(namauser,
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.tour, color: Colors.white),
                    onPressed: () {},
                  )
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Text('Destinasi Populer',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: GridView.builder(
                  itemCount: destinations.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    final dest = destinations[index];
                    return GestureDetector(
                      onTap: () => _showDestinationDetail(dest),
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 3,
                        clipBehavior: Clip.hardEdge,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: Image.network(
                                      dest['image'] ?? '',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    right: 8,
                                    top: 8,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.black45,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.favorite_border,
                                          color: Colors.white, size: 18),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(dest['title'] ?? '',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  Text(dest['location'] ?? '',
                                      style: const TextStyle(
                                          color: Colors.grey, fontSize: 12)),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
