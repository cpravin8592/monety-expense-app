import 'package:expense_app/data/model/exp_category.dart';
import 'package:expense_app/data/model/expense.dart';
import 'package:expense_app/domain/constants/app_constants.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_event.dart';
import 'package:expense_app/ui/dashboard/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:hugeicons/styles/stroke_rounded.dart';
import 'package:intl/intl.dart';

import '../../../domain/utils/app_color.dart';
import '../../../domain/utils/app_font.dart';

class AddExpense extends StatefulWidget {
  AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  final GlobalKey<FormState> _formKey = GlobalKey();

  final TextEditingController _tecTitle = TextEditingController(),
      _tecRemark = TextEditingController(),
      _tecAmount = TextEditingController();

  final List<String> expenseTypes = ["Credit", "Debit"];

  String _selectedType = "Debit";

  int _selectedCatIndex = -1;

  DateTime _expenseDate = DateTime.now();
  Expense? expense;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      expense = ModalRoute.of(context)!.settings.arguments as Expense?;
      if (expense != null) {
        _tecTitle.text = expense!.title;
        _tecRemark.text = expense!.remark;
        _tecAmount.text = expense!.amount.toString();
        _expenseDate = DateTime.fromMillisecondsSinceEpoch(expense!.createdAt);
        _selectedType = expense!.type == 0 ? "Debit" : "Credit";
        _selectedCatIndex = AppConstants.categories.indexWhere(
          (element) => element.id == expense!.catId,
        );
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: AppColor.white,
        backgroundColor: AppColor.white,
        title: Row(
          mainAxisSize: .min,
          spacing: 8,
          children: [
            Image.asset("assets/images/icon.png", height: 32),
            const Text(
              "Monety",
              style: TextStyle(
                fontFamily: AppFont.fontFamilyRegular,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        fit: .expand,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  "${expense == null ? "Add" : "Update"} Expense",
                  style: TextStyle(
                    fontFamily: AppFont.fontFamilyRegular,
                    fontWeight: .w700,
                    fontSize: 24,
                  ),
                ),
                Text(
                  expense == null
                      ? "Track your spending by adding a new expense"
                      : "Update your expense",
                  style: TextStyle(
                    fontFamily: AppFont.fontFamilyRegular,
                    fontWeight: .w400,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Title",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w700,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "What did you spend on?",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w400,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: .circular(16),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 64,
                                  margin: .zero,
                                  padding: .symmetric(
                                    vertical: 8,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: .only(
                                      topLeft: .circular(16),
                                      bottomLeft: .circular(16),
                                    ),
                                  ),
                                  child: HugeIcon(
                                    icon: HugeIconsStrokeRounded.tag01,
                                    color: AppColor.purple,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: TextFormField(
                                    controller: _tecTitle,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please enter title!";
                                      }
                                      return null;
                                    },
                                    style: TextStyle(
                                      fontFamily: AppFont.fontFamilyRegular,
                                      fontSize: 16,
                                      fontWeight: .w500,
                                    ),
                                    decoration: InputDecoration(
                                      border: .none,
                                      hintText: "Enter expense title",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "Remark",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w700,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Add a short note",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w400,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: .circular(16),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 112,
                                  margin: .zero,
                                  padding: .symmetric(
                                    vertical: 8,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: .only(
                                      topLeft: .circular(16),
                                      bottomLeft: .circular(16),
                                    ),
                                  ),
                                  child: HugeIcon(
                                    icon: HugeIconsStrokeRounded.task01,
                                    color: AppColor.purple,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: TextFormField(
                                    controller: _tecRemark,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please enter remark!";
                                      }
                                      return null;
                                    },
                                    maxLines: 3,
                                    style: TextStyle(
                                      fontFamily: AppFont.fontFamilyRegular,
                                      fontSize: 16,
                                      fontWeight: .w500,
                                    ),
                                    decoration: InputDecoration(
                                      border: .none,
                                      hintText: "Write a remark..",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "Amount",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w700,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Enter the amount you spent",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w400,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: .circular(16),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 64,
                                  margin: .zero,
                                  padding: .symmetric(
                                    vertical: 8,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: .only(
                                      topLeft: .circular(16),
                                      bottomLeft: .circular(16),
                                    ),
                                  ),
                                  child: HugeIcon(
                                    icon: HugeIcons.strokeRoundedRupee,
                                    color: AppColor.pink,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: TextFormField(
                                    controller: _tecAmount,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please enter amount!";
                                      }
                                      return null;
                                    },
                                    keyboardType:
                                        TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    style: TextStyle(
                                      fontFamily: AppFont.fontFamilyRegular,
                                      fontSize: 16,
                                      fontWeight: .w500,
                                    ),
                                    decoration: InputDecoration(
                                      border: .none,
                                      hintText: "0.00",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "Type",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w700,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Select whether this money is going out or coming in",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w400,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: .circular(16),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 64,
                                  margin: .zero,
                                  padding: .symmetric(
                                    vertical: 8,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: .only(
                                      topLeft: .circular(16),
                                      bottomLeft: .circular(16),
                                    ),
                                  ),
                                  child: HugeIcon(
                                    icon: HugeIcons.strokeRoundedArrowUpDown,
                                    color: AppColor.purple,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: DropdownMenu(
                                    width:
                                        MediaQuery.of(context).size.width - 104,
                                    textStyle: TextStyle(
                                      fontFamily: AppFont.fontFamilyRegular,
                                      fontSize: 16,
                                    ),
                                    inputDecorationTheme: InputDecorationTheme(
                                      border: .none,
                                    ),
                                    initialSelection: _selectedType = "Debit",
                                    dropdownMenuEntries: expenseTypes.map((
                                      element,
                                    ) {
                                      return DropdownMenuEntry(
                                        value: element,
                                        label: element,
                                        labelWidget: Text(
                                          element,
                                          style: TextStyle(
                                            fontFamily:
                                                AppFont.fontFamilyRegular,
                                            fontSize: 16,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "Category",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w700,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Select category on which you spent money",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w400,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          StatefulBuilder(
                            builder: (context, ss) {
                              return InkWell(
                                onTap: () {
                                  showModalBottomSheet(
                                    backgroundColor: Colors.white,
                                    context: context,
                                    builder: (context) =>
                                        getCatgoryList(context, ss),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: .circular(16),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 64,
                                        margin: .zero,
                                        padding: .symmetric(
                                          vertical: 8,
                                          horizontal: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _selectedCatIndex < 0
                                              ? Colors.grey.shade200
                                              : AppConstants
                                                    .categories[_selectedCatIndex]
                                                    .background
                                                    .withAlpha(64),
                                          borderRadius: .only(
                                            topLeft: .circular(16),
                                            bottomLeft: .circular(16),
                                          ),
                                        ),
                                        child: HugeIcon(
                                          icon: _selectedCatIndex < 0
                                              ? HugeIcons
                                                    .strokeRoundedDashboardSquare01
                                              : AppConstants
                                                    .categories[_selectedCatIndex]
                                                    .icon,
                                          color: _selectedCatIndex < 0
                                              ? AppColor.purple
                                              : AppConstants
                                                    .categories[_selectedCatIndex]
                                                    .color,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Text(
                                          _selectedCatIndex < 0
                                              ? "Choose Category"
                                              : AppConstants
                                                    .categories[_selectedCatIndex]
                                                    .title,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: .w500,
                                            fontFamily:
                                                AppFont.fontFamilyRegular,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "Date",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w700,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Select date on which you spent money",
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontWeight: .w400,
                              fontSize: 12,
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: .circular(16),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 64,
                                  margin: .zero,
                                  padding: .symmetric(
                                    vertical: 8,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: .only(
                                      topLeft: .circular(16),
                                      bottomLeft: .circular(16),
                                    ),
                                  ),
                                  child: HugeIcon(
                                    icon: HugeIcons.strokeRoundedCalendar01,
                                    color: AppColor.purple,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                StatefulBuilder(
                                  builder: (context, ss) {
                                    return InkWell(
                                      onTap: () async {
                                        _expenseDate =
                                            await showDatePicker(
                                              context: context,
                                              firstDate: DateTime.now()
                                                  .subtract(
                                                    Duration(days: 365),
                                                  ),
                                              lastDate: DateTime.now(),
                                              initialDate: _expenseDate,
                                            ) ??
                                            DateTime.now();
                                        ss(() {});
                                      },
                                      child: Text(
                                        DateFormat(
                                          "EEEE, MMMM dd yyyy",
                                        ).format(_expenseDate),
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: .w500,
                                          fontFamily: AppFont.fontFamilyRegular,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
                BlocConsumer<ExpenseBloc, ExpenseState>(
                  listener: (context, state) {
                    if (state is SuccessExpState) {
                      Navigator.pop(context);
                    } else if (state is ErrorExpState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            state.errMessage,
                            style: TextStyle(
                              fontFamily: AppFont.fontFamilyRegular,
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.purple,
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(16),
                        ),
                        padding: .all(16),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_selectedCatIndex < 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: AppColor.red,
                                content: Text(
                                  "Please choose expense category!",
                                  style: TextStyle(
                                    fontFamily: AppFont.fontFamilyRegular,
                                    color: AppColor.white,
                                  ),
                                ),
                              ),
                            );
                          } else {
                            //add expense
                            context.read<ExpenseBloc>().add(
                              AddExpenseEvent(
                                expense: Expense(
                                  expId: expense?.expId,
                                  userId: expense == null ? 0 : expense!.userId,
                                  title: _tecTitle.text,
                                  remark: _tecRemark.text,
                                  type: _selectedType == "Debit" ? 0 : 1,
                                  catId: AppConstants
                                      .categories[_selectedCatIndex]
                                      .id,
                                  amount: double.parse(_tecAmount.text),
                                  createdAt:
                                      _expenseDate.millisecondsSinceEpoch,
                                ),
                              ),
                            );
                          }
                        }
                      },
                      child: state is LoadingExpState
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: AppColor.white,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: .center,
                              children: [
                                HugeIcon(
                                  icon: expense == null
                                      ? HugeIcons.strokeRoundedAddCircle
                                      : HugeIcons.strokeRoundedEdit01,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "${expense == null ? "Add" : "Update"} Expense",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: .w700,
                                    color: Colors.white,
                                    fontFamily: AppFont.fontFamilyRegular,
                                  ),
                                ),
                              ],
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
          Positioned(
            right: -16,
            child: CircleAvatar(
              backgroundColor: AppColor.blue.withAlpha(32),
              radius: 64,
              child: Image.asset(
                "assets/images/wallet.png",
                height: 96,
                width: 96,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getCatgoryList(BuildContext context, Function ss) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        spacing: 16,
        crossAxisAlignment: .stretch,
        children: [
          Text(
            "Choose Expense Category",
            textAlign: .center,
            style: TextStyle(
              fontFamily: AppFont.fontFamilyRegular,
              fontSize: 18,
              fontWeight: .w800,
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: AppConstants.categories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                ExpCategory category = AppConstants.categories[index];
                return InkWell(
                  onTap: () {
                    _selectedCatIndex = index;
                    ss(() {});
                    Navigator.pop(context);
                  },
                  child: Column(
                    spacing: 4,
                    children: [
                      Container(
                        padding: .all(16),
                        decoration: ShapeDecoration(
                          shape: RoundedSuperellipseBorder(
                            borderRadius: .circular(24),
                          ),
                          color: category.background.withAlpha(64),
                        ),
                        child: HugeIcon(
                          icon: category.icon,
                          color: category.color,
                          size: 48,
                        ),
                      ),
                      Text(
                        category.title,
                        style: TextStyle(
                          fontFamily: AppFont.fontFamilyRegular,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              padding: .all(12),
              backgroundColor: AppColor.red.withAlpha(200),
              side: BorderSide(color: AppColor.red, width: 1.5),
              shape: RoundedRectangleBorder(borderRadius: .circular(16)),
            ),
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(
                fontWeight: .w700,
                color: Colors.white,
                fontFamily: AppFont.fontFamilyRegular,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
