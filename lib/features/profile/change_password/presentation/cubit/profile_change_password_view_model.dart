import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';

import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_response_entity.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/usecases/change_password_usecase.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_events.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ProfileChangePasswordCubit extends Cubit<ProfileChangePasswordState>{
  final ChangePasswordUsecase _changePasswordUsecase;
  ProfileChangePasswordCubit( {required this._changePasswordUsecase}) : super(ProfileChangePasswordState());

  Future<void> onEvent(ProfileChangePasswordEvents event)async {
      switch(event){
        case ChangePasswordEvent():
        _changePassword(event.params);
      }
  }
  
  Future<void> _changePassword(ChangePasswordParams params)async{
     emit(state.copyWith(profileChangePasswordState: state.profileChangePasswordState.copyWith(isLoading: true,errMsg: null,isSuccess: false)));
    BaseResponse<ChangePasswordResponseEntity> response = await _changePasswordUsecase(params);
    switch(response){
       
      case SuccessBaseResponse<ChangePasswordResponseEntity>():
       emit(state.copyWith(profileChangePasswordState:  state.profileChangePasswordState.copyWith(isLoading: false,data: response.data, errMsg: null,isSuccess: true,)));
      case ErrorBaseResponse<ChangePasswordResponseEntity>():
       emit(state.copyWith(profileChangePasswordState:  state.profileChangePasswordState.copyWith(isLoading: false,errMsg: response.errorMsg,isSuccess: false)));
    }
  }
}