
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/profile/data/models/profile_model.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';

abstract interface class ProfileDataSource {
  
  Future<BaseResponse<ProfileModel>> getProfileData();
  Future<BaseResponse<ProfileModel>> editProfileData(
    EditProfileParams params
  );
}