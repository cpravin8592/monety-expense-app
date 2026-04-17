import 'dart:ui';

class ExpCategory {
  int id;
  String title;
  Color color;
  Color background;
  List<List<dynamic>> icon;

  ExpCategory({
    required this.id,
    required this.title,
    required this.color,
    required this.background,
    required this.icon,
  });
}
