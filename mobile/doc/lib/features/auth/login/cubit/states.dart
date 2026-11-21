import 'package:doc/features/auth/login/models/login_response_model.dart';

sealed class LoginState {}

class LoginInitial implements LoginState {}

class LoginLoading implements LoginState {}

class LoginSuccess implements LoginState {
  final LoginResponseModel loginResponseModel;

  LoginSuccess({required this.loginResponseModel});
}

class LoginError implements LoginState {
  final String error;
  LoginError({required this.error});
}
