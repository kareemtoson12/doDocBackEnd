import 'package:doc/features/home/models/doctor_specialty_response_model.dart';

sealed class AllSpecializationsState {}

final class AllSpecializationsInitial extends AllSpecializationsState {}

final class AllSpecializationsLoading extends AllSpecializationsState {}

final class AllSpecializationsSucess extends AllSpecializationsState {
  final List<DoctorSpecialtyResponseModel> doctorSpecialties;
  AllSpecializationsSucess({required this.doctorSpecialties});
}

final class AllSpecializationsError extends AllSpecializationsState {
  final String error;
  AllSpecializationsError({required this.error});
}
