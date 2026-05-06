import 'package:flutter/material.dart';
import 'package:ui_design/bottom_nav_bar.dart';
import 'package:ui_design/screens/onboarding_screen.dart';
import 'package:ui_design/screens/splash_screen.dart';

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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyBottomNavBar(),
    );
  }
}

