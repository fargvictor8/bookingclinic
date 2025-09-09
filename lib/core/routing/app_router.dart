import 'package:bookingclinic/features/auth/log_in/widgets/login_screen.dart';
import 'package:bookingclinic/features/home/home_screen.dart';
import 'package:bookingclinic/features/onboarding/onboarding_screen.dart';
import 'package:bookingclinic/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

import '../../features/auth/signup_screen.dart';
import 'routes.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashScreen:
        return _createRoute(SplashScreen());

      case Routes.loginscreen:
        return _createRoute(LoginScreen());

      case Routes.onboarding:
        return _createRoute(OnboardingScreen());

      case Routes.signupscreen:
        return _createRoute(SignupScreen());

      case Routes.homescreen:
        return _createRoute(HomeScreen());
    }
    return null;
  }

  PageRouteBuilder _createRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
