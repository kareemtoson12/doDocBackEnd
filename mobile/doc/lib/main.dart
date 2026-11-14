import 'package:doc/core/navigation/navigator.dart';
import 'package:doc/core/navigation/routes_names.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

void main() {
  EasyLocalization(
    supportedLocales: [Locale('en', 'US'), Locale('ar', 'EG')],
    path: 'assets/translations', // <-- change the path of the translation files
    fallbackLocale: Locale('ar', 'EG'),
    child: MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: RoutesNames.splash,
      onGenerateRoute: generateRoute,
    );
  }
}
