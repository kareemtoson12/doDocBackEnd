import 'package:dio/dio.dart';
import 'package:doc/core/data_source/api_serivce.dart';
import 'package:doc/features/auth/signup/cubit/states.dart';
import 'package:doc/features/auth/signup/models/signuo_reques_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupCubit extends Cubit<SignUpState> {
  SignupCubit() : super(SignUpInitial());
  final ApiSerivce _apiSerivce = ApiSerivce(Dio());

  Future<void> signUp(SignUprRquestModel requestModel) async {
    emit(SignUpLoading());
    try {
      await _apiSerivce.signUp(requestModel);
      emit(SignUpSucess());
    } catch (e) {
      emit(SignUpError(errorMessage: e.toString()));
    }
  }
}
