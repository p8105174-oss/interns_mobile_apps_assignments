import 'package:flutter/material.dart';

class SearchBottomNav extends StatefulWidget {
  const SearchBottomNav({super.key});

  @override
  State<SearchBottomNav> createState() => _SearchBottomNavState();
}

class _SearchBottomNavState extends State<SearchBottomNav> {
  int _index = 1;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _index,
      type: BottomNavigationBarType.fixed,
      onTap: (i) => setState(() => _index = i),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
        BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Learning'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
