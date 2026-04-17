import 'package:expense_app/data/model/expense.dart';
import 'package:expense_app/domain/constants/app_constants.dart';

abstract class ExpenseEvent {
  const ExpenseEvent();
}

class AddExpenseEvent extends ExpenseEvent {
  final Expense expense;

  const AddExpenseEvent({required this.expense});
}

class UpdateExpenseEvent extends ExpenseEvent {
  final Expense expense;

  const UpdateExpenseEvent({required this.expense});
}

class DeleteExpenseEvent extends ExpenseEvent {
  final int expId;

  const DeleteExpenseEvent({required this.expId});
}

class FetchExpensesEvent extends ExpenseEvent {
  final FilterType filterType;

  const FetchExpensesEvent({required this.filterType});
}

class FetchExpenseStatsEvent extends ExpenseEvent {
  final FilterType filterType;

  const FetchExpenseStatsEvent({required this.filterType});
}
