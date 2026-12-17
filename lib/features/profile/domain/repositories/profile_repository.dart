import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';

abstract interface class ProfileRepository {
  Future<BaseResponse<UserEntity>> getProfile();
  Future<BaseResponse<UserEntity>> editProfile(EditProfileParams params);
}