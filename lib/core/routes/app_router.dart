
import 'package:evently_app/features/auth/presentation/pages/forget_password_screen.dart';
import 'package:evently_app/features/main/presentation/pages/home_screen.dart';
import 'package:evently_app/features/auth/presentation/pages/login_screen.dart';
import 'package:evently_app/features/auth/presentation/pages/register_screen.dart';
import 'package:flutter/material.dart';

import '../../features/intro/presentation/pages/intro_page.dart';

abstract final class AppRoutes {
  static const String intro = '/';
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgetPassword = '/forget-password';
  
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
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case AppRoutes.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(
          builder: (_) => const ForgetPasswordScreen(),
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
