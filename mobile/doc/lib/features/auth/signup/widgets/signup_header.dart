import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topLeft,
          child: Text('CreateAccountBtn'.tr(), style: StyelsManager.blue30Bold),
        ),

        SizedBox(height: 15),
        Text("SignUpDesc".tr(), style: StyelsManager.grey17W400),
      ],
    );
  }
}
