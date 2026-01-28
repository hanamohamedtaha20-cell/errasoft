


import 'package:errasoft/features/home/ui/screens/home_screen.dart';
import 'package:flutter/material.dart';

import '../../../home/ui/screens/message_screen.dart';
import '../../../profile/ui/screens/profile_screen.dart';
import '../../../home/ui/screens/request_screen.dart';
import '../../../home/ui/widget/home_content.dart';

  class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const RequestScreen(),
    const MessagesScreen(),
    const ProfileScreen(),
  ];
  final List<String> appBarTitles=[
    "NeighbourCare",
    "Requests",
    "Messages",
    "Profile"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(appBarTitles[_currentIndex]),
        centerTitle: true,
      ),
      body:_pages[_currentIndex] ,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
