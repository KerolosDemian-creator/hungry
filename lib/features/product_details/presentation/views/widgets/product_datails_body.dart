import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/burger_container_details_right_side.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/side_options_scroll.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/toppings_scroll.dart';
import 'package:hungry/core/utils/total_price_row.dart';

class ProductDatailsBody extends StatelessWidget {
  const ProductDatailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              BurgerContainerDetailsRightSide(),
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
          TotalPriceRow(
            textButton: 'Add To Cart',
            ontab: () {},
            totalPrice: 0.0,
          ),
        ],
      ),
    );
  }
}
