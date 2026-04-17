class DbConstants {
  static final String dbName = "Monety.db";
  static final int dbVersion = 1;

  //tables
  static final String tableUser = "User";
  static final String tableExpenses = "Expenses";

  //columns
  /// *** User Table ****
  static final String colUserId = "user_id";
  static final String colUserName = "user_name";
  static final String colUserEmail = "user_email";
  static final String colUserMobNo = "user_mob_no";
  static final String colUserPassword = "user_password";
  static final String colUserBalance = "user_balance";
  static final String colUserBudget = "user_budget";
  static final String colUserCreatedAt = "user_created_at";

  /// *** Expense Table ****
  static final String colExpenseId = "expense_id";
  static final String colExpenseTitle = "expense_title";
  static final String colExpenseRemark = "expense_remark";
  static final String colExpenseType = "expense_type";
  static final String colExpenseCatId = "expense_cat_id";
  static final String colExpenseAmount = "expense_amount";
  static final String colExpenseCreatedAt = "expense_created_at";

  /// *** CREATE STATEMENTS ***
  static final String createTableUser =
      """CREATE TABLE 
  $tableUser($colUserId INTEGER PRIMARY KEY AUTOINCREMENT,
$colUserName text,$colUserEmail text,$colUserMobNo text,$colUserPassword text,
$colUserBalance real,$colUserBudget real,$colUserCreatedAt INTEGER)""";

  static final String createTableExpense =
      """CREATE TABLE $tableExpenses($colExpenseId INTEGER PRIMARY KEY AUTOINCREMENT,
      $colUserId INTEGER,$colExpenseTitle text,$colExpenseRemark text,
      $colExpenseType INTEGER,$colExpenseCatId INTEGER,$colExpenseAmount real,$colExpenseCreatedAt INTEGER)""";
}
