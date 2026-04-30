import 'package:ecommerce_app/data/model/cart.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_event.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_state.dart';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../domain/constants/app_routes.dart';
import '../../../domain/utils/custom_widgets/custom_text.dart';
import '../../../domain/utils/custom_widgets/round_icon_button.dart';
import '../../orders/bloc/order_bloc.dart';
import '../../orders/bloc/order_event.dart';
import '../../orders/bloc/order_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double totalAmt = 0;

  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(GetCartEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Column(
          spacing: 16,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
              child: Row(
                spacing: 16,
                children: [
                  RoundIconButton(
                    backgroundColor: Colors.white,
                    icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
                    onPressed: () => Navigator.pop(context),
                  ),
                  CustomText(text: "My Cart", fontSize: 18, fontWeight: .w600),
                ],
              ),
            ),
            Expanded(
              child: BlocConsumer<CartBloc, CartState>(
                listener: (context, state) {
                  if (state is CartSuccessState) {
                    setState(() {
                      double sum = 0;
                      totalAmt = state.carts.fold(sum, (sum, e) {
                        return sum += (e.quantity * e.price);
                      });
                    });
                  }
                },
                builder: (context, state) {
                  if (state is CartLoadingState) {
                    return Center(
                      child: Column(
                        spacing: 8,
                        children: [
                          CircularProgressIndicator(),
                          CustomText(text: "Loading Cart"),
                        ],
                      ),
                    );
                  } else if (state is DeleteCartSuccessState ||
                      state is CartAddSuccessState ||
                      state is CartDecrementQtySuccessState) {
                    context.read<CartBloc>().add(GetCartEvent());
                    return Center(
                      child: Column(
                        spacing: 8,
                        children: [
                          CircularProgressIndicator(),
                          CustomText(text: "Loading Cart"),
                        ],
                      ),
                    );
                  } else if (state is CartSuccessState) {
                    return ListView.separated(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: state.carts.length,
                      separatorBuilder: (context, index) {
                        return const SizedBox(height: 16);
                      },
                      itemBuilder: (context, index) {
                        CartItem cart = state.carts[index];
                        return Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              spacing: 16,
                              children: [
                                Container(
                                  decoration: ShapeDecoration(
                                    shape: RoundedSuperellipseBorder(
                                      borderRadius: .circular(24),
                                    ),
                                    color: AppColors.card,
                                  ),
                                  child: Image.network(
                                    cart.image,
                                    fit: .cover,
                                    height: 100,
                                    errorBuilder: (_, _, _) => Image.asset(
                                      "assets/images/logo.png",
                                      height: 100,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    spacing: 16,
                                    mainAxisSize: .min,
                                    children: [
                                      Row(
                                        crossAxisAlignment: .start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: .start,
                                              spacing: 4,
                                              mainAxisSize: .min,
                                              children: [
                                                CustomText(
                                                  text: cart.name,
                                                  fontSize: 18,
                                                  fontWeight: .w500,
                                                ),
                                                CustomText(
                                                  text: cart.name,
                                                  fontWeight: .w500,
                                                ),
                                              ],
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              context.read<CartBloc>().add(
                                                DeleteCartEvent(
                                                  cartId: cart.id,
                                                ),
                                              );
                                            },
                                            child: HugeIcon(
                                              icon: HugeIcons
                                                  .strokeRoundedDelete01,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment: .spaceBetween,
                                        children: [
                                          CustomText(
                                            text:
                                                "\u20b9${cart.price.toStringAsFixed(2)}",
                                            fontSize: 16,
                                            fontWeight: .w500,
                                          ),
                                          Container(
                                            padding: .symmetric(
                                              vertical: 4,
                                              horizontal: 16,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.black.withAlpha(8),
                                              borderRadius: .circular(24),
                                              border: .all(
                                                color: Colors.black26,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Row(
                                              spacing: 16,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    context
                                                        .read<CartBloc>()
                                                        .add(
                                                          DecrementCartQtyEvent(
                                                            prodId:
                                                                cart.product_id,
                                                            qty: 1,
                                                          ),
                                                        );
                                                  },
                                                  child: HugeIcon(
                                                    icon: HugeIcons
                                                        .strokeRoundedRemove01,
                                                    color: Colors.black,
                                                    strokeWidth: 3,
                                                    size: 14,
                                                  ),
                                                ),
                                                CustomText(
                                                  text: "${cart.quantity}",
                                                  fontWeight: .w500,
                                                  fontSize: 18,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    context
                                                        .read<CartBloc>()
                                                        .add(
                                                          AddToCartEvent(
                                                            prodId:
                                                                cart.product_id,
                                                            quantity: 1,
                                                          ),
                                                        );
                                                  },
                                                  child: HugeIcon(
                                                    icon: HugeIcons
                                                        .strokeRoundedAdd01,
                                                    color: Colors.black,
                                                    size: 14,
                                                    strokeWidth: 3,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is CartErrorState) {
                    return Center(child: CustomText(text: state.errorMessage));
                  }
                  return SizedBox.shrink();
                },
              ),
            ),
            Container(
              padding: .all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: .only(
                  topLeft: .circular(32),
                  topRight: .circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade500,
                    blurRadius: 16,
                    spreadRadius: 2,
                    offset: Offset(0, -1),
                  ),
                  BoxShadow(
                    color: AppColors.scaffoldBg,
                    blurRadius: 16,
                    spreadRadius: 2,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: .stretch,
                spacing: 8,
                children: [
                  /*TextField(
                    decoration: InputDecoration(
                      fillColor: AppColors.inputFill,
                      filled: true,
                      suffixIcon: InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: CustomText(
                            text: "Apply",
                            fontSize: 16,
                            fontWeight: .w500,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      hintText: "Enter Discount Code",
                      border: OutlineInputBorder(
                        borderRadius: .circular(24),
                        borderSide: .none,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      spacing: 16,
                      children: [
                        CustomText(
                          text: "Subtotal",
                          fontSize: 18,
                          fontWeight: .w500,
                          color: AppColors.textSecondary,
                        ),
                        CustomText(
                          text: "\u20b9245.00",
                          fontSize: 18,
                          fontWeight: .w500,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  Divider(thickness: 1, color: AppColors.border),*/
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      spacing: 16,
                      children: [
                        CustomText(
                          text: "Total",
                          fontSize: 20,
                          fontWeight: .w500,
                          color: AppColors.textSecondary,
                        ),
                        CustomText(
                          text: "\u20b9${totalAmt.toStringAsFixed(2)}",
                          fontSize: 20,
                          fontWeight: .w500,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  BlocConsumer<OrderBloc, OrderState>(
                    listener: (context, state) {
                      if (state is CreateOrderSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.green.shade700,
                            content: CustomText(
                              text: state.message,
                              color: Colors.white,
                            ),
                          ),
                        );
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.dashboard,
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        child: CustomText(
                          text: "Checkout",
                          color: Colors.white,
                          fontWeight: .w500,
                          fontSize: 18,
                        ),
                        onPressed: () {
                          if (totalAmt <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red.shade700,
                                content: CustomText(
                                  text:
                                      "Please add atleast one product to cart to place bloc!",
                                  maxLines: 2,
                                  color: Colors.white,
                                ),
                              ),
                            );
                            return;
                          }
                          context.read<OrderBloc>().add(CreateOrderEvent());
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
