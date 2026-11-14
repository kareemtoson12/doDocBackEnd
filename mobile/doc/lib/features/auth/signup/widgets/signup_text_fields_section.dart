import 'package:doc/core/validators/auth_validators.dart';
import 'package:doc/features/auth/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class TextFieldsSection extends StatelessWidget {
  const TextFieldsSection({
    super.key,
    required this.emailController,
    required this.nameController,
    required this.phoneController,
    required this.passwordController,
    required this.passwordConfirmController,
  });

  final TextEditingController emailController;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController passwordConfirmController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTexField(
          controller: emailController,
          label: 'Email',
          validator: AppValidators.validateEmail,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: nameController,
          label: 'Name',
          validator: AppValidators.validateName,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: phoneController,
          label: 'Phone',
          validator: AppValidators.validatePhone,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: passwordController,
          label: 'Password',
          validator: AppValidators.validatePassword,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: passwordConfirmController,
          label: 'Confirm Password',
          validator: (value) => AppValidators.validateConfirmPassword(
            passwordConfirmController.text,
            passwordController.text,
          ),
        ),
      ],
    );
  }
}
