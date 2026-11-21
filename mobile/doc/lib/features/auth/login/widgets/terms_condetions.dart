import 'package:doc/core/utils/navigation/routes_names.dart';
import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:flutter/material.dart';

class TermsCondetions extends StatelessWidget {
  const TermsCondetions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(' By signing up, you agree to our  Terms and privacy policy'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Already have an account? '),
            TextButton(
              child: Text(
                'SignUp',
                style: StyelsManager.blue30Bold.copyWith(fontSize: 20),
              ),
              onPressed: () {
                Navigator.pushNamed(context, RoutesNames.signUp);
              },
            ),
          ],
        ),
      ],
    );
  }
}
