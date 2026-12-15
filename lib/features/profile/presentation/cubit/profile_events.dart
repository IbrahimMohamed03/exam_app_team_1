
import 'package:exam_app_team_1/features/profile/domain/entities/change_password_params.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';

sealed class ProfileEvents {
  ProfileEvents();
}
class GetProfileEvent extends ProfileEvents{
  GetProfileEvent();
}

class EditProfileEvent extends ProfileEvents{
  EditProfileParams params;
  EditProfileEvent(
    {required this.params}
  );
}

class changePasswordEvent extends ProfileEvents{
  ChangePasswordParams params;
  changePasswordEvent(
    {required this.params}
  );
}
