import 'package:expense_app/data/database/db_handler.dart';
import 'package:expense_app/domain/routes/app_routes.dart';
import 'package:expense_app/domain/utils/app_font.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => UserBloc(DbHandler.getInstance())),
        BlocProvider(create: (context) => ExpenseBloc(DbHandler.getInstance())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple),fontFamily: AppFont.fontFamilyRegular),
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
