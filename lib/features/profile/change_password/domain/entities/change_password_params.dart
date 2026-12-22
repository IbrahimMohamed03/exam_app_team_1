
class ChangePasswordParams {
  final String currentPassword;
  final String newPassword;
  final String confirmNewPassword;

  ChangePasswordParams({
   required this.confirmNewPassword,
   required this.currentPassword,
   required this.newPassword
  });

  Map<String,dynamic>toJson(){
    return {
      'oldPassword': currentPassword,
      'password': newPassword,
      'rePassword':confirmNewPassword
    };
  }
}