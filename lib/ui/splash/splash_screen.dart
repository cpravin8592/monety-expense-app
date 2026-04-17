import 'dart:async';

import 'package:expense_app/domain/constants/app_constants.dart';
import 'package:expense_app/domain/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/utils/app_font.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 4), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int uid = prefs.getInt(AppConstants.keyUID) ?? 0;
      Navigator.pushReplacementNamed(
        context,
        uid > 0 ? AppRoutes.dashboard : AppRoutes.login,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 16,
            children: [
              Image.asset("assets/images/icon.png", width: 120, height: 120),
              Text(
                AppConstants.appName,
                style: const TextStyle(
                  fontFamily: AppFont.fontFamilyRegular,
                  fontWeight: .bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
