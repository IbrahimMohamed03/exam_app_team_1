import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/core/utils/safe_call.dart';
import 'package:exam_app_team_1/features/profile/api/api_clients/profile_client.dart';
import 'package:exam_app_team_1/features/profile/data/datasources/profile_data_source.dart';
import 'package:exam_app_team_1/features/profile/data/models/profile_model.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileDataSource)
class ProfileDataSourceImp implements ProfileDataSource{
  final ProfileApiClient profileApiClient;
  ProfileDataSourceImp(this.profileApiClient);

  @override
  Future<BaseResponse<ProfileModel>> getProfileData() {
    return safeCall(()=>profileApiClient.getProfileData());
  }

  @override
  Future<BaseResponse<ProfileModel>> editProfileData(EditProfileParams params) {
    return safeCall(()=>profileApiClient.editProfileData(params.toJson()));
  }
  
}