import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'sayfalar/home_content.dart';
import 'sayfalar/service_page.dart';
import 'sayfalar/events_page.dart';
import 'sayfalar/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final _pages = const [
    HomeContent(),
    HizmetTalebiPage(),
    EtkinliklerPage(),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),

      body: _pages[_index],

      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        color: Colors.orange,
        height: 60,
        index: _index,
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.report_problem, size: 30, color: Colors.white),
          Icon(Icons.event, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
        onTap: (i) {
          setState(() => _index = i);
        },
      ),
    );
  }
}
