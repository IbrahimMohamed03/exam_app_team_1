
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';

abstract interface class ChangePasswordDatasource {
  
  Future<BaseResponse> changePassword(ChangePasswordParams params);
}