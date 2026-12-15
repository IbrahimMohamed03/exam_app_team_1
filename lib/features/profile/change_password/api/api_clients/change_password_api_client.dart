
import 'package:dio/dio.dart';
import 'package:exam_app_team_1/core/constants/app_endpoints.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'change_password_api_client.g.dart';

@RestApi()
@LazySingleton()

abstract class ChangePasswordApiClient {
  @factoryMethod
  factory ChangePasswordApiClient(Dio dio) = _ChangePasswordApiClient;
  @PATCH(AppEndpoints.profileChangePassword)
  Future<void> changePassword(
    @Body() ChangePasswordParams body
  );
}