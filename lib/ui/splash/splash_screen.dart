import 'dart:async';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_button.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/constants/app_constants.dart';
import '../../domain/constants/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString(AppConstants.keyToken) ?? "";
      if (!context.mounted) return;
      Navigator.pushReplacementNamed(
        context,
        token.isEmpty ? AppRoutes.login : AppRoutes.dashboard,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48.0),
            child: Column(
              mainAxisAlignment: .center,
              mainAxisSize: .min,
              spacing: 16,
              children: [
                Image.asset("assets/images/logo.png"),
                RichText(
                  text: TextSpan(
                    text: "Shop",
                    style: TextStyle(
                      fontFamily: AppConstants.poppins,
                      color: AppColors.textPrimary,
                      fontSize: 32,
                      fontWeight: .w600,
                    ),
                    children: [
                      TextSpan(
                        text: "Ease",
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                CustomText(
                  text: "Welcome to shopping app!",
                  fontSize: 20,
                  fontWeight: .w400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
