import 'package:flutter/material.dart';
import 'package:ui_design/screens/calendar_screen.dart';
import 'package:ui_design/screens/home_screen.dart';
import 'package:ui_design/screens/setting_screen.dart';
import 'package:ui_design/screens/task_screen.dart';
import 'package:ui_design/utils/app_background.dart';
import 'package:iconsax/iconsax.dart';

class MyBottomNavBar extends StatefulWidget {
  const MyBottomNavBar({super.key});

  @override
  State<MyBottomNavBar> createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {
  int _currentIndex = 0;

  final List<Widget> _screens = [

    const HomeScreen(),
    const TaskScreen(),
    const CalendarScreen(),
    const SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: _screens[_currentIndex],
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: Colors.transparent,
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.lightBlueAccent,
              unselectedItemColor: Colors.white,
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: [
                _buildNavItem(Iconsax.home, "",  0),
                _buildNavItem(Iconsax.task, "", 1),
                _buildNavItem(Iconsax.calendar, "", 2),
                _buildNavItem(Iconsax.setting, "", 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon,String label, int index) {
    bool isSelected = _currentIndex == index;

    return BottomNavigationBarItem(
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            width: isSelected ? 16 : 0,
            height: 2,
            color: Colors.white,
          ),
        ],
      ),
      label: label
    );
  }
}



