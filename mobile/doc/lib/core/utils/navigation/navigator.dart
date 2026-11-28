//on generate function
import 'package:doc/core/utils/navigation/routes_names.dart';
import 'package:doc/features/allspecializations/all_specializations_screen.dart';
import 'package:doc/features/allspecializations/cubit/cubit.dart';
import 'package:doc/features/auth/login/cubit/login_cubit.dart';
import 'package:doc/features/auth/login/login_screen.dart';
import 'package:doc/features/auth/signup/cubit/signup_cubit.dart';
import 'package:doc/features/auth/signup/signup_screen.dart';
import 'package:doc/features/home/cubit/home_cubit.dart';
import 'package:doc/features/home/home_screen.dart';
import 'package:doc/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  if (routeSettings.name == RoutesNames.splash) {
    return MaterialPageRoute(builder: (context) => const SplashScreen());
  }

  if (routeSettings.name == RoutesNames.signUp) {
    return MaterialPageRoute(
      builder: (context) => BlocProvider(
        create: (context) => SignupCubit(),
        child: const SignupScreen(),
      ),
    );
  }

  if (routeSettings.name == RoutesNames.login) {
    return MaterialPageRoute(
      builder: (context) => BlocProvider(
        create: (context) => LoginCubit(),
        child: const LoginScreen(),
      ),
    );
  }
  if (routeSettings.name == RoutesNames.home) {
    return MaterialPageRoute(
      builder: (context) => BlocProvider(
        create: (context) => HomeCubit()
          ..getSpeciality()
          ..getRecommendedDoctors(),
        child: const HomeScreen(),
      ),
      settings: routeSettings,
    );
  }
  if (routeSettings.name == RoutesNames.allSpecializations) {
    return MaterialPageRoute(
      builder: (context) => BlocProvider(
        create: (context) => AllSpecializationsCubit()..getSpeciality(),
        child: AllSpecializationsScreen(),
      ),
    );
  } else {
    return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
