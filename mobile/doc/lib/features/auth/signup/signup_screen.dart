import 'package:doc/core/widgets/app_button.dart';
import 'package:doc/features/auth/signup/widgets/signup_header.dart';
import 'package:doc/features/auth/signup/widgets/signup_text_fields_section.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConfirmController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SignupHeader(),
                SizedBox(height: 40),
                TextFieldsSection(
                  emailController: emailController,
                  nameController: nameController,
                  phoneController: phoneController,
                  passwordController: passwordController,
                  passwordConfirmController: passwordConfirmController,
                ),
                SizedBox(height: 80),
                AppButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {}
                  },
                  title: "CreateAccountBtn".tr(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
