//on generate function
import 'package:doc/core/navigation/routes_names.dart';
import 'package:doc/features/auth/signup/signup_screen.dart';
import 'package:doc/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  if (routeSettings.name == RoutesNames.splash) {
    return MaterialPageRoute(builder: (context) => const SplashScreen());
  }

  if (routeSettings.name == RoutesNames.signUp) {
    return MaterialPageRoute(builder: (context) => const SignupScreen());
  } else {
    return MaterialPageRoute(builder: (context) => Scaffold());
  }
}
