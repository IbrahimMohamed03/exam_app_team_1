
import 'package:exam_app_team_1/config/models/user/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.g.dart';
//part 'profile_model.freezed.dart';

@JsonSerializable()
class ProfileModel {
    @JsonKey(name: "message")
    final String message;
    @JsonKey(name: "user")
    final UserModel user;

    ProfileModel({
        required this.message,
        required this.user,
    });

    factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

    Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}
