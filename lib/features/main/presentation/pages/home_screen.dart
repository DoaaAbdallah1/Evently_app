import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/routes/app_router.dart';
import 'package:evently_app/features/main/tabs/favorite/presentation/screen/favorite_screen.dart';
import 'package:evently_app/features/main/tabs/home/presentation/screen/home_tab_screen.dart';
import 'package:flutter/material.dart';

import 'package:evently_app/features/main/tabs/profile/presentation/pages/profile_page.dart';
import 'package:evently_app/features/main/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:iconsax/iconsax.dart';

// Import your Home and Favorite pages here.

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  late final List<Widget> pages = [
    HomeTabScreen(),
    FavoriteScreen(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: context.width * 0.05,
            left: context.width * 0.05,
            right: context.width * 0.05,
          ),
          child: IndexedStack(index: currentIndex, children: pages),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 12,
              color: context.colorScheme.primary.withAlpha(80),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushNamed(AppRoutes.createEvent);
          },
          shape: RoundedRectangleBorder(borderRadius: .circular(50)),
          child: Icon(Iconsax.add),
        ),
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
