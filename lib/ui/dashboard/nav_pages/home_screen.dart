import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_app/data/model/product.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/category/category_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/category/category_state.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/product/product_bloc.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/product/product_event.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/product/product_state.dart';
import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:ecommerce_app/domain/utils/custom_widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../domain/constants/app_constants.dart';
import '../../../domain/constants/app_routes.dart';
import '../../../domain/utils/custom_widgets/round_icon_button.dart';
import '../bloc/category/category_event.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int activeIdx = 0;

  @override
  void initState() {
    super.initState();
    context.read<CategoryBloc>().add(GetCatogoriesEvent());
    context.read<ProductBloc>().add(GetProductEvent(null));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 8,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  RoundIconButton(
                    icon: HugeIcon(
                      icon: HugeIcons.strokeRoundedDashboardSquare01,
                    ),
                    onPressed: () {},
                  ),
                  RoundIconButton(
                    icon: HugeIcon(icon: HugeIcons.strokeRoundedNotification01),
                    onPressed: () {},
                  ),
                ],
              ),
              Container(
                padding: .symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.inputFill,
                  borderRadius: .circular(28),
                ),
                child: Row(
                  children: [
                    HugeIcon(icon: HugeIcons.strokeRoundedSearch01, size: 28),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        style: TextStyle(fontSize: 16),
                        decoration: InputDecoration(
                          border: .none,
                          hintText: "Search...",
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const SizedBox(
                      height: 32,
                      child: VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 16),
                    InkWell(
                      onTap: () {},
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedSettings05,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 8,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: StatefulBuilder(
                          builder: (context, ss) {
                            return Stack(
                              children: [
                                CarouselSlider(
                                  items: AppConstants.bannerImageURLs.map((e) {
                                    return Container(
                                      margin: .symmetric(horizontal: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: .circular(16),
                                        image: DecorationImage(
                                          image: NetworkImage(e),
                                          fit: .cover,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  options: CarouselOptions(
                                    height: 200,
                                    padEnds: true,
                                    autoPlay: true,
                                    viewportFraction: 1,
                                    onPageChanged: (index, _) {
                                      ss(() {
                                        activeIdx = index;
                                      });
                                    },
                                  ),
                                ),
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 8,
                                  child: Center(
                                    child: AnimatedSmoothIndicator(
                                      activeIndex: activeIdx,
                                      count:
                                          AppConstants.bannerImageURLs.length,
                                      effect: CustomizableEffect(
                                        dotDecoration: DotDecoration(
                                          borderRadius: .circular(5),
                                          color: Colors.transparent,
                                          width: 10,
                                          height: 10,
                                          dotBorder: DotBorder(width: 1.5),
                                        ),
                                        activeDotDecoration: DotDecoration(
                                          borderRadius: .circular(5),
                                          width: 10,
                                          height: 10,
                                          color: Colors.black87,
                                          dotBorder: DotBorder(width: 1.5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      getCategoryList(),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          CustomText(
                            text: "Special For You",
                            fontWeight: .w700,
                            fontSize: 24,
                          ),
                          InkWell(
                            onTap: () {},
                            child: CustomText(
                              text: "See All",
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      getProductGrid(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getCategoryList() {
    return Padding(
      padding: .symmetric(vertical: 16),
      child: SizedBox(
        height: 78,
        child: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            if (state is CatgoryLoadingState) {
              return Center(
                child: Column(
                  spacing: 8,
                  children: [
                    CircularProgressIndicator(color: AppColors.primary),
                    CustomText(text: "Loading categories"),
                  ],
                ),
              );
            } else if (state is CatgorySuccessState) {
              return ListView.separated(
                itemCount: state.categories.length,
                scrollDirection: .horizontal,
                separatorBuilder: (context, index) {
                  return SizedBox(width: 16);
                },
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      context.read<ProductBloc>().add(
                        GetProductEvent(int.parse(state.categories[index].id)),
                      );
                    },
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .center,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.black12,
                          radius: 25,
                          child: Image.asset(
                            "assets/images/logo.png",
                            height: 50,
                            width: 50,
                            fit: .cover,
                          ),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: 72,
                          child: CustomText(
                            text: state.categories[index].name,
                            textAlign: .center,
                            maxLines: 2,
                            fontWeight: .w500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            } else if (state is CatgoryErrorState) {
              return Center(child: CustomText(text: state.errorMessage));
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget getProductGrid() {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoadingState) {
          return Center(
            child: Column(
              spacing: 8,
              children: [
                CircularProgressIndicator(color: AppColors.primary),
                CustomText(text: "Fetching Products.."),
              ],
            ),
          );
        } else if (state is ProductSuccessState) {
          return GridView.builder(
            shrinkWrap: true,
            itemCount: state.products.length,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 9 / 14,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              Product product = state.products[index];
              return Stack(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.product_details,
                        arguments: product,
                      );
                    },
                    child: Card(
                      margin: .zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(16),
                      ),
                      color: Colors.grey.shade50,
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisSize: .min,
                          spacing: 8,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.network(
                                  fit: .cover,
                                  product.image,
                                  errorBuilder: (_, _, _) {
                                    return Image.asset(
                                      "assets/images/logo.png",
                                    );
                                  },
                                ),
                              ),
                            ),
                            CustomText(
                              text: product.name,
                              overflow: .ellipsis,
                              fontSize: 18,
                              fontWeight: .w700,
                            ),
                            CustomText(
                              text: "\u20b9${product.price.toStringAsFixed(2)}",
                              fontSize: 18,
                              fontWeight: .w700,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: Container(
                      padding: .all(6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: .only(
                          bottomLeft: .circular(16),
                          topRight: .circular(16),
                        ),
                      ),
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedFavourite,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        } else if (state is ProductErrorState) {
          return Center(child: CustomText(text: state.errorMessage));
        }

        return SizedBox.shrink();
      },
    );
  }
}
