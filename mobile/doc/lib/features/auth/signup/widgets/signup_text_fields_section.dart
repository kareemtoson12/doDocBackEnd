import 'package:doc/core/utils/validators/auth_validators.dart';
import 'package:doc/features/auth/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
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
          label: "EmailAddress".tr(),
          validator: AppValidators.validateEmail,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: nameController,
          label: "UserName".tr(),
          validator: AppValidators.validateName,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: phoneController,
          label: 'Phone'.tr(),
          validator: AppValidators.validatePhone,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: passwordController,
          label: 'Password'.tr(),
          validator: AppValidators.validatePassword,
        ),
        SizedBox(height: 16),
        CustomTexField(
          controller: passwordConfirmController,
          label: 'ConfirmPassword'.tr(),
          validator: (value) => AppValidators.validateConfirmPassword(
            passwordConfirmController.text,
            passwordController.text,
          ),
        ),
      ],
    );
  }
}
