import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  final Color primaryBlue = const Color(0xFF1565C0);
  final Color lightBlue = const Color(0xFFE3F2FD);
  final Color darkBlue = const Color(0xFF0D47A1);
  final Color accentYellow = const Color(0xFFFFB300);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoExplore - Aplikasi Wisata',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryBlue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final Color primaryBlue = const Color(0xFF1565C0);
  final Color lightBlue = const Color(0xFFE3F2FD);
  final Color darkBlue = const Color(0xFF0D47A1);
  final Color accentYellow = const Color(0xFFFFB300);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER PROFIL
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: lightBlue,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/profile.jpg',
                        fit: BoxFit.cover,
                        width: 52,
                        height: 52,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.person, size: 32, color: primaryBlue);
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Selamat pagi,', style: TextStyle(color: darkBlue, fontSize: 16)),
                        Text('Agus Sugianto',
                            style: TextStyle(
                                color: darkBlue,
                                fontSize: 20,
                                fontWeight: FontWeight.w700)),
                        Text('NIM: 232101160',
                            style: TextStyle(
                                color: darkBlue.withOpacity(0.7), fontSize: 12)),
                        SizedBox(height: 4),
                        Text('Siap menjelajahi destinasi baru?',
                            style: TextStyle(
                                color: darkBlue.withOpacity(0.7), fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: lightBlue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.menu, color: primaryBlue),
                  ),
                ],
              ),

              SizedBox(height: 18),

              // PENCARIAN
              TextField(
                enabled: true,
                decoration: InputDecoration(
                  hintText: 'Cari destinasi wisata...',
                  prefixIcon: Icon(Icons.search, color: primaryBlue),
                  suffixIcon: Icon(Icons.flight_takeoff, color: accentYellow),
                  filled: true,
                  fillColor: lightBlue,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 14),
                ),
              ),
              SizedBox(height: 16),

              // KATEGORI CHIP
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    CategoryChip(label: 'Rekomendasi', active: true, primaryBlue: primaryBlue),
                    CategoryChip(label: 'Pantai', active: false, primaryBlue: primaryBlue),
                    CategoryChip(label: 'Gunung', active: false, primaryBlue: primaryBlue),
                    CategoryChip(label: 'Kota', active: false, primaryBlue: primaryBlue),
                    CategoryChip(label: 'Kuliner', active: false, primaryBlue: primaryBlue),
                    CategoryChip(label: 'Alam', active: false, primaryBlue: primaryBlue),
                    SizedBox(width: 6),
                  ],
                ),
              ),

              SizedBox(height: 18),

              // GRID DESTINASI
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.78,
                  padding: EdgeInsets.zero,
                  children: [
                    ContentCard(
                      title: 'Pantai Bali',
                      subtitle: 'Suasana tropis nan indah',
                      rating: 4.8,
                      assetImage: 'assets/images/pantai_bali.jpeg',
                      primaryBlue: primaryBlue,
                      darkBlue: darkBlue,
                      lightBlue: lightBlue,
                    ),
                    ContentCard(
                      title: 'Gunung Bromo',
                      subtitle: 'Pemandangan di atas awan',
                      rating: 4.9,
                      assetImage: 'assets/images/gunung_bromo.jpeg',
                      primaryBlue: primaryBlue,
                      darkBlue: darkBlue,
                      lightBlue: lightBlue,
                    ),  
                    ContentCard(
                      title: 'Danau Toba',
                      subtitle: 'Air tenang penuh pesona',
                      rating: 4.7,
                      assetImage: 'assets/images/danau_toba.jpeg',
                      primaryBlue: primaryBlue,
                      darkBlue: darkBlue,
                      lightBlue: lightBlue,
                    ),
                    ContentCard(
                      title: 'Kota Yogyakarta',
                      subtitle: 'Budaya dan kuliner khas',
                      rating: 4.8,
                      assetImage: 'assets/images/kota_yogyakarta.jpeg',
                      primaryBlue: primaryBlue,
                      darkBlue: darkBlue,
                      lightBlue: lightBlue,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // NAVBAR BAWAH
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: primaryBlue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorit'),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'Peta'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

// CHIP KATEGORI
class CategoryChip extends StatelessWidget {
  final String label;
  final bool active;
  final Color primaryBlue;
  const CategoryChip({required this.label, required this.active, required this.primaryBlue});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? primaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: primaryBlue.withOpacity(0.2)),
        ),
        child: Text(
          label,
          style: TextStyle(color: active ? Colors.white : primaryBlue, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

// KONTEN CARD + RATING BINTANG
class ContentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double rating;
  final String assetImage;
  final Color primaryBlue;
  final Color darkBlue;
  final Color lightBlue;

  const ContentCard({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.assetImage,
    required this.primaryBlue,
    required this.darkBlue,
    required this.lightBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: lightBlue,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 6,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.asset(
                assetImage,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: primaryBlue.withOpacity(0.12),
                  child: Center(child: Icon(Icons.image, size: 38, color: primaryBlue)),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: darkBlue, fontSize: 14, fontWeight: FontWeight.w700)),
                  SizedBox(height: 4),
                  Text(subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: darkBlue.withOpacity(0.75), fontSize: 12)),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                      SizedBox(width: 4),
                      Text(rating.toString(),
                          style: TextStyle(color: darkBlue, fontWeight: FontWeight.w600, fontSize: 12)),
                    ],
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Icon(Icons.explore, color: primaryBlue, size: 18),
                      SizedBox(width: 6),
                      Text('Jelajahi', style: TextStyle(color: primaryBlue, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
