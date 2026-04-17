import 'package:expense_app/data/database/db_handler.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_event.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/user.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final DbHandler dbHandler;

  UserBloc(this.dbHandler) : super(UserInitial()) {
    on<RegisterUserEvent>((event, emit) async {
      emit(UserLoading(message: "Registering User"));
      await Future.delayed(Duration(seconds: 2));
      int result = await dbHandler.registerUser(event.user);
      switch (result) {
        case 0:
          emit(UserError(errorMessage: "Email already exist!"));
          break;
        case 1:
          emit(UserSuccess(null));
          break;
        default:
          emit(UserError(errorMessage: "Something went wrong!"));
          break;
      }
    });

    on<LoginUserEvent>((event, emit) async {
      emit(UserLoading(message: "Logging In"));
      await Future.delayed(Duration(seconds: 2));
      User? result = await dbHandler.loginUser(
        email: event.userEmail,
        password: event.userPassword,
      );

      if (result == null) {
        emit(UserError(errorMessage: "Invalid credentials!"));
      } else {
        emit(UserSuccess(result));
      }
    });

    on<GetUserDetailsEvent>((event, emit) async {
      emit(UserLoading(message: "Fetching Details"));
      emit(UserDetailsSuccess(await dbHandler.getUserFromUserID()));
    });

    on<UpdateUserEvent>((event, emit) async {
      emit(UserLoading(message: "Updating Profile"));
      int result = await dbHandler.updateUser(event.user);
      if (result == 1) {
        emit(UserDetailsSuccess(await dbHandler.getUserFromUserID()));
      } else {
        emit(UserError(errorMessage: "Something went wrong!"));
      }
    });
  }
}
