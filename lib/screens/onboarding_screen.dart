import 'package:flutter/material.dart';
import 'package:ui_design/screens/signup_screen.dart';
import 'package:ui_design/utils/app_background.dart';

class OnboardingData {
  final String imagePath;
  final String description;

  OnboardingData({
    required this.imagePath,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _screens = [
    OnboardingData(
      imagePath: 'assets/images/onboarding1.png',
      description: 'Plan your tasks to do, that \n way you’ll stay organized \n and you won’t skip any',
    ),
    OnboardingData(
      imagePath: 'assets/images/onboarding2.png',
      description: 'Make a full schedule for \n the whole week and stay \n organized and productive \n all days.',
    ),
    OnboardingData(
      imagePath: 'assets/images/onboarding3.png',
      description: 'create a team task, invite \n people and manage your \n work together',
    ),
    OnboardingData(
      imagePath: 'assets/images/onboarding4.png',
      description: 'You informations are \n secure with us',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  late double screenHeight = MediaQuery.sizeOf(context).height;
  late double screenWidth = MediaQuery.sizeOf(context).width;


  @override
  Widget build(BuildContext context) {
    return AppBackground(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _screens.length,
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  itemBuilder: (context, index) {
                    final screen = _screens[index];
                    return Padding(
                      padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            screen.imagePath,
                            height: screenHeight * 0.3,
                          ),
                           SizedBox(height: screenHeight * 0.03),
                          Text(
                            screen.description,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.07,
                  vertical: screenHeight * 0.08,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      children: List.generate(
                        _screens.length,
                            (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 8),
                          height: 8,
                          width: _currentPage == index ? 24 : 8,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        if (_currentPage < _screens.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const SignupScreen()),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _currentPage == _screens.length - 1
                              ? Icons.check
                              : Icons.arrow_forward,
                          color: Colors.black,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),],
          ),
        );
  }
}