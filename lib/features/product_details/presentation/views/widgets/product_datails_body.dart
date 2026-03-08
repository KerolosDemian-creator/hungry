import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/action_button.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/side_options_scroll.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/toppings_scroll.dart';

class ProductDatailsBody extends StatelessWidget {
  const ProductDatailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBar(
            toolbarHeight: 30.h,
            backgroundColor: Colors.white,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 280.h,
                    width: 220.w,
                    child: Image.asset(
                      'assets/product_details/burger.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: TextStyle(height: 1.6),
                              children: [
                                TextSpan(
                                  text: 'Customize',
                                  style: Styles.styleRoboto16.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: Colors.black,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      ' Your Burger to Your Tastes. Ultimate Experience',
                                  style: Styles.styleRoboto14.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Toppings',
                      style: Styles.styleRoboto18.copyWith(
                        fontWeight: FontWeight.w600,
                        color: kBrownColor,
                      ),
                    ),
                    ToppingsScroll(),
                    SizedBox(height: 40.h),
                    Text(
                      'Side options',
                      style: Styles.styleRoboto18.copyWith(
                        fontWeight: FontWeight.w600,
                        color: kBrownColor,
                      ),
                    ),
                    SideOptionsScroll(),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30, left: 15, right: 15 ,bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      'Total',
                      style: Styles.styleRoboto18.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    // SizedBox(height: 5.h),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '\$',
                            style: Styles.styleReemKufiInk32.copyWith(
                              color: kPrimaryColor,
                            ),
                          ),
                          TextSpan(
                            text: '18.19',
                            style: Styles.styleReemKufiInk32.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                ActionButton(buttonText: 'Add To Cart'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
