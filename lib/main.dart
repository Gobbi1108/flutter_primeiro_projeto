import 'package:copy_of_instagram/pages/instagram.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

var tentativaThemeInstagram = ThemeData(
  primaryColor: Colors.black,
  scaffoldBackgroundColor: Colors.black,
  iconTheme: IconThemeData(color: Colors.white),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(backgroundColor: Colors.black),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: tentativaThemeInstagram,
      home: const Instagram(),
    );
  }
}
