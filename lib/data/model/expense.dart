import 'package:expense_app/data/database/db_constants.dart';

class Expense {
  int? expId;
  int userId;
  String title, remark;
  int type, catId;
  double amount;
  int createdAt;

  Expense({
    this.expId,
    required this.userId,
    required this.title,
    required this.remark,
    required this.type,
    required this.catId,
    required this.amount,
    required this.createdAt,
  });

  factory Expense.fromMap(Map<String, dynamic> map) => Expense(
    expId: map[DbConstants.colExpenseId],
    userId: map[DbConstants.colUserId],
    title: map[DbConstants.colExpenseTitle],
    remark: map[DbConstants.colExpenseRemark],
    type: map[DbConstants.colExpenseType],
    catId: map[DbConstants.colExpenseCatId],
    amount: map[DbConstants.colExpenseAmount],
    createdAt: map[DbConstants.colExpenseCreatedAt],
  );

  Map<String, dynamic> toMap() => {
    DbConstants.colUserId: userId,
    DbConstants.colExpenseTitle: title,
    DbConstants.colExpenseRemark: remark,
    DbConstants.colExpenseType: type,
    DbConstants.colExpenseCatId: catId,
    DbConstants.colExpenseAmount: amount,
    DbConstants.colExpenseCreatedAt: createdAt,
  };
}
