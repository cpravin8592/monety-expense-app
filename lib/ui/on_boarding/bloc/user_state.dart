import '../../../data/model/user.dart';

abstract class UserState {
  const UserState();
}

class UserInitial extends UserState {}

class UserLoading extends UserState {
  final String message;

  const UserLoading({required this.message});
}

class UserSuccess extends UserState {
  final User? user;

  const UserSuccess(this.user);
}
class UserDetailsSuccess extends UserState {
  final User? user;

  const UserDetailsSuccess(this.user);
}

class UserError extends UserState {
  final String errorMessage;

  const UserError({required this.errorMessage});
}
