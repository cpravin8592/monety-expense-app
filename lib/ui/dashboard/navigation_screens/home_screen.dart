import 'package:expense_app/data/model/exp_category.dart';
import 'package:expense_app/data/model/expense.dart';
import 'package:expense_app/data/model/expenseFilter.dart';
import 'package:expense_app/domain/constants/app_constants.dart';
import 'package:expense_app/domain/routes/app_routes.dart';
import 'package:expense_app/domain/utils/app_utils.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_event.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_state.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_bloc.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_event.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../domain/utils/app_color.dart';
import '../../../domain/utils/app_font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> filterPeriod = [
    {"type": FilterType.date, "title": "Datewise"},
    {"type": FilterType.month, "title": "Monthwise"},
    {"type": FilterType.year, "title": "Yearwise"},
  ];

  @override
  void initState() {
    super.initState();
    context.read<ExpenseBloc>().add(FetchExpensesEvent(filterType: .date));
    context.read<UserBloc>().add(GetUserDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        surfaceTintColor: AppColor.white,
        title: Row(
          mainAxisSize: .min,
          spacing: 8,
          children: [
            Image.asset("assets/images/icon.png", height: 32),
            Text(
              "Monety",
              style: TextStyle(
                fontFamily: AppFont.fontFamilyRegular,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: InkWell(
              borderRadius: .circular(28),
              onTap: () {},
              child: HugeIcon(
                icon: HugeIcons.strokeRoundedSearch01,
                color: AppColor.black,
                size: 32,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: 16,
          children: [
            Row(
              children: [
                Image.asset("assets/images/user.png", height: 64, width: 64),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      AppUtils.getDashboardMessage(),
                      style: TextStyle(
                        fontFamily: AppFont.fontFamilyRegular,
                        fontWeight: .w300,
                        fontSize: 16,
                      ),
                    ),
                    BlocBuilder<UserBloc, UserState>(
                      buildWhen: (ps, cs) => cs is UserDetailsSuccess,
                      builder: (context, state) {
                        return Text(
                          (state is UserDetailsSuccess && state.user != null)
                              ? state.user!.name
                              : "",
                          style: TextStyle(
                            fontFamily: AppFont.fontFamilyRegular,
                            fontWeight: .w600,
                            fontSize: 20,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  margin: .symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColor.purple,
                    borderRadius: .circular(8),
                  ),
                  padding: .symmetric(vertical: 16, horizontal: 16),
                  child: BlocBuilder<ExpenseBloc, ExpenseState>(
                    builder: (context, state) {
                      String currMonthAmt = "0.00", lastMonthAmt = "+0.00";
                      bool isLess = false;
                      if (state is SuccessExpState) {
                        isLess = state.lastMonthExp[1] < 0;
                        currMonthAmt = state.lastMonthExp[0].toStringAsFixed(2);
                        lastMonthAmt =
                            """${isLess ? "-" : "+"}\u20b9${(isLess ? -1 * state.lastMonthExp[1] : state.lastMonthExp[1]).toStringAsFixed(2)}K""";
                      }

                      return Column(
                        mainAxisSize: .min,
                        spacing: 12,
                        crossAxisAlignment: .stretch,
                        children: [
                          Text(
                            "Expense Total",
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 16,
                              fontWeight: .w500,
                              fontFamily: AppFont.fontFamilyRegular,
                            ),
                          ),
                          Text(
                            "\u20b9$currMonthAmt",
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 24,
                              fontWeight: .bold,
                              fontFamily: AppFont.fontFamilyRegular,
                            ),
                          ),
                          Row(
                            spacing: 8,
                            children: [
                              Container(
                                padding: .all(4),
                                decoration: BoxDecoration(
                                  color: isLess ? AppColor.green : AppColor.red,
                                  borderRadius: .circular(6),
                                ),
                                child: Text(
                                  lastMonthAmt,
                                  style: TextStyle(
                                    color: AppColor.white,
                                    fontSize: 16,
                                    fontWeight: .w500,
                                    fontFamily: AppFont.fontFamilyRegular,
                                  ),
                                ),
                              ),
                              Text(
                                "than last month",
                                style: TextStyle(
                                  color: AppColor.white,
                                  fontSize: 16,
                                  fontWeight: .w500,
                                  fontFamily: AppFont.fontFamilyRegular,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Positioned(
                  right: -16,
                  bottom: 0,
                  top: 0,
                  child: Image.asset("assets/images/pie.png"),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              mainAxisSize: .min,
              children: [
                Text(
                  "Expense List",
                  style: TextStyle(
                    color: AppColor.black,
                    fontSize: 24,
                    fontWeight: .bold,
                    fontFamily: AppFont.fontFamilyRegular,
                  ),
                ),
                DropdownMenu<FilterType>(
                  textStyle: TextStyle(
                    fontFamily: AppFont.fontFamilyRegular,
                    fontSize: 16,
                    fontWeight: .w500,
                  ),
                  inputDecorationTheme: InputDecorationTheme(
                    border: OutlineInputBorder(
                      borderRadius: .circular(8),
                      borderSide: .none,
                    ),
                    filled: true,
                    fillColor: AppColor.blue.withAlpha(32),
                  ),
                  initialSelection: filterPeriod[0]["type"],
                  dropdownMenuEntries: filterPeriod
                      .map(
                        (element) => DropdownMenuEntry<FilterType>(
                          value: element["type"],
                          label: element["title"],
                          labelWidget: Text(
                            "${element["title"]}",
                            style: TextStyle(
                              fontWeight: .w500,
                              fontFamily: AppFont.fontFamilyRegular,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onSelected: (value) {
                    context.read<ExpenseBloc>().add(
                      FetchExpensesEvent(filterType: value!),
                    );
                  },
                ),
              ],
            ),
            Expanded(
              child: BlocBuilder<ExpenseBloc, ExpenseState>(
                builder: (context, state) {
                  if (state is LoadingExpState) {
                    return Column(
                      mainAxisAlignment: .center,
                      spacing: 16,
                      children: [
                        CircularProgressIndicator(),
                        Text(
                          state.message,
                          style: const TextStyle(
                            fontFamily: AppFont.fontFamilyRegular,
                            fontSize: 16,
                            fontWeight: .w500,
                          ),
                        ),
                      ],
                    );
                  } else if (state is SuccessExpState) {
                    if (state.filteredExpenses.isEmpty) {
                      return Center(
                        child: Text(
                          "No expenses yet!",
                          style: const TextStyle(
                            fontFamily: AppFont.fontFamilyRegular,
                            fontSize: 18,
                            color: AppColor.purple,
                            fontWeight: .w500,
                          ),
                          textAlign: .center,
                        ),
                      );
                    } else {
                      return getExpenseList(state.filteredExpenses);
                    }
                  } else if (state is ErrorExpState) {
                    return Column(
                      mainAxisAlignment: .center,
                      spacing: 16,
                      children: [
                        Text(
                          state.errMessage,
                          style: const TextStyle(
                            fontFamily: AppFont.fontFamilyRegular,
                            fontSize: 16,
                            color: AppColor.red,
                            fontWeight: .w500,
                          ),
                        ),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: .all(16),
                            side: BorderSide(
                              color: AppColor.purple,
                              width: 1.5,
                            ),
                            backgroundColor: AppColor.purple.withAlpha(64),
                          ),
                          onPressed: () {
                            context.read<ExpenseBloc>().add(
                              FetchExpensesEvent(filterType: .date),
                            );
                          },
                          child: Text(
                            "Reload",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getExpenseList(List<ExpenseFilter> filteredExpenses) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: filteredExpenses.length,
      itemBuilder: (context, index) {
        final ExpenseFilter filteredExp = filteredExpenses[index];
        return Container(
          padding: .all(16),
          decoration: BoxDecoration(
            borderRadius: .circular(16),
            border: .all(color: Colors.grey),
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    filteredExp.title,
                    style: TextStyle(
                      fontFamily: AppFont.fontFamilyRegular,
                      fontSize: 18,
                      fontWeight: .bold,
                    ),
                  ),
                  Text(
                    filteredExp.amount < 0
                        ? "-\u20b9${(filteredExp.amount * -1).toStringAsFixed(2)}"
                        : "\u20b9 ${filteredExp.amount.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontFamily: AppFont.fontFamilyRegular,
                      fontSize: 18,
                      fontWeight: .bold,
                    ),
                  ),
                ],
              ),
              Divider(height: 32, thickness: 1, color: Colors.grey),
              getCategorywiseExpenses(filteredExp.expenses),
            ],
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 16);
      },
    );
  }

  Widget getCategorywiseExpenses(List<Expense> expenses) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        Expense expense = expenses[index];
        ExpCategory category = AppConstants.categories.firstWhere(
          (element) => element.id == expense.catId,
        );
        return InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.addExpenses,
              arguments: expense,
            );
          },
          child: Row(
            spacing: 8,
            children: [
              Container(
                padding: .all(16),
                decoration: BoxDecoration(
                  color: category.background.withAlpha(64),
                  borderRadius: .circular(8),
                ),
                child: HugeIcon(
                  icon: category.icon,
                  color: category.color,
                  size: 28,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .stretch,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      expense.title,
                      style: TextStyle(
                        fontFamily: AppFont.fontFamilyRegular,
                        fontSize: 18,
                        fontWeight: .w500,
                      ),
                      overflow: .ellipsis,
                    ),
                    Text(
                      expense.remark,
                      style: TextStyle(
                        fontFamily: AppFont.fontFamilyRegular,
                        fontSize: 16,
                      ),
                      overflow: .ellipsis,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: .end,
                children: [
                  Text(
                    "${expense.type == 0 ? "-" : ""}\u20b9${expense.amount.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontFamily: AppFont.fontFamilyRegular,
                      fontSize: 18,
                      color: AppColor.pink,
                      fontWeight: .bold,
                    ),
                    overflow: .ellipsis,
                  ),
                  InkWell(
                    borderRadius: .circular(16),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Container(
                            margin: .symmetric(
                              vertical:
                                  MediaQuery.of(context).size.height * 0.33,
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.10,
                            ),
                            padding: .all(16),
                            decoration: BoxDecoration(
                              borderRadius: .circular(16),
                              color: AppColor.white,
                            ),
                            child: Column(
                              mainAxisSize: .min,
                              mainAxisAlignment: .start,
                              spacing: 16,
                              children: [
                                Text(
                                  "Delete",
                                  style: TextStyle(
                                    fontFamily: AppFont.fontFamilyRegular,
                                    fontSize: 20,
                                    color: AppColor.red,
                                    fontWeight: .bold,
                                  ),
                                ),
                                Text(
                                  "Do you really want to delete this expense?",
                                  style: TextStyle(
                                    fontFamily: AppFont.fontFamilyRegular,
                                    fontSize: 18,
                                    fontWeight: .w500,
                                  ),
                                  textAlign: .center,
                                ),
                                Expanded(child: SizedBox.shrink()),
                                Row(
                                  spacing: 16,
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColor.red,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: .circular(16),
                                          ),
                                          padding: .all(16),
                                        ),
                                        onPressed: () {
                                          context.read<ExpenseBloc>().add(
                                            DeleteExpenseEvent(
                                              expId: expense.expId!,
                                            ),
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Text(
                                          "Yes",
                                          style: TextStyle(
                                            fontFamily:
                                                AppFont.fontFamilyRegular,
                                            color: AppColor.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColor.green,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: .circular(16),
                                          ),
                                          padding: .all(16),
                                        ),
                                        onPressed: () => Navigator.pop(context),
                                        child: Text(
                                          "No",
                                          style: TextStyle(
                                            fontFamily:
                                                AppFont.fontFamilyRegular,
                                            color: AppColor.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedDelete01,
                        color: AppColor.red,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 16),
      itemCount: expenses.length,
    );
  }
}
