class LoginRequestModel {
  late String email;
  late String password;
  late bool rememberMe;

  LoginRequestModel({
    required this.email,
    required this.password,
    required this.rememberMe,
  });

  Map<String, dynamic> toJson() {
    return {"email": email, "password": password, "remember_me": rememberMe};
  }
}
