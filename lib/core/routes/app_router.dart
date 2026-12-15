
import 'package:evently_app/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/material.dart';

import '../../features/intro/presentation/pages/intro_page.dart';

abstract final class AppRoutes {
  static const String intro = '/';
  static const String home = '/home';
}

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(
    RouteSettings settings,
  ) {
    switch (settings.name) {
      case AppRoutes.intro:
        return MaterialPageRoute(
          builder: (_) => const IntroPage(),
          settings: settings,
        );
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page Not Found'),
            ),
          ),
        );
    }
  }
}
