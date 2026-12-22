
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_response_entity.dart';

abstract interface class ChangePasswordRepository {

  Future<BaseResponse<ChangePasswordResponseEntity>> changePassword(ChangePasswordParams params);
}