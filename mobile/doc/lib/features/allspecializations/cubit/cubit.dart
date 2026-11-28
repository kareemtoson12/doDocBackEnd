import 'package:dio/dio.dart';
import 'package:doc/core/data_source/api_serivce.dart';
import 'package:doc/features/allspecializations/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllSpecializationsCubit extends Cubit<AllSpecializationsState> {
  final ApiSerivce _apiService = ApiSerivce(Dio());

  AllSpecializationsCubit() : super(AllSpecializationsInitial());
  //get speciality
  Future<void> getSpeciality() async {
    emit(AllSpecializationsLoading());
    try {
      final result = await _apiService.getSpecializations();
      emit(
        AllSpecializationsSucess(
          doctorSpecialties: result.data.specializations,
        ),
      );
    } catch (e) {
      emit(AllSpecializationsError(error: e.toString()));
    }
  }
}
