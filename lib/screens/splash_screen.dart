import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ui_design/bottom_nav_bar.dart';
import 'package:ui_design/screens/onboarding_screen.dart';
import 'package:ui_design/utils/app_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  late double screenHeight = MediaQuery.sizeOf(context).height;

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {

      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => MyBottomNavBar(),
          ),
        );

      } else {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardingScreen(),
          ),
        );

      }

    });
  }

  @override
  Widget build(BuildContext context) {

    return AppBackground(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(
              "assets/images/checkmark.png",
              scale: 2,
            ),

            SizedBox(height: screenHeight * 0.02),

            const Text(
              'DO IT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: screenHeight * 0.25),

            const Text(
              "v 1.0.0",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }
}