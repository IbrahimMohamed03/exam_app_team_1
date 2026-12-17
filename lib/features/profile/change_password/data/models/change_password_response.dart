import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_response_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_password_response.freezed.dart';
part 'change_password_response.g.dart';

@freezed
abstract class ChangePasswordResponse with _$ChangePasswordResponse {
  const factory ChangePasswordResponse({
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'token') required String token,
  }) = _ChangePasswordResponse;

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordResponseFromJson(json);
}

extension ChangePasswordResponseMapper on ChangePasswordResponse {
  ChangePasswordResponseEntity toDomain() {
    return ChangePasswordResponseEntity(
      message: message,
      token: token,
    );
  }
}