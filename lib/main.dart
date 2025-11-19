import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_page.dart';
import 'favorite_page.dart';
import 'user_page.dart';
import 'movie_controller.dart';

void main() {
  Get.put(MovieController());
  runApp(const MyMovieApp());
}

class MyMovieApp extends StatefulWidget {
  const MyMovieApp({Key? key}) : super(key: key);

  @override
  State<MyMovieApp> createState() => _MyMovieAppState();
}

class _MyMovieAppState extends State<MyMovieApp> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    FavoritePage(),
    UserPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F1F1F),
          elevation: 0,
        ),
      ),
      home: Scaffold(
        body: SafeArea(child: pages[currentIndex]),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          backgroundColor: const Color(0xFF0F0F0F),
          selectedItemColor: Colors.deepPurpleAccent,
          unselectedItemColor: Colors.white70,
          onTap: (idx) => setState(() => currentIndex = idx),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
          ],
        ),
      ),
    );
  }
}