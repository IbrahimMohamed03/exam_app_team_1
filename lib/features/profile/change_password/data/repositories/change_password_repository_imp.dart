
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/core/storage/token_storage.dart';
import 'package:exam_app_team_1/features/profile/change_password/data/datasources/change_password_datasource.dart';
import 'package:exam_app_team_1/features/profile/change_password/data/models/change_password_response.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_response_entity.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/repositories/change_password_repository.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ChangePasswordRepository)
class ChangePasswordRepositoryImp implements ChangePasswordRepository{
  final ChangePasswordDatasource changePasswordDatasource;
  final TokenStorage tokenStorage;
  ChangePasswordRepositoryImp(this.changePasswordDatasource,this.tokenStorage);
  @override
  Future<BaseResponse<ChangePasswordResponseEntity>> changePassword(ChangePasswordParams params) async{
    final response=await changePasswordDatasource.changePassword(params);
    switch(response){
      
      case SuccessBaseResponse<ChangePasswordResponse>():
      await tokenStorage.clearToken();
      if (response.data.token != null) {
      await tokenStorage.saveToken(response.data.token, persist: true);
      }
       return SuccessBaseResponse<ChangePasswordResponseEntity>(response.data.toDomain());
      case ErrorBaseResponse<ChangePasswordResponse>():
         return ErrorBaseResponse<ChangePasswordResponseEntity>(errorObj: response.errorObj);
    }
  }
  
}