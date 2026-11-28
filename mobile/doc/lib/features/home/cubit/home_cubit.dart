import 'package:dio/dio.dart';
import 'package:doc/core/data_source/api_serivce.dart';
import 'package:doc/features/home/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeIntialStae());
  final ApiSerivce _apiService = ApiSerivce(Dio());
  //get speciality
  Future<void> getSpeciality() async {
    emit(HomeLoadingState());
    try {
      final result = await _apiService.getSpecializations();
      emit(
        HomeSucessSpecialityState(specialityModel: result.data.specializations),
      );
    } catch (e) {
      emit(HomeErrorState(errormessage: e.toString()));
    }
  }

  //get recommended doctors
  Future<void> getRecommendedDoctors() async {
    emit(HomeLoadingState());
    try {
      final result = await _apiService.getRecommendedDoctors();
      emit(
        HomeSucessRecommendedDoctorState(
          doctorModel: result.data.recommendedDoctors,
        ),
      );
    } catch (e) {
      emit(HomeErrorState(errormessage: e.toString()));
    }
  }
}
