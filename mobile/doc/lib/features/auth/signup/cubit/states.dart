sealed class SignUpState {}

class SignUpInitial extends SignUpState {}

class SignUpLoading extends SignUpState {}

class SignUpSucess extends SignUpState {}

class SignUpError extends SignUpState {
  final String errorMessage;
  SignUpError({required this.errorMessage});
}
