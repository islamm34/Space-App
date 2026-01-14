import 'package:flutter/material.dart';
import 'package:space_app/screens/explore_earth.dart';
import 'package:space_app/screens/explore_mercury.dart';
import 'package:space_app/screens/screen_two.dart';
import 'screens/screen_zero.dart';
import 'screens/screen_one.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const ScreenZero(),
        '/screenOne': (context) => const ScreenOne(),
        '/ExploreEarth': (context) => const ExploreEarth(),
        '/ScreenTwo': (context) => const ScreenTwo(),
        '/ExploreMars': (context) => const ExploreMars(),
      },
    );
  }
}
