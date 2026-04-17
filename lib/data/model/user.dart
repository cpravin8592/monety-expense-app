import 'package:expense_app/data/database/db_constants.dart';

class User {
  int? id;
  String name, email, mobNo, password;
  double balance, budget;
  int createdAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.mobNo,
    required this.password,
    required this.balance,
    required this.budget,
    required this.createdAt,
  });

  factory User.fromMap(Map<String, dynamic> map) => User(
    id: map[DbConstants.colUserId],
    name: map[DbConstants.colUserName],
    email: map[DbConstants.colUserEmail],
    mobNo: map[DbConstants.colUserMobNo],
    password: map[DbConstants.colUserPassword],
    balance: map[DbConstants.colUserBalance],
    budget: map[DbConstants.colUserBudget],
    createdAt: map[DbConstants.colUserCreatedAt],
  );

  Map<String, dynamic> toMap() => {
    DbConstants.colUserName: name,
    DbConstants.colUserEmail: email,
    DbConstants.colUserMobNo: mobNo,
    DbConstants.colUserPassword: password,
    DbConstants.colUserBalance: balance,
    DbConstants.colUserBudget: budget,
    DbConstants.colUserCreatedAt: createdAt,
  };
}
