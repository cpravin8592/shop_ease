import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/dashboard_screen.dart';
import 'package:ecommerce_app/ui/on_boarding/login_screen.dart';
import 'package:ecommerce_app/ui/on_boarding/register_screen.dart';
import 'package:ecommerce_app/ui/orders/order_screen.dart';
import 'package:ecommerce_app/ui/product_details/product_details.dart';
import 'package:ecommerce_app/ui/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../ui/orders/bloc/order_bloc.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = "/";
  static const String register = "/register";
  static const String login = "/login";
  static const String dashboard = "/dashboard";
  static const String product_details = "/product_details";
  static const String myOrders = "/my_orders";

  static final Map<String, Widget Function(BuildContext)> routes = {
    splash: (_) => const SplashScreen(),
    register: (_) => RegisterScreen(),
    login: (_) => LoginScreen(),
    dashboard: (_) => DashboardScreen(),
    product_details: (_) => BlocProvider(
      create: (_) => CartBloc(apiClient: APIClient.getInstance()),
      child: ProductDetailsScreen(),
    ),
    myOrders: (_) => BlocProvider(
      create: (_) => OrderBloc(apiClient: APIClient.getInstance()),
      child: OrderScreen(),
    ),
  };
}
