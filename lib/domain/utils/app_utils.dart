import 'package:intl/intl.dart';

class AppUtils {
  static String getConvertedDate(int date) {
    return DateFormat(
      "EEEE, dd",
    ).format(DateTime.fromMillisecondsSinceEpoch(date));
  }

  static String getDashboardMessage() {
    int currHour = DateTime.now().hour;
    return currHour < 12
        ? "Good morning"
        : currHour < 4
        ? "Good afternoon"
        : "Good evening";
  }
}
