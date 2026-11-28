import 'package:dio/dio.dart';
import 'package:doc/features/auth/login/models/login_request_model.dart';
import 'package:doc/features/auth/login/models/login_response_model.dart';
import 'package:doc/features/auth/signup/models/signuo_reques_model.dart';
import 'package:doc/features/auth/signup/models/signup_response_model.dart';
import 'package:doc/features/home/models/doctor_specialty_response_model.dart';
import 'package:doc/features/home/models/recommednation_doctors.dart';
import 'package:retrofit/retrofit.dart';

part 'api_serivce.g.dart';

@RestApi(baseUrl: "https://docdoc-plum.vercel.app/api/v1/")
abstract class ApiSerivce {
  factory ApiSerivce(Dio dio, {String? baseUrl}) => _ApiSerivce(dio);

  @POST("auth/register")
  Future<SignupResponseModel> signUp(@Body() SignUprRquestModel requestModel);
  @POST("auth/login")
  Future<LoginResponseModel> login(@Body() LoginRequestModel requestModel);
  @GET("specializations")
  Future<DoctorSpecialtyResponse> getSpecializations();
  @GET('doctors/recommended')
  Future<RecommendationDoctorsResponse> getRecommendedDoctors();
}
