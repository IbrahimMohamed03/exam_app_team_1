
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/profile/data/models/profile_model.dart';

abstract interface class ProfileDataSource {
  
  Future<BaseResponse<ProfileModel>> getProfileData();
}