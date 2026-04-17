import 'package:expense_app/ui/dashboard/dashboard_screen.dart';
import 'package:expense_app/ui/dashboard/navigation_screens/add_expense.dart';
import 'package:expense_app/ui/dashboard/navigation_screens/home_screen.dart';
import 'package:expense_app/ui/intro_screen.dart';
import 'package:expense_app/ui/on_boarding/login/login_screen.dart';
import 'package:expense_app/ui/on_boarding/register/register_screen.dart';
import 'package:expense_app/ui/splash/splash_screen.dart';
import 'package:flutter/material.dart';

import '../../ui/dashboard/navigation_screens/statistics_screen.dart';

class AppRoutes {
  static final String splash = "/";
  static final String register = "/register";
  static final String login = "/login";
  static final String dashboard = "/dashboard";
  static final String home = "/home";
  static final String intro = "/intro";
  static final String statistics = "/statistics";
  static final String addExpenses = "/addExpenses";

  static final Map<String, Widget Function(BuildContext)> routes = {
    splash: (_) => const SplashScreen(),
    register: (_) => const RegisterScreen(),
    login: (_) => const LoginScreen(),
    dashboard: (_) => const DashboardScreen(),
    home: (_) => const HomeScreen(),
    intro: (_) => const IntroScreen(),
    statistics: (_) => const StatisticsScreen(),
    addExpenses: (_) => AddExpense(),
  };
}
