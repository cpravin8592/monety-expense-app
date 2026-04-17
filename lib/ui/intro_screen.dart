import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../domain/utils/app_color.dart';
import '../domain/utils/app_font.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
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
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned(
            bottom: 96,
            right: 0,
            left: 0,
            child: Container(
              padding: .only(top: 216, right: 16, left: 16, bottom: 24),
              margin: .symmetric(vertical: 24, horizontal: 24),
              decoration: BoxDecoration(
                borderRadius: .circular(16),
                color: Colors.grey.shade100,
              ),
              child: Column(
                mainAxisSize: .min,
                children: [
                  Text(
                    "Easy way to monitor your expense",
                    style: TextStyle(
                      fontFamily: AppFont.fontFamilyRegular,
                      fontWeight: .bold,
                      fontSize: 36,
                    ),
                    textAlign: .center,
                  ),
                  SizedBox(height: 24),
                  Text(
                    "Safe your future by managing your expense now",
                    style: TextStyle(
                      fontFamily: AppFont.fontFamilyRegular,
                      fontWeight: .w500,
                      fontSize: 20,
                    ),
                    textAlign: .center,
                  ),
                  SizedBox(height: 64),
                  Row(
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.circle_rounded,
                        size: 12,
                        color: Colors.grey.shade300,
                      ),
                      Icon(
                        Icons.circle_rounded,
                        size: 12,
                        color: Colors.grey.shade300,
                      ),
                      Icon(
                        Icons.circle_rounded,
                        size: 12,
                        color: AppColor.golden,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            alignment: .topCenter,
            height: .infinity,
            margin: .symmetric(vertical: 24, horizontal: 16),
            padding: const EdgeInsets.only(left: 16, right: 16, top: 64),
            child: Image.asset("assets/images/splash.png"),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: .circular(8),
          color: AppColor.white,
        ),
        padding: const EdgeInsets.only(
          top: 16.0,
          bottom: 48,
          right: 16,
          left: 16,
        ),
        child: IconButton(
          style: IconButton.styleFrom(
            padding: .all(16),
            backgroundColor: AppColor.pink,
            shape: RoundedRectangleBorder(borderRadius: .circular(8)),
          ),
          onPressed: () {},
          icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowRight02),
          color: Colors.white,
        ),
      ),
    );
  }
}
