import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';

import '../../data/model/order.dart';
import '../../domain/utils/custom_widgets/round_icon_button.dart';
import 'bloc/order_bloc.dart';
import 'bloc/order_event.dart';
import 'bloc/order_state.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(GetOrderEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              Row(
                spacing: 16,
                children: [
                  RoundIconButton(
                    backgroundColor: Colors.grey.shade100,
                    icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: CustomText(
                      text: "My Orders",
                      fontWeight: .w500,
                      fontSize: 18,
                    ),
                  ),
                  RoundIconButton(
                    backgroundColor: Colors.grey.shade100,
                    icon: HugeIcon(icon: HugeIcons.strokeRoundedFilter),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              Expanded(
                child: BlocBuilder<OrderBloc, OrderState>(
                  builder: (context, state) {
                    if (state is OrderLoadingState) {
                      return Center(
                        child: Column(
                          spacing: 8,
                          children: [
                            CircularProgressIndicator(color: AppColors.primary),
                            CustomText(text: "Loading orders"),
                          ],
                        ),
                      );
                    } else if (state is OrderErrorState) {
                      return CustomText(text: state.errorMessage);
                    } else if (state is GetOrderSuccessState) {
                      return ListView.builder(
                        itemCount: state.orders.length,
                        itemBuilder: (context, index) {
                          Order order = state.orders[index];
                          return Card(
                            color: Colors.white,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: .circular(16),
                              side: BorderSide(color: AppColors.border),
                            ),
                            margin: .symmetric(vertical: 16),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                spacing: 16,
                                children: [
                                  Row(
                                    spacing: 16,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: AppColors.primaryLight,
                                        child: HugeIcon(
                                          icon:
                                              HugeIcons.strokeRoundedBorderFull,
                                          color: AppColors.primary,
                                          strokeWidth: 1.5,
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: .start,
                                          mainAxisSize: .min,
                                          children: [
                                            CustomText(
                                              text: "#${order.order_number}",
                                              fontWeight: .w500,
                                              fontSize: 16,
                                            ),
                                            CustomText(
                                              text:
                                                  DateFormat(
                                                    "dd MMM yyyy hh:mm aa",
                                                  ).format(
                                                    DateFormat(
                                                      "yyyy-MM-dd HH:mm:ss",
                                                    ).parse(order.created_at),
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: .symmetric(
                                          vertical: 8,
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryLight,
                                          borderRadius: .circular(24),
                                        ),
                                        child: Row(
                                          mainAxisSize: .min,
                                          spacing: 4,
                                          children: [
                                            CustomText(
                                              text: "Pending",
                                              color: AppColors.primary,
                                              fontSize: 12,
                                              fontWeight: .w500,
                                            ),
                                            HugeIcon(
                                              icon: HugeIcons
                                                  .strokeRoundedClock05,
                                              color: AppColors.primary,
                                              strokeWidth: 1.5,
                                              size: 12,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  getOrderwiseProducts(order),
                                  Divider(
                                    thickness: 0.75,
                                    height: 1,
                                    color: AppColors.textHint,
                                  ),
                                  Row(
                                    spacing: 16,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: AppColors.primaryLight,
                                        child: HugeIcon(
                                          icon: HugeIcons
                                              .strokeRoundedShoppingBag01,
                                          color: AppColors.primary,
                                          strokeWidth: 1.5,
                                        ),
                                      ),
                                      CustomText(
                                        text: "Total Amount",
                                        fontWeight: .w400,
                                        fontSize: 16,
                                      ),
                                      Expanded(
                                        child: CustomText(
                                          textAlign: .end,
                                          text:
                                              "\u20b9${order.total_amount.toStringAsFixed(2)}",
                                          fontWeight: .w500,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container getOrderwiseProducts(Order order) {
    return Container(
      padding: .all(8),
      decoration: BoxDecoration(
        borderRadius: .circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, idx) {
          OrderedProduct product = order.product[idx];
          return Row(
            spacing: 16,
            children: [
              Card(
                color: Colors.white,
                elevation: 4,
                margin: .all(8),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.network(
                    product.image,
                    width: 72,
                    height: 72,
                    fit: .contain,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .spaceEvenly,
                  spacing: 8,
                  mainAxisSize: .min,
                  children: [
                    CustomText(
                      text: product.name,
                      fontSize: 16,
                      fontWeight: .w500,
                    ),
                    CustomText(
                      text: "Quantity : ${product.quantity.toString()}",
                      fontWeight: .w400,
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        CustomText(
                          text: "\u20b9${product.price.toStringAsFixed(2)}",
                          fontWeight: .w400,
                        ),
                        CustomText(
                          text:
                              "\u20b9${(product.price * product.quantity).toStringAsFixed(2)}",
                          fontWeight: .w500,
                          fontSize: 16,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        separatorBuilder: (context, idx) =>
            Divider(thickness: 0.75, color: AppColors.textHint),
        itemCount: order.product.length,
      ),
    );
  }
}
