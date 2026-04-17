import 'package:expense_app/data/model/user.dart';

abstract class UserEvent {
  const UserEvent();
}

class RegisterUserEvent extends UserEvent {
  final User user;

  const RegisterUserEvent(this.user);
}

class LoginUserEvent extends UserEvent {
  final String userEmail, userPassword;

  const LoginUserEvent({required this.userEmail, required this.userPassword});
}

class GetUserDetailsEvent extends UserEvent{}

class UpdateUserEvent extends UserEvent {
  final User user;

  const UpdateUserEvent(this.user);
}
