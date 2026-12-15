
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';
import 'package:exam_app_team_1/features/profile/domain/usecases/edit_profile_usecase.dart';
import 'package:exam_app_team_1/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_events.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ProfileCubit extends Cubit<ProfileState>{
  final GetProfileUsecase _getProfileUsecase;
  final EditProfileUseCase _editProfileUsecase;
  ProfileCubit(this._getProfileUsecase, {required this._editProfileUsecase}) : super(ProfileState());
  Future<void> onEvent(ProfileEvents event)async {
      switch(event){
        case GetProfileEvent():
        _getProfile();
        case EditProfileEvent():
        _editProfileUsecase(event.params);
      }     
  }
  Future<void> _getProfile() async {
  emit(
    state.copyWith(
      userState: state.userState.copyWith(
        isLoading: true,
      ),
    ),
  );

  BaseResponse<UserEntity> response = await _getProfileUsecase();

  switch (response) {
    case SuccessBaseResponse<UserEntity>():
      emit(
        state.copyWith(
          userState: state.userState.copyWith(
            isLoading: false,
            data: response.data,
          ),
        ),
      );

    case ErrorBaseResponse<UserEntity>():
      emit(
        state.copyWith(
          userState: state.userState.copyWith(
            isLoading: false,
          ),
        ),
      );
  }
}

  Future<void> _editProfile(EditProfileParams params)async{
     emit(state.copyWith(userState: state.userState.copyWith(isLoading: true)));
    BaseResponse<UserEntity> response = await _editProfileUsecase(params);
    switch(response){
       
      case SuccessBaseResponse<UserEntity>():
       emit(state.copyWith(userState:  state.userState.copyWith(isLoading: false,data: response.data, )));
      case ErrorBaseResponse<UserEntity>():
       emit(state.copyWith(userState:  state.userState.copyWith(isLoading: false,)));
    }
    
  }
}