import 'package:doc/features/home/widgets/doctor_speciality.dart';
import 'package:doc/features/home/widgets/home_header.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String? name = ModalRoute.of(context)!.settings.arguments as String?;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Column(
            children: [
              HomeHeader(name: name ?? ''),
              SizedBox(height: 40),
              DoctorSpeciality(),
            ],
          ),
        ),
      ),
    );
  }
}
