import 'dart:io';

import 'package:expense_app/data/database/db_constants.dart';
import 'package:expense_app/data/model/expense.dart';
import 'package:expense_app/data/model/user.dart';
import 'package:expense_app/domain/constants/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class DbHandler {
  DbHandler._();

  static DbHandler? _dbHandler;

  static DbHandler getInstance() {
    _dbHandler ??= DbHandler._();
    return _dbHandler!;
  }

  Database? _database;

  Future<Database> initDB() async {
    _database ??= await openDB();
    return _database!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DbConstants.dbName);
    return await openDatabase(
      dbPath,
      version: DbConstants.dbVersion,
      onCreate: (db, version) {
        db.execute(DbConstants.createTableUser);
        db.execute(DbConstants.createTableExpense);
      },
    );
  }

  Future<int> registerUser(User user) async {
    if (await isUserExist(user.email)) {
      return 0;
    }
    Database db = await initDB();
    return await db.insert(DbConstants.tableUser, user.toMap()) > 0 ? 1 : 2;
  }

  Future<bool> isUserExist(String email) async {
    Database db = await initDB();
    List<Map<String, dynamic>> list = await db.query(
      DbConstants.tableUser,
      where: "${DbConstants.colUserEmail}=?",
      whereArgs: [email],
    );
    return list.isNotEmpty;
  }

  Future<User?> loginUser({
    required String email,
    required String password,
  }) async {
    Database db = await initDB();
    List<Map<String, dynamic>> result = await db.query(
      DbConstants.tableUser,
      where:
          "${DbConstants.colUserEmail}=? AND ${DbConstants.colUserPassword}=?",
      whereArgs: [email, password],
    );
    if (result.isNotEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setInt(AppConstants.keyUID, User.fromMap(result[0]).id!);
      return User.fromMap(result[0]);
    }
    return null;
  }

  Future<int> updateUser(User user) async {
    Database db = await initDB();
    return await db.update(
              DbConstants.tableUser,
              user.toMap(),
              where: "${DbConstants.colUserId}=?",
              whereArgs: [user.id],
            ) >
            0
        ? 1
        : 2;
  }

  Future<User?> getUserFromUserID() async {
    Database db = await initDB();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int userId = prefs.getInt(AppConstants.keyUID) ?? 0;
    if (userId == 0) {
      return null;
    }
    List<Map<String, dynamic>> result = await db.query(
      DbConstants.tableUser,
      where: "${DbConstants.colUserId}=?",
      whereArgs: [userId],
    );
    if (result.isNotEmpty) {
      return User.fromMap(result[0]);
    }
    return null;
  }

  //CRUD expense

  Future<bool> addExpense(Expense expense) async {
    Database db = await initDB();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    expense.userId = prefs.getInt(AppConstants.keyUID) ?? 0;
    int result = await db.insert(DbConstants.tableExpenses, expense.toMap());
    return result > 0;
  }

  Future<bool> updateExpense(Expense expense) async {
    Database db = await initDB();
    int result = await db.update(
      DbConstants.tableExpenses,
      expense.toMap(),
      where: "${DbConstants.colExpenseId}=?",
      whereArgs: [expense.expId],
    );
    return result > 0;
  }

  Future<bool> deleteExpense(int expId) async {
    Database db = await initDB();
    int result = await db.delete(
      DbConstants.tableExpenses,
      where: "${DbConstants.colExpenseId}=?",
      whereArgs: [expId],
    );
    return result > 0;
  }

  Future<List<Expense>> getExpenses() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int userId = prefs.getInt(AppConstants.keyUID) ?? 0;
    Database db = await initDB();
    List<Expense> expenses = [];
    List<Map<String, dynamic>> result = await db.query(
      DbConstants.tableExpenses,
      where: "${DbConstants.colUserId}=?",
      whereArgs: [userId],
      orderBy: "${DbConstants.colExpenseCreatedAt} DESC",
    );
    result.forEach((element) => expenses.add(Expense.fromMap(element)));
    return expenses;
  }

  Future<List<double>> getLastMonthExpenses() async {
    List<double> lastMonthExp = [];
    Database db = await initDB();
    int currMonthStartDate = DateTime.now()
        .copyWith(
          day: 1,
          second: 0,
          microsecond: 0,
          millisecond: 0,
          minute: 0,
          hour: 0,
        )
        .millisecondsSinceEpoch;
    int lastMonthStartDate = DateTime.now()
        .copyWith(
          day: 1,
          month: DateTime.now().month - 1,
          second: 0,
          microsecond: 0,
          millisecond: 0,
          minute: 0,
          hour: 0,
        )
        .millisecondsSinceEpoch;
    List<Map<String, dynamic>> currResult = await db.rawQuery(
      """SELECT ifnull(sum(${DbConstants.colExpenseAmount}),0) expAmt 
      FROM ${DbConstants.tableExpenses} WHERE ${DbConstants.colExpenseCreatedAt} >= $currMonthStartDate""",
    );
    lastMonthExp.add(double.parse("${currResult[0]["expAmt"]}"));

    List<Map<String, dynamic>> lastResult = await db.rawQuery(
      """SELECT ifnull(sum(${DbConstants.colExpenseAmount}),0) expAmt 
      FROM ${DbConstants.tableExpenses} WHERE ${DbConstants.colExpenseCreatedAt} >= $lastMonthStartDate""",
    );
    lastMonthExp.add(
      ((2.0 * currResult[0]["expAmt"]) - lastResult[0]["expAmt"]) / 1000,
    );
    return lastMonthExp;
  }
}
