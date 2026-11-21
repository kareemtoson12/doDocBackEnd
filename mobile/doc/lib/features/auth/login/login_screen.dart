import 'package:doc/core/utils/navigation/routes_names.dart';
import 'package:doc/core/utils/widgets/app_button.dart';
import 'package:doc/features/auth/login/cubit/login_cubit.dart';
import 'package:doc/features/auth/login/cubit/states.dart';
import 'package:doc/features/auth/login/models/login_request_model.dart';
import 'package:doc/features/auth/login/widgets/login_header.dart';
import 'package:doc/features/auth/login/widgets/login_textfields.dart';
import 'package:doc/features/auth/login/widgets/terms_condetions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Form(
            child: Column(
              children: [
                LoginHeader(),
                SizedBox(height: 16),
                LoginTextfields(
                  emailController: emailController,
                  passwordController: passwordController,
                ),
                SizedBox(height: 60),
                BlocListener<LoginCubit, LoginState>(
                  listener: (context, state) {
                    if (state is LoginSuccess) {
                      Navigator.pushNamed(
                        context,
                        RoutesNames.home,
                        arguments: state.loginResponseModel.data.user.name,
                      );
                    } else if (state is LoginError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.error),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else if (state is LoginLoading) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(child: CircularProgressIndicator()),
                        ),
                      );
                    }
                  },
                  child: AppButton(
                    onPressed: () {
                      context.read<LoginCubit>().login(
                        LoginRequestModel(
                          email: emailController.text,
                          password: passwordController.text,
                          rememberMe: true,
                        ),
                      );
                    },
                    title: "LoginBtn".tr(),
                  ),
                ),
                SizedBox(height: 60),

                TermsCondetions(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
