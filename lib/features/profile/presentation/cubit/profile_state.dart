import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/config/entities/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';
@freezed
abstract class ProfileState with _$ProfileState{
  const factory ProfileState({
    @Default(BaseState<UserEntity>())
    BaseState<UserEntity>userState
  }) = _ProfileState;
}