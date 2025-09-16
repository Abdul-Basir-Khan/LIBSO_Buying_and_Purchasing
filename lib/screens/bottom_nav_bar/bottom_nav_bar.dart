import 'package:flutter/material.dart';
import 'package:libso/screens/bottom_nav_bar/home_screen/home_screen.dart';
import 'package:libso/screens/bottom_nav_bar/my_ads/my_ads.dart';
import 'package:svg_flutter/svg.dart';
import '../../../themes/app_colors.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({Key? key}) : super(key: key);

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  // Replace these with your real pages
  final List<Widget> _pages = [
    HomeScreen(), // Home
    Container(color: Colors.orange), // Chat
    MyAds(),  // My Ad
    Container(color: Colors.blue),   // Notification
    Container(color: Colors.purple), // Profile
  ];

  @override
  Widget build(BuildContext context) {
    final Color selectedColor   = AppColors.primaryColor;
    final Color unselectedColor = const Color(0xFF9D9D9D);

    return Scaffold(
      backgroundColor:Color(0xFF1B1A1F),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor:Color(0xFF1B1A1F),
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        selectedFontSize: 10,
        unselectedFontSize: 10,
        iconSize: 24,
        elevation: 5,
        selectedItemColor: selectedColor,
        unselectedItemColor: unselectedColor,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/sign_up/home.svg',
              color: _currentIndex == 0 ? selectedColor : unselectedColor,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/sign_up/chat.svg',
              color: _currentIndex == 1 ? selectedColor : unselectedColor,
            ),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundColor: selectedColor,
              radius: 16,
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
            label: 'My Ad',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/sign_up/notification.svg',
              color: _currentIndex == 3 ? selectedColor : unselectedColor,
            ),
            label: 'Notification',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/sign_up/man.svg',
              color: _currentIndex == 4 ? selectedColor : unselectedColor,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
