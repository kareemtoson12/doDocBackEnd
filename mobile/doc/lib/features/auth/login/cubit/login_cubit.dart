import 'package:dio/dio.dart';
import 'package:doc/core/data_source/api_serivce.dart';
import 'package:doc/core/utils/secure_storage.dart';
import 'package:doc/features/auth/login/cubit/states.dart';
import 'package:doc/features/auth/login/models/login_request_model.dart';
import 'package:doc/features/auth/login/models/login_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  final ApiSerivce _apiSerivce = ApiSerivce(Dio());

  Future<void> login(LoginRequestModel loginRequest) async {
    emit(LoginLoading());
    try {
      final LoginResponseModel res = await _apiSerivce.login(loginRequest);

      final String token = res.data.token.toString();
      if (token.isNotEmpty) {
        await SecureStorageHelper.saveToken(token);
      }
      emit(LoginSuccess(loginResponseModel: res));
    } catch (e) {
      emit(LoginError(error: e.toString()));
    }
  }
}
