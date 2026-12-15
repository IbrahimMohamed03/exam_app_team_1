import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_change_password_state.freezed.dart';
@freezed
abstract class ProfileChangePasswordState with _$ProfileChangePasswordState{
  const factory ProfileChangePasswordState({
    @Default(BaseState())
    BaseState profileChangePasswordState
  }) = _ProfileChangePasswordState;
}