import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topLeft,
          child: Text('WelcomeBack'.tr(), style: StyelsManager.blue30Bold),
        ),

        SizedBox(height: 15),
        Text("LoginDesc".tr(), style: StyelsManager.grey17W400),
      ],
    );
  }
}
