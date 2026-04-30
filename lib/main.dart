import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/ui/on_boarding/bloc/user_bloc.dart';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'domain/constants/app_constants.dart';
import 'domain/constants/app_routes.dart';
import 'ui/splash/splash_screen.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => UserBloc(apiClient: APIClient.getInstance()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: AppColors.primary),
        fontFamily: AppConstants.poppins,
      ),
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
