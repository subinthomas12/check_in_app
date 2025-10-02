import 'package:check_in_app/features/auth/presentation/pages/login_screen.dart';
import 'package:check_in_app/features/home/presentation/pages/home_screen.dart';
import 'package:check_in_app/features/navigation/main_navigation.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String login = '/login';
   static const String mainNavigation = '/main';
  static const String home = '/home';
 

  static Map<String, WidgetBuilder> get routes => {
    login: (context) => const LoginScreen(),
    mainNavigation: (context) => const MainNavigation(),
    home: (context) => const HomeScreen(),
   
  };
}
