
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_events.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ProfileCubit extends Cubit<ProfileState>{
  final GetProfileUsecase _getProfileUsecase;
  ProfileCubit(this._getProfileUsecase) : super(ProfileState());
  Future<void> onEvent(ProfileEvents event)async {
      switch(event){
        case GetProfileEvent():
        _getProfile();
      }
  }
  Future<void> _getProfile()async{
     emit(state.copyWith(userState: const BaseState(isLoading: true)));
    BaseResponse<UserEntity> response = await _getProfileUsecase();
    switch(response){
       
      case SuccessBaseResponse<UserEntity>():
       emit(state.copyWith(userState:  BaseState(isLoading: false,data: response.data, )));
      case ErrorBaseResponse<UserEntity>():
       emit(state.copyWith(userState:  BaseState(isLoading: false,)));
    }
    
  }
}