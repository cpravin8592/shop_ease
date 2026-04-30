import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/product/product_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/nav_pages/cart_screen.dart';
import 'package:ecommerce_app/ui/dashboard/nav_pages/home_screen.dart';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../data/api/api_client.dart';
import '../../domain/constants/app_routes.dart';
import '../orders/bloc/order_bloc.dart';
import 'bloc/category/category_bloc.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedNavIdx = 0;

  final List<Widget> navPages = [
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CategoryBloc(apiClient: APIClient.getInstance()),
        ),
        BlocProvider(
          create: (_) => ProductBloc(apiClient: APIClient.getInstance()),
        ),
      ],
      child: HomeScreen(),
    ),
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CartBloc(apiClient: APIClient.getInstance()),
        ),
        BlocProvider(
          create: (_) => OrderBloc(apiClient: APIClient.getInstance()),
        ),
      ],
      child: CartScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: navPages[selectedNavIdx],
      bottomNavigationBar: BottomAppBar(
        notchMargin: 16,
        color: Colors.grey.shade50,
        shape: CircularNotchedRectangle(),
        child: Row(
          spacing: 32,
          mainAxisAlignment: .spaceEvenly,
          children: [
            InkWell(
              borderRadius: .circular(32),
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: HugeIcon(
                  strokeWidth: 1.5,
                  icon: HugeIcons.strokeRoundedDashboardSquare01,
                  size: 28,
                  color: AppColors.textHint,
                ),
              ),
            ),
            InkWell(
              borderRadius: .circular(32),
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: HugeIcon(
                  strokeWidth: 1.5,
                  icon: HugeIcons.strokeRoundedFavourite,
                  size: 28,
                  color: AppColors.textHint,
                ),
              ),
            ),
            const SizedBox(width: 32),
            InkWell(
              borderRadius: .circular(32),
              onTap: () {
                if (selectedNavIdx == 1) return;
                setState(() {
                  selectedNavIdx = 1;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: HugeIcon(
                  strokeWidth: 1.5,
                  icon: HugeIcons.strokeRoundedShoppingCart02,
                  size: 28,
                  color: AppColors.textHint,
                ),
              ),
            ),
            InkWell(
              borderRadius: .circular(32),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.myOrders);
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: HugeIcon(
                  strokeWidth: 1.5,
                  icon: HugeIcons.strokeRoundedUser,
                  size: 28,
                  color: AppColors.textHint,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: .centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: .circular(32)),
        onPressed: () {
          if (selectedNavIdx == 0) return;
          setState(() {
            selectedNavIdx = 0;
          });
        },
        child: HugeIcon(icon: HugeIcons.strokeRoundedHome01),
      ),
    );
  }
}
