import 'package:ecommerce_app/data/model/product.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_event.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_state.dart';
import 'package:ecommerce_app/ui/dashboard/nav_pages/cart_screen.dart';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_button.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../domain/utils/custom_widgets/round_icon_button.dart';

class ProductDetailsScreen extends StatelessWidget {
  int prodQty = 1;

  ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Product product =
        ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 48,
                    ),
                    child: Image.network(
                      product.image,
                      errorBuilder: (_, _, _) =>
                          Image.asset("assets/images/logo.png", fit: .cover),
                      fit: .cover,
                    ),
                  ),
                  Container(
                    padding: .all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .only(
                        topLeft: .circular(24),
                        topRight: .circular(24),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        CustomText(
                          text: product.name,
                          fontSize: 24,
                          fontWeight: .w500,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Column(
                              spacing: 8,
                              crossAxisAlignment: .start,
                              mainAxisSize: .min,
                              children: [
                                CustomText(
                                  text:
                                      "\u20b9${product.price.toStringAsFixed(2)}",
                                  fontSize: 24,
                                  fontWeight: .w500,
                                ),
                                Row(
                                  spacing: 8,
                                  children: [
                                    Container(
                                      padding: .symmetric(
                                        vertical: 2,
                                        horizontal: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: .circular(16),
                                        color: AppColors.primary,
                                      ),
                                      child: Row(
                                        mainAxisSize: .min,
                                        spacing: 2,
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                          CustomText(
                                            text: "4.8",
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                    CustomText(
                                      text: "(320 Reviews)",
                                      fontSize: 16,
                                      color: AppColors.textSecondary,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: .spaceEvenly,
                          children: [
                            Container(
                              padding: .all(8),
                              decoration: BoxDecoration(
                                borderRadius: .circular(24),
                                color: AppColors.primary,
                              ),
                              child: const CustomText(
                                text: "Description",
                                fontSize: 16,
                                fontWeight: .w400,
                                color: Colors.white,
                              ),
                            ),
                            Container(
                              padding: .all(8),
                              decoration: BoxDecoration(
                                borderRadius: .circular(24),
                                color: Colors.transparent,
                              ),
                              child: const CustomText(
                                text: "Specifications",
                                fontSize: 16,
                                fontWeight: .w400,
                                color: Colors.black,
                              ),
                            ),
                            Container(
                              padding: .all(8),
                              decoration: BoxDecoration(
                                borderRadius: .circular(24),
                                color: Colors.transparent,
                              ),
                              child: const CustomText(
                                text: "Reviews",
                                fontSize: 16,
                                fontWeight: .w400,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        CustomText(
                          text: """
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor, orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat. Duis semper. 

Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue. Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue blandit sodales. 

Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum. Maecenas adipiscing ante non diam sodales hendrerit.
""",
                          fontSize: 16,
                          maxLines: 100,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    RoundIconButton(
                      backgroundColor: Colors.white,
                      icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(child: const SizedBox.shrink()),
                    RoundIconButton(
                      backgroundColor: Colors.white,
                      icon: HugeIcon(icon: HugeIcons.strokeRoundedShare08),
                      onPressed: () => Navigator.pop(context),
                    ),
                    RoundIconButton(
                      backgroundColor: Colors.white,
                      icon: HugeIcon(icon: HugeIcons.strokeRoundedFavourite),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                margin: .all(16),
                decoration: BoxDecoration(
                  borderRadius: .circular(48),
                  color: Colors.black,
                ),
                padding: .all(12),
                child: Row(
                  spacing: 16,
                  children: [
                    Container(
                      padding: .all(8),
                      decoration: BoxDecoration(
                        borderRadius: .circular(24),
                        border: .all(color: Colors.white, width: 2),
                      ),
                      child: StatefulBuilder(
                        builder: (context, ss) {
                          return Row(
                            spacing: 24,
                            children: [
                              InkWell(
                                child: HugeIcon(
                                  icon: HugeIcons.strokeRoundedRemove01,
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                                onTap: () {
                                  if (prodQty > 1) {
                                    prodQty--;
                                    ss(() {});
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        backgroundColor: Colors.red.shade700,
                                        content: CustomText(
                                          text: "Product qty can't be zero!",
                                          color: Colors.white,
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),

                              CustomText(
                                text: prodQty.toString(),
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: .bold,
                              ),
                              InkWell(
                                child: HugeIcon(
                                  icon: HugeIcons.strokeRoundedAdd01,
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                                onTap: () {
                                  prodQty++;
                                  ss(() {});
                                },
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: BlocConsumer<CartBloc, CartState>(
                        builder: (context, state) {
                          return CustomButton(
                            child: state is CartLoadingState
                                ? CircularProgressIndicator(color: Colors.white)
                                : CustomText(
                                    text: "Add To Cart",
                                    color: Colors.white,
                                    fontWeight: .w500,
                                    fontSize: 16,
                                  ),
                            onPressed: () {
                              context.read<CartBloc>().add(
                                AddToCartEvent(
                                  prodId: int.parse(product.id),
                                  quantity: prodQty,
                                ),
                              );
                            },
                          );
                        },
                        listener: (context, state) {
                          if (state is CartAddSuccessState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.green.shade700,
                                content: CustomText(
                                  text: state.message,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          } else if (state is CartErrorState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red.shade700,
                                content: CustomText(
                                  text: state.errorMessage,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
