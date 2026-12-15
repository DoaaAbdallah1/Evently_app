import 'package:evently_app/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProfilePage(onLogout: () {}),
    );
  }
}