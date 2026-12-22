
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_response_entity.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/repositories/change_password_repository.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ChangePasswordUsecase {
  final ChangePasswordRepository changePasswordRepository;
  ChangePasswordUsecase(this.changePasswordRepository);
  Future<BaseResponse<ChangePasswordResponseEntity>> call(ChangePasswordParams params){
    return changePasswordRepository.changePassword(params);
  }
}