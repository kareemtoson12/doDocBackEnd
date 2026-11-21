import 'package:doc/core/utils/navigation/routes_names.dart';
import 'package:doc/core/utils/widgets/app_button.dart';
import 'package:doc/features/auth/signup/cubit/signup_cubit.dart';
import 'package:doc/features/auth/signup/cubit/states.dart';
import 'package:doc/features/auth/signup/models/signuo_reques_model.dart';
import 'package:doc/features/auth/signup/widgets/signup_header.dart';
import 'package:doc/features/auth/signup/widgets/signup_text_fields_section.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
                BlocListener<SignupCubit, SignUpState>(
                  listener: (context, state) {
                    if (state is SignUpSucess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("SignUpSuccess".tr()),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pushReplacementNamed(
                        context,
                        RoutesNames.login,
                      );
                    }
                    if (state is SignUpError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                    if (state is SignUpLoading) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(child: CircularProgressIndicator()),
                        ),
                      );
                    }
                  },

                  child: AppButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<SignupCubit>().signUp(
                          SignUprRquestModel(
                            email: emailController.text,
                            name: nameController.text,
                            password: passwordController.text,
                            passwordConfirmation:
                                passwordConfirmController.text,
                            phone: phoneController.text,
                          ),
                        );
                      }
                    },
                    title: "CreateAccountBtn".tr(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
