import 'package:expense_app/data/model/expense.dart';
import 'package:expense_app/data/model/expenseFilter.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../data/model/user.dart';

abstract class ExpenseState {}

class InitialExpState extends ExpenseState {}

class LoadingExpState extends ExpenseState {
  final String message;

  LoadingExpState({required this.message});
}

class SuccessExpState extends ExpenseState {
  final List<ExpenseFilter> filteredExpenses;
  final List<double> lastMonthExp;

  SuccessExpState({required this.filteredExpenses, required this.lastMonthExp});
}

class ErrorExpState extends ExpenseState {
  final String errMessage;

  ErrorExpState({required this.errMessage});
}

class ExpenseStatsState extends ExpenseState {
  final List<ExpenseFilter> filteredExpenses;
  final List<ExpenseFilter> categoryExpenses;
  final double lastMonthExp,budget;

  ExpenseStatsState({
    required this.filteredExpenses,
    required this.categoryExpenses,
    required this.lastMonthExp,
    required this.budget,
  });
}
