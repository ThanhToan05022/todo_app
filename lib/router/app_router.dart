import 'package:get/get.dart';
import 'package:todolist_app/page/splash/splash_screen.dart';
import 'package:todolist_app/page/auth/login_screen.dart';
import 'package:todolist_app/page/auth/register_screen.dart';
import 'package:todolist_app/page/home/home_screen.dart';
import 'package:todolist_app/page/settings/settings_screen.dart';

import 'package:todolist_app/page/splash/onboarding/onboarding_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String settings = '/settings';

  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => const Splashscreen(),
    ),
    GetPage(
      name: onboarding,
      page: () => const Onboardingscreen(),
    ),
    GetPage(
      name: login,
      page: () => const Loginscreen(),
    ),
    GetPage(
      name: register,
      page: () => const Registerscreen(),
    ),
    GetPage(
      name: home,
      page: () => const Homescreen(),
    ),
    GetPage(
      name: settings,
      page: () => const SettingsScreen(),
    ),
  ];
}
