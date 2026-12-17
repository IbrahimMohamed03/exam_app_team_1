

import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';
import 'package:exam_app_team_1/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileUseCase {
  final ProfileRepository profileRepository;

  EditProfileUseCase(this.profileRepository);

  Future<BaseResponse<UserEntity>> call(
    EditProfileParams params,
  ) {
    return profileRepository.editProfile(params);
  }
}
