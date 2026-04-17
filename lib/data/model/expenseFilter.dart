import 'package:expense_app/data/model/expense.dart';

class ExpenseFilter {
  final String title;
  final double amount;
  final List<Expense> expenses;

  const ExpenseFilter({
    required this.title,
    required this.amount,
    required this.expenses,
  });
}
