import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';

sealed class ProfileChangePasswordEvents {
  ProfileChangePasswordEvents();
}

class ChangePasswordEvent extends ProfileChangePasswordEvents{
  ChangePasswordParams params;
  ChangePasswordEvent(
    {required this.params}
  );
}


