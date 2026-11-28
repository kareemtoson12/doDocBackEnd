import 'package:doc/features/home/models/doctor_specialty_response_model.dart';
import 'package:doc/features/home/models/recommednation_doctors.dart';

sealed class HomeState {}

class HomeIntialStae extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSucessSpecialityState extends HomeState {
  final List<DoctorSpecialtyResponseModel> specialityModel;
  HomeSucessSpecialityState({required this.specialityModel});
}

class HomeSucessRecommendedDoctorState extends HomeState {
  final List<RecommendedDoctor> doctorModel;
  HomeSucessRecommendedDoctorState({required this.doctorModel});
}

class HomeErrorState extends HomeState {
  final String errormessage;
  HomeErrorState({required this.errormessage});
}
