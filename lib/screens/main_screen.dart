import 'package:flutter/material.dart';
import 'tours_screen.dart';
import 'profile_screen.dart'; // Bu sayfayı oluşturduğunu varsayıyorum
import 'my_bookings_screen.dart'; // Bu sayfayı oluşturduğunu varsayıyorum

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Görüntülenecek sayfaların listesi
  // main_screen.dart içindeki Liste kısmı böyle olmalı:
final List<Widget> _pages = [
  const ToursScreen(),
  const MyBookingsScreen(), // Artık dosya var, hata vermez!
  const ProfileScreen(),    // Artık dosya var, hata vermez!
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Turlar'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Rezervasyonlarım'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}