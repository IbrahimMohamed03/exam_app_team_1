
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/profile/data/datasources/profile_data_source.dart';
import 'package:exam_app_team_1/features/profile/data/models/profile_model.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';
import 'package:exam_app_team_1/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImp implements ProfileRepository{
  ProfileDataSource profileDataSource;
  ProfileRepositoryImp(this.profileDataSource);
  Future<BaseResponse<UserEntity>> getProfile()async{
    final response = await profileDataSource.getProfileData();
    switch(response){
      
      case SuccessBaseResponse<ProfileModel>():
      final userData = response.data.user.toDomain();

        return SuccessBaseResponse<UserEntity>(userData);
      case ErrorBaseResponse<ProfileModel>():
        return ErrorBaseResponse(errorObj: response.errorObj);
    }
  }

  @override
  Future<BaseResponse<UserEntity>> editProfile(EditProfileParams params)async {
   final response = await profileDataSource.editProfileData(params);
   switch(response){
      
      case SuccessBaseResponse<ProfileModel>():
      final userData = response.data.user.toDomain();

        return SuccessBaseResponse<UserEntity>(userData);
      case ErrorBaseResponse<ProfileModel>():
        return ErrorBaseResponse(errorObj: response.errorObj);
    }
  }

  

 
}