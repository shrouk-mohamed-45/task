import 'package:app/features/auth/presentation/pages/login_screen.dart';
import 'package:app/features/home/presentation/pages/home_screen.dart';
import 'package:app/features/settings/presentation/pages/settings_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/dependency_injection/service_locator.dart';
import '../../core/utils/app_colors.dart';
import '../auth/presentation/cubit/auth_cubit.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int _currentIndex = 0;

  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    HomeScreen(url: '',),
    const SettingsScreen()
  ];
  void onItemTapped(int index) {
    //if (index == 2) return; // Prevent selection for the floating button
    setState(() {
      _currentIndex = index;
    });
    _pageController.jumpToPage(index);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children:_screens,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.teal.shade800,
              borderRadius: BorderRadius.circular(30),
            ),
            child: BottomNavigationBar(
              onTap: onItemTapped,
              backgroundColor: Colors.transparent,
              currentIndex: _currentIndex,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey.shade500,
              type: BottomNavigationBarType.fixed,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home_filled), label: ''),
                BottomNavigationBarItem(
                    icon: Icon(Icons.settings), label: ''),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
