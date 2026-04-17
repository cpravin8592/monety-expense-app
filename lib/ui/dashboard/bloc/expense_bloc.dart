import 'package:expense_app/data/database/db_handler.dart';
import 'package:expense_app/data/model/expense.dart';
import 'package:expense_app/data/model/expenseFilter.dart';
import 'package:expense_app/domain/constants/app_constants.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_event.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_state.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../data/model/user.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final DbHandler dbHandler;
  FilterType? filterType;

  ExpenseBloc(this.dbHandler) : super(InitialExpState()) {
    on<AddExpenseEvent>((event, emit) async {
      emit(
        LoadingExpState(
          message:
              "${event.expense.expId == null ? "Adding" : "Updating"} Expense",
        ),
      );
      await Future.delayed(Duration(seconds: 1));
      bool result = event.expense.expId == null
          ? await dbHandler.addExpense(event.expense)
          : await dbHandler.updateExpense(event.expense);
      if (result) {
        List<Expense> expenses = await dbHandler.getExpenses();
        emit(
          SuccessExpState(
            filteredExpenses: getFilteredExpenses(filterType!, expenses),
            lastMonthExp: await dbHandler.getLastMonthExpenses(),
          ),
        );
        List<double> lastMonthExp = await dbHandler.getLastMonthExpenses();
        User? user = await dbHandler.getUserFromUserID();
        emit(
          ExpenseStatsState(
            filteredExpenses: getChartExpenses(filterType!, expenses),
            categoryExpenses: getFilteredExpenses(.category, expenses),
            lastMonthExp: lastMonthExp[0],
            budget: user != null ? user.budget : 0,
          ),
        );
      } else {
        emit(ErrorExpState(errMessage: "Something went wrong"));
      }
    });

    on<DeleteExpenseEvent>((event, emit) async {
      bool result = await dbHandler.deleteExpense(event.expId);
      if (result) {
        emit(LoadingExpState(message: "Loading Expenses"));
        List<Expense> expenses = await dbHandler.getExpenses();
        emit(
          SuccessExpState(
            filteredExpenses: getFilteredExpenses(filterType!, expenses),
            lastMonthExp: await dbHandler.getLastMonthExpenses(),
          ),
        );
      } else {
        emit(ErrorExpState(errMessage: "Something went wrong"));
      }
    });

    on<FetchExpensesEvent>((event, emit) async {
      filterType = event.filterType;
      emit(LoadingExpState(message: "Loading Expenses"));
      List<Expense> expenses = await dbHandler.getExpenses();
      emit(
        SuccessExpState(
          filteredExpenses: getFilteredExpenses(filterType!, expenses),
          lastMonthExp: await dbHandler.getLastMonthExpenses(),
        ),
      );
    });

    on<FetchExpenseStatsEvent>((event, emit) async {
      filterType = event.filterType;
      emit(LoadingExpState(message: "Getting data"));
      List<Expense> expenses = await dbHandler.getExpenses();
      List<double> lastMonthExp = await dbHandler.getLastMonthExpenses();
      User? user = await dbHandler.getUserFromUserID();
      emit(
        ExpenseStatsState(
          filteredExpenses: getChartExpenses(event.filterType, expenses),
          categoryExpenses: getFilteredExpenses(.category, expenses),
          lastMonthExp: lastMonthExp[0],
          budget: user != null ? user.budget : 0,
        ),
      );
    });
  }

  List<ExpenseFilter> getFilteredExpenses(
    FilterType filterType,
    List<Expense> expenses,
  ) {
    List<ExpenseFilter> filteredExpenses = [];

    Set<String> titles = getUniqueTitles(filterType, expenses);
    titles.forEach((element) {
      double totalAmt = 0;
      List<Expense> expList = [];
      expenses.forEach((e) {
        switch (filterType) {
          case FilterType.year:
            if (element ==
                DateFormat(
                  "yyyy",
                ).format(DateTime.fromMillisecondsSinceEpoch(e.createdAt))) {
              expList.add(e);
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
          case FilterType.month:
            if (element ==
                DateFormat(
                  "MMM yyyy",
                ).format(DateTime.fromMillisecondsSinceEpoch(e.createdAt))) {
              expList.add(e);
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
          case FilterType.date:
            if (element ==
                DateFormat(
                  "EEE, dd MMM yyyy",
                ).format(DateTime.fromMillisecondsSinceEpoch(e.createdAt))) {
              expList.add(e);
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
          case FilterType.category:
            if (element ==
                AppConstants.categories
                    .firstWhere((ee) => ee.id == e.catId)
                    .title) {
              expList.add(e);
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
        }
      });
      ExpenseFilter filter = ExpenseFilter(
        title: element,
        amount: totalAmt,
        expenses: expList,
      );
      filteredExpenses.add(filter);
    });
    return filteredExpenses;
  }

  Set<String> getUniqueTitles(FilterType filterType, List<Expense> expenses) {
    Set<String> titles = <String>{};
    expenses.forEach((element) {
      switch (filterType) {
        case FilterType.year:
          titles.add(
            DateFormat(
              "yyyy",
            ).format(DateTime.fromMillisecondsSinceEpoch(element.createdAt)),
          );
        case FilterType.month:
          titles.add(
            DateFormat(
              "MMM yyyy",
            ).format(DateTime.fromMillisecondsSinceEpoch(element.createdAt)),
          );
        case FilterType.date:
          titles.add(
            DateFormat(
              "EEE, dd MMM yyyy",
            ).format(DateTime.fromMillisecondsSinceEpoch(element.createdAt)),
          );
        case FilterType.category:
          titles.add(
            AppConstants.categories
                .firstWhere((e) => e.id == element.catId)
                .title,
          );
      }
    });
    return titles;
  }

  Set<String> getChartUniqueTitles(
    FilterType filterType,
    List<Expense> expenses,
  ) {
    Set<String> titles = <String>{};
    expenses.forEach((element) {
      switch (filterType) {
        case FilterType.year:
          titles.add(
            DateFormat(
              "yyyy",
            ).format(DateTime.fromMillisecondsSinceEpoch(element.createdAt)),
          );
        case FilterType.month:
          titles.add(
            DateFormat(
              "MMM yyyy",
            ).format(DateTime.fromMillisecondsSinceEpoch(element.createdAt)),
          );
        case FilterType.date:
          titles.add(
            DateFormat(
              "dd MMM",
            ).format(DateTime.fromMillisecondsSinceEpoch(element.createdAt)),
          );
        case FilterType.category:
          titles.add(
            AppConstants.categories
                .firstWhere((e) => e.id == element.catId)
                .title,
          );
      }
    });
    return titles;
  }

  List<ExpenseFilter> getChartExpenses(
    FilterType filterType,
    List<Expense> expenses,
  ) {
    List<ExpenseFilter> filteredExpenses = [];
    Set<String> titles = getChartUniqueTitles(filterType, expenses);
    titles.forEach((element) {
      double totalAmt = 0;
      expenses.forEach((e) {
        switch (filterType) {
          case FilterType.year:
            if (element ==
                DateFormat(
                  "yyyy",
                ).format(DateTime.fromMillisecondsSinceEpoch(e.createdAt))) {
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
          case FilterType.month:
            if (element ==
                DateFormat(
                  "MMM yyyy",
                ).format(DateTime.fromMillisecondsSinceEpoch(e.createdAt))) {
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
          case FilterType.date:
            if (element ==
                DateFormat(
                  "dd MMM",
                ).format(DateTime.fromMillisecondsSinceEpoch(e.createdAt))) {
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
          case FilterType.category:
            if (element ==
                AppConstants.categories
                    .firstWhere((ee) => ee.id == e.catId)
                    .title) {
              e.type == 0 ? totalAmt -= e.amount : totalAmt += e.amount;
            }
        }
      });
      ExpenseFilter filter = ExpenseFilter(
        title: element,
        amount: totalAmt,
        expenses: [],
      );
      filteredExpenses.add(filter);
    });
    return filteredExpenses;
  }
}
