
class EditProfileParams {
  final String firstName;
  final String lastName;
  final String username;
  final String phone;
  final String email;

  EditProfileParams({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.phone, 
    required this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'username': username,
      'phone': phone,
      "email": email
    };
  }
}
