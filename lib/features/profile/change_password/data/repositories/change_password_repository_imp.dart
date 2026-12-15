
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/profile/change_password/api/datasources/change_password_datasource_imp.dart';
import 'package:exam_app_team_1/features/profile/change_password/data/datasources/change_password_datasource.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/repositories/change_password_repository.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ChangePasswordRepository)
class ChangePasswordRepositoryImp implements ChangePasswordRepository{
  final ChangePasswordDatasource changePasswordDatasource;
  ChangePasswordRepositoryImp(this.changePasswordDatasource);
  @override
  Future<BaseResponse> changePassword(ChangePasswordParams params) async{
    final response=await changePasswordDatasource.changePassword(params);
    switch(response){
      
      case SuccessBaseResponse():
       return SuccessBaseResponse(response.data);
      case ErrorBaseResponse():
         return ErrorBaseResponse(errorObj: response.errorObj);
    }
  }
  
}