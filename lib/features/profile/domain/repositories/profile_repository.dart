
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';

abstract interface class ProfileRepository {
  Future<BaseResponse<UserEntity>> getProfile();
}