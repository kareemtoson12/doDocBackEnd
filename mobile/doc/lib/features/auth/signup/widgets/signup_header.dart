import 'package:doc/core/styels/styels_manager.dart';
import 'package:flutter/material.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topLeft,
          child: Text('Create Account', style: StyelsManager.blue30Bold),
        ),

        SizedBox(height: 15),
        Text(
          "Sign up now and start exploring all that our app has to offer. We're excited to welcome you to our community!",
          style: StyelsManager.grey17W400,
        ),
      ],
    );
  }
}
