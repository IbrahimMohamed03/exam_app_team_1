
import 'package:equatable/equatable.dart';

class ChangePasswordResponseEntity extends Equatable{
   
    final String message;
    final String token;

    ChangePasswordResponseEntity({
        required this.message,
        required this.token,
    });

   @override
   List<Object> get props=>[message,token];
}
