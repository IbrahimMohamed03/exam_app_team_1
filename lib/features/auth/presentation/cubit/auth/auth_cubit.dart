import 'package:bloc/bloc.dart';
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:exam_app_team_1/features/auth/domain/params/login_params.dart';
import 'package:exam_app_team_1/features/auth/domain/params/register_params.dart';
import 'package:exam_app_team_1/features/auth/domain/usecases/login_usecase.dart';
import 'package:exam_app_team_1/features/auth/domain/usecases/logout_usecase.dart';
import 'package:exam_app_team_1/features/auth/domain/usecases/register_usecase.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/auth/auth_events.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/auth/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class AuthCubit extends Cubit<AuthState> {
  final LoginUsecase _loginUsecase;
  final RegisterUsecase _registerUsecase;
  final LogoutUsecase _logoutUsecase;

  TextEditingController registerEmailController = TextEditingController();
  TextEditingController registerPasswordController = TextEditingController();
  TextEditingController registerUsernameController = TextEditingController();
  TextEditingController registerFirstNameController = TextEditingController();
  TextEditingController registerLastNameController = TextEditingController();
  TextEditingController registerPhoneController = TextEditingController();

  AuthCubit(this._loginUsecase, this._registerUsecase, this._logoutUsecase) : super(const AuthState());

  Future<void> onEvent(AuthEvents event) async {
    switch (event) {
      case LoginEvent():
        await _login(event.params);
        return;

      case RegisterEvent():
        await _register(event.params);
        return;


      case LogoutEvent():
        return;
    }
  }

  Future<void> _login(LoginParams params) async {

    emit(state.copyWith(
      userState: const BaseState(isLoading: true),
    ));

    BaseResponse<UserEntity>? response = await _loginUsecase(params);
    switch (response) {
      case SuccessBaseResponse<UserEntity>():
        emit(state.copyWith(
          userState: BaseState(
            data: response.data,
            isLoading: false,
          ),
        ));
      case ErrorBaseResponse<UserEntity>():
        emit(state.copyWith(
          userState: BaseState(
            errMsg: response.errorMsg,
            isLoading: false,
          ),
        ));
    }
  }


  Future<void> _logout() async {
  emit(state.copyWith(
    userState:  state.userState.copyWith(isLoading: true),
  ));

  await _logoutUsecase();

}

  Future<void> _register(RegisterParams params) async {

    emit(state.copyWith(userState: state.userState.copyWith(isLoading: true, errMsg: null)));

    BaseResponse<UserEntity>? response = await _registerUsecase(params);
    switch (response) {
      case SuccessBaseResponse<UserEntity>():
        emit(state.copyWith(
          userState: BaseState(
            data: response.data,
            isLoading: false,
          ),
        ));
      case ErrorBaseResponse<UserEntity>():
        emit(state.copyWith(
          userState: BaseState(
            errMsg: response.errorMsg,
            isLoading: false,
          ),
        ));
    }
  }
}
