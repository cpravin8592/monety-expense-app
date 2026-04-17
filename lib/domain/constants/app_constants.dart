import 'dart:ui';

import 'package:expense_app/domain/utils/app_color.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../data/model/exp_category.dart';

class AppConstants {
  static const String appName = "Monety";

  //Shared Prefs Keys
  static const String keyUID = "uid";

  static final RegExp emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );
  static final RegExp mobileRegex = RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)');

  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  static final List<ExpCategory> categories = [
    ExpCategory(
      id: 1,
      title: "Food",
      color: AppColor.foodAccent,
      background: AppColor.food,
      icon: HugeIcons.strokeRoundedServingFood,
    ),
    ExpCategory(
      id: 2,
      title: "Groceries",
      color: AppColor.groceriesAccent,
      background: AppColor.groceries,
      icon: HugeIcons.strokeRoundedShoppingCart01,
    ),
    ExpCategory(
      id: 3,
      title: "Transport",
      color: AppColor.transportAccent,
      background: AppColor.transport,
      icon: HugeIcons.strokeRoundedBus03,
    ),
    ExpCategory(
      id: 4,
      title: "Entertainment",
      color: AppColor.entertainmentAccent,
      background: AppColor.entertainment,
      icon: HugeIcons.strokeRoundedFilm02,
    ),
    ExpCategory(
      id: 5,
      title: "Shopping",
      color: AppColor.shoppingAccent,
      background: AppColor.shopping,
      icon: HugeIcons.strokeRoundedShoppingBag03,
    ),
    ExpCategory(
      id: 6,
      title: "Bills",
      color: AppColor.billsAccent,
      background: AppColor.bills,
      icon: HugeIcons.strokeRoundedInvoice03,
    ),
    ExpCategory(
      id: 7,
      title: "Health",
      color: AppColor.healthAccent,
      background: AppColor.health,
      icon: HugeIcons.strokeRoundedHealtcare,
    ),
    ExpCategory(
      id: 8,
      title: "Travel",
      color: AppColor.travelAccent,
      background: AppColor.travel,
      icon: HugeIcons.strokeRoundedAirplaneTakeOff01,
    ),
    ExpCategory(
      id: 9,
      title: "Education",
      color: AppColor.educationAccent,
      background: AppColor.education,
      icon: HugeIcons.strokeRoundedMortarboard02,
    ),
    ExpCategory(
      id: 10,
      title: "Debt",
      color: AppColor.debtAccent,
      background: AppColor.debt,
      icon: HugeIcons.strokeRoundedMoneySendSquare,
    ),
    ExpCategory(
      id: 11,
      title: "Other",
      color: AppColor.otherAccent,
      background: AppColor.other,
      icon: HugeIcons.strokeRoundedDashboardSquareAdd,
    ),
  ];
}

enum FilterType { year, month, date, category }
