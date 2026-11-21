import 'package:doc/core/utils/navigation/routes_names.dart';
import 'package:doc/core/utils/secure_storage.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () async {
      if (context.mounted) {
        final String? token = await SecureStorageHelper.getToken();
        print("token : $token");
        if (token != null) {
          Navigator.pushReplacementNamed(context, RoutesNames.home);
        } else {
          Navigator.pushReplacementNamed(context, RoutesNames.login);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Image.asset('assets/logo.png')),
    );
  }
}
