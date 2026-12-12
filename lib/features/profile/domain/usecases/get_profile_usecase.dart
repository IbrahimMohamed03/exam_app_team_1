
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetProfileUsecase {
  ProfileRepository profileRepository;
  GetProfileUsecase(this.profileRepository);
  Future<BaseResponse<UserEntity>>call() async{
    return await profileRepository.getProfile();
  }
}