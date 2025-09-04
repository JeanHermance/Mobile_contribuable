import 'package:contribuable/src/core/app_color.dart';
import 'package:contribuable/src/screens/Tab/home_tab.dart';
import 'package:contribuable/src/screens/Tab/market_tab.dart';
import 'package:contribuable/src/screens/Tab/menu_tab.dart';
import 'package:contribuable/src/screens/Tab/notification_tab.dart';
import 'package:contribuable/src/screens/Tab/payement_history_tab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeTab(),
    MarketTab(),
    PayementHistoryTab(),
    NotificationsTab(),
    MenuTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: AppColors.getPrimary(context),
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: AppColors.getPrimary(context),
          selectedItemColor: AppColors.getButtonText(context),
          unselectedItemColor: AppColors.getIconUnselected(context),
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Marché'),
            BottomNavigationBarItem(icon: Icon(Icons.payments), label: 'Historique'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
          ],
        ),
      ),
    );
  }
}
