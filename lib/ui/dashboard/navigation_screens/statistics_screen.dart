import 'dart:math';

import 'package:expense_app/data/model/exp_category.dart';
import 'package:expense_app/data/model/expenseFilter.dart';
import 'package:expense_app/domain/constants/app_constants.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_event.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_state.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_bloc.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_event.dart';
import 'package:expense_app/ui/on_boarding/bloc/user_state.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../domain/utils/app_color.dart';
import '../../../domain/utils/app_font.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  List<Map<String, dynamic>> filterPeriod = [
    {"type": FilterType.date, "title": "Datewise"},
    {"type": FilterType.month, "title": "Monthwise"},
    {"type": FilterType.year, "title": "Yearwise"},
  ];

  @override
  void initState() {
    super.initState();
    context.read<ExpenseBloc>().add(FetchExpenseStatsEvent(filterType: .date));
    context.read<UserBloc>().add(GetUserDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: 16,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "Statistics",
                    style: TextStyle(
                      fontFamily: AppFont.fontFamilyRegular,
                      fontWeight: .bold,
                      fontSize: 24,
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
                        FetchExpenseStatsEvent(filterType: value!),
                      );
                    },
                  ),
                ],
              ),
              Container(
                margin: .symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColor.purple,
                  borderRadius: .circular(8),
                ),
                padding: .symmetric(vertical: 16, horizontal: 16),
                child: BlocBuilder<ExpenseBloc, ExpenseState>(
                  builder: (context, state) {
                    return Column(
                      mainAxisSize: .min,
                      spacing: 12,
                      crossAxisAlignment: .stretch,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              "Current Month Expense",
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 16,
                                fontWeight: .w500,
                                fontFamily: AppFont.fontFamilyRegular,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: .end,
                          children: [
                            Text(
                              "\u20b9${state is ExpenseStatsState ? state.lastMonthExp.toStringAsFixed(2) : "0.00"}",
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 20,
                                fontWeight: .bold,
                                fontFamily: AppFont.fontFamilyRegular,
                              ),
                            ),
                            Text(
                              " / \u20b9${state is ExpenseStatsState ? state.budget.toStringAsFixed(2) : "0.00"}",
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 18,
                                fontWeight: .bold,
                                fontFamily: AppFont.fontFamilyRegular,
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          children: [
                            Container(
                              width: .infinity,
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: .circular(8),
                                color: AppColor.white.withAlpha(64),
                              ),
                            ),
                            Container(
                              width: (state is ExpenseStatsState)
                                  ? ((MediaQuery.of(context).size.width - 96) *
                                        (state.budget > 0
                                            ? state.lastMonthExp / state.budget
                                            : 1))
                                  : 0,
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: .circular(8),
                                color: AppColor.golden,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    Text(
                      "Expense Breakdown",
                      style: TextStyle(
                        fontFamily: AppFont.fontFamilyRegular,
                        fontWeight: .bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 16),
                    buildChart(),
                    const SizedBox(height: 16),
                    Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "Spending Details",
                          style: TextStyle(
                            fontFamily: AppFont.fontFamilyRegular,
                            fontWeight: .bold,
                            fontSize: 20,
                          ),
                          textAlign: .start,
                        ),
                        BlocBuilder<ExpenseBloc, ExpenseState>(
                          builder: (context, state) {
                            return Text(
                              (state is ExpenseStatsState)
                                  ? "Your expenses are divided into ${state.categoryExpenses.length} categories"
                                  : "",
                              style: TextStyle(
                                fontFamily: AppFont.fontFamilyRegular,
                                fontWeight: .w400,
                                fontSize: 16,
                              ),
                              textAlign: .start,
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    getCategorywiseExpensesGrid(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildChart() {
    return SingleChildScrollView(
      padding: .zero,
      reverse: false,
      scrollDirection: .horizontal,
      child: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseStatsState) {
            if (state.filteredExpenses.isNotEmpty) {
              return Container(
                padding: .only(top: 20),
                height: 240,
                width: 96.0 * state.filteredExpenses.length,
                child: BarChart(
                  duration: const Duration(milliseconds: 500),
                  BarChartData(
                    barTouchData: BarTouchData(enabled: false),
                    maxY: 20000,
                    alignment: .spaceAround,
                    borderData: FlBorderData(show: false),
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(
                      rightTitles: AxisTitles(drawBelowEverything: false),
                      topTitles: AxisTitles(drawBelowEverything: false),
                      bottomTitles: AxisTitles(
                        sideTitleAlignment: .border,
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 36,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            return SideTitleWidget(
                              meta: meta,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  state.filteredExpenses[value.toInt()].title,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups: List.generate(state.filteredExpenses.length, (
                      index,
                    ) {
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            label: BarChartRodLabel(
                              text: state.filteredExpenses[index].amount > 0
                                  ? "0.00k"
                                  : "${((state.filteredExpenses[index].amount * -1) / 1000).toStringAsFixed(2)}k",
                            ),
                            toY: state.filteredExpenses[index].amount > 0
                                ? 0
                                : (state.filteredExpenses[index].amount * -1),
                            width: 48,
                            color: AppColor.blue,
                            borderRadius: .vertical(top: .circular(8)),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              );
            } else {
              return Container(
                padding: .all(16),
                height: 240,
                width: MediaQuery.of(context).size.width - 32,
                child: Center(child: Text("No expenses yet!")),
              );
            }
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget getCategorywiseExpensesGrid() {
    return BlocBuilder<ExpenseBloc, ExpenseState>(
      builder: (context, state) {
        if (state is ExpenseStatsState) {
          return GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 16 / 8,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              ExpenseFilter expenseFilter = state.categoryExpenses[index];
              ExpCategory category = AppConstants.categories.firstWhere(
                (e) => e.id == expenseFilter.expenses[0].catId,
              );
              return Container(
                padding: .all(16),
                decoration: BoxDecoration(
                  borderRadius: .circular(8),
                  border: .all(color: Colors.grey),
                ),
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
                            expenseFilter.title,
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontSize: 18,
                              fontWeight: .w500,
                            ),
                            overflow: .ellipsis,
                          ),
                          Text(
                            expenseFilter.amount < 0
                                ? "-\u20b9${(expenseFilter.amount * -1).toStringAsFixed(2)}"
                                : "\u20b9 ${expenseFilter.amount.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontSize: 18,
                              color: AppColor.pink,
                              fontWeight: .bold,
                            ),
                            overflow: .ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
            itemCount: state.categoryExpenses.length,
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
