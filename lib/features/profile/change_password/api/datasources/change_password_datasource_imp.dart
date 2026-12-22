
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/core/utils/safe_call.dart';
import 'package:exam_app_team_1/features/profile/change_password/api/api_clients/change_password_api_client.dart';
import 'package:exam_app_team_1/features/profile/change_password/data/datasources/change_password_datasource.dart';
import 'package:exam_app_team_1/features/profile/change_password/data/models/change_password_response.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ChangePasswordDatasource)
class ChangePasswordDatasourceImp implements ChangePasswordDatasource{
  final ChangePasswordApiClient changePasswordApiClient;
  ChangePasswordDatasourceImp(this.changePasswordApiClient);
  @override
  Future<BaseResponse<ChangePasswordResponse>> changePassword(ChangePasswordParams params) async{
    return safeCall(()=>changePasswordApiClient.changePassword(params));
  }
  
}