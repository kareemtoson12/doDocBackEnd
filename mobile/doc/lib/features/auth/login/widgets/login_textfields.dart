import 'package:doc/core/utils/validators/auth_validators.dart';
import 'package:doc/features/auth/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LoginTextfields extends StatelessWidget {
  const LoginTextfields({
    super.key,
    required this.emailController,

    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTexField(
          controller: emailController,
          label: "EmailAddress".tr(),
          validator: AppValidators.validateEmail,
        ),
        SizedBox(height: 16),

        CustomTexField(
          controller: passwordController,
          label: 'Password'.tr(),
          validator: AppValidators.validatePassword,
        ),
      ],
    );
  }
}
