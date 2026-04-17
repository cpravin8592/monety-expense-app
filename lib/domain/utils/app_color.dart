import 'dart:ui';

import 'package:hugeicons/hugeicons.dart';

class AppColor {
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color green = Color(0xFF67DA95);
  static const Color golden = Color(0xFFECC491);
  static const Color pink = Color(0xFFEA8ABB);
  static const Color red = Color(0xFFDB6564);
  static const Color blue = Color(0xFF67C2DC);
  static const Color purple = Color(0xFF6674D3);

  static const Map<String, Color> categoryColorMap = {
    "Food": purple,
    "Transport": blue,
    "Groceries": green,
    "Entertainment": golden,
    "Fuel": red,
  };

  static const Map<String, dynamic> categoryIconMap = {
    "Food": HugeIcons.strokeRoundedServingFood,
    "Transport": HugeIcons.strokeRoundedVan,
    "Groceries": HugeIcons.strokeRoundedShoppingCart02,
    "Entertainment": HugeIcons.strokeRoundedBurningCd,
    "Fuel": HugeIcons.strokeRoundedFuelStation,
  };

  // Category Colors (Soft Pastels)
  static final Color food = Color(0xFFFFB6C5);
  static final Color groceries = Color(0xFFB8F2E6);
  static final Color transport = Color(0xFFB5C7FF);
  static final Color entertainment = Color(0xFFFFD6A5);
  static final Color shopping = Color(0xFFFFC6E0);
  static final Color bills = Color(0xFFD0C4FF);
  static final Color health = Color(0xFFFFADAD);
  static final Color travel = Color(0xFF9BF6FF);
  static final Color education = Color(0xFFFFE28A);
  static final Color debt = Color(0xFFFFC1CC);
  static final Color other = Color(0xFFE0E0E0);

  // Icon Accent Colors (slightly stronger)
  static final Color foodAccent = Color(0xFFFB7185);
  static final Color groceriesAccent = Color(0xFF34D399);
  static final Color transportAccent = Color(0xFF60A5FA);
  static final Color entertainmentAccent = Color(0xFFF59E0B);
  static final Color shoppingAccent = Color(0xFFEC4899);
  static final Color billsAccent = Color(0xFF8B5CF6);
  static final Color healthAccent = Color(0xFFEF4444);
  static final Color travelAccent = Color(0xFF06B6D4);
  static final Color educationAccent = Color(0xFFEAB308);
  static final Color debtAccent = Color(0xFFF43F5E);
  static final Color otherAccent = Color(0xFF9CA3AF);
}
