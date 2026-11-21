import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:flutter/material.dart';

class DoctorSpeciality extends StatelessWidget {
  const DoctorSpeciality({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Doctor Speciality', style: StyelsManager.bold25Black),
            SizedBox(width: 20),
            TextButton(
              onPressed: () {},
              child: Text(
                'See All',
                style: StyelsManager.blue30Bold.copyWith(fontSize: 18),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage('assets/images/icon.png'),
                    ),
                    Text('Dentist'),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
