import 'package:expense_app/domain/routes/app_routes.dart';
import 'package:expense_app/domain/utils/app_color.dart';
import 'package:expense_app/ui/dashboard/navigation_screens/home_screen.dart';
import 'package:expense_app/ui/dashboard/navigation_screens/notification_screen.dart';
import 'package:expense_app/ui/dashboard/navigation_screens/profile_screen.dart';
import 'package:expense_app/ui/dashboard/navigation_screens/statistics_screen.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  final List<Widget?> navScreens = [
    HomeScreen(),
    StatisticsScreen(),
    null,
    NotificationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navScreens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.addExpenses);
          } else {
            setState(() {
              _selectedIndex = index;
            });
          }
        },
        type: .fixed,
        currentIndex: _selectedIndex,
        elevation: 8,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: AppColor.pink,
        unselectedItemColor: Colors.grey.shade500,
        items: [
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedHome01, size: 28),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedChart01, size: 28),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: .all(8),
              decoration: BoxDecoration(
                color: AppColor.pink,
                borderRadius: .circular(8),
              ),
              child: HugeIcon(
                icon: HugeIcons.strokeRoundedAdd01,
                size: 28,
                color: Colors.white,
              ),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedNotification01,
              size: 28,
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedUser, size: 28),
            label: "",
          ),
        ],
      ),
    );
  }
}
