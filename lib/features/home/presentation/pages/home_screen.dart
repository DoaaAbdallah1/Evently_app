
import 'package:flutter/material.dart';

import 'package:evently_app/features/profile/presentation/pages/profile_page.dart';
import 'package:evently_app/features/home/presentation/widgets/home_bottom_nav_bar.dart';

// Import your Home and Favorite pages here.

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  late final List<Widget> pages = [
    const Center(child: Text('Home Page')),
    const Center(child: Text('Favorite Page')),
    ProfilePage(onLogout: () {}),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
