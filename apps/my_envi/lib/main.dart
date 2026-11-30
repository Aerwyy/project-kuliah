import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/tracking_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyEnviApp());
}

class MyEnviApp extends StatelessWidget {
  const MyEnviApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Envi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const WelcomeScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  final String userName;

  const MainNavigationScreen({
    super.key,
    this.userName = 'Arya Putra Perdana',
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  void _goToTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        userName: widget.userName,
        onGoToRewards: () => _goToTab(2),
        onGoToTracking: () => _goToTab(1),
      ),
      TrackingScreen(onBackToHome: () => _goToTab(0)),
      RewardsScreen(userName: widget.userName),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _goToTab,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.navInactive,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping_rounded),
            label: 'Pelacakan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars_rounded),
            label: 'Tukar Poin',
          ),
        ],
      ),
    );
  }
}