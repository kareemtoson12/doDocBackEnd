import 'package:doc/core/navigation/navigator.dart';
import 'package:doc/core/navigation/routes_names.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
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
