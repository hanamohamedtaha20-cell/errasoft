import 'package:errasoft/features/bottom_nav_bar/ui/screens/bottom_nav_bar_screen.dart';
import 'package:flutter/material.dart';
import 'features/home/ui/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNavBarScreen( ),
    );
  }
}




