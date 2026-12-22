

import 'package:dio/dio.dart';
import 'package:exam_app_team_1/core/constants/app_endpoints.dart';
import 'package:exam_app_team_1/features/profile/data/models/profile_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_client.g.dart';
@RestApi()
@LazySingleton()
abstract class ProfileApiClient {
  @factoryMethod
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;
  @GET(AppEndpoints.getLoggedUser)
  Future<ProfileModel>getProfileData();

  @PUT(AppEndpoints.editProfile)
  Future<ProfileModel>editProfileData(
    @Body()Map<String,dynamic>body
  );
}
