import 'package:flutter/material.dart';
import 'package:glamgirl/screens/beranda_page.dart';
import 'package:glamgirl/screens/explore_page.dart';
import 'package:glamgirl/screens/main_page.dart';
import 'package:glamgirl/screens/profile_page.dart';
import 'package:glamgirl/screens/wishlist_page.dart';
import 'package:glamgirl/screens/product_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Glam Girl',
      theme: ThemeData(
        fontFamily: 'Sans',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}
