import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/toppings_and_side_options_item.dart';

class SideOptionsScroll extends StatelessWidget {
  const SideOptionsScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ToppingsAndSideOptionsItem(
            height: 110.h,
            plusContainerColor: kPrimaryColor,
            innerContainerHeight: 75.h,
          ),
          SizedBox(width: 20.w),

          ToppingsAndSideOptionsItem(
            height: 110.h,
            plusContainerColor: kPrimaryColor,
            innerContainerHeight: 75.h,
          ),
          SizedBox(width: 20.w),

          ToppingsAndSideOptionsItem(
            height: 110.h,
            plusContainerColor: kPrimaryColor,
            innerContainerHeight: 75.h,
          ),
          SizedBox(width: 20.w),

          ToppingsAndSideOptionsItem(
            height: 110.h,
            plusContainerColor: kPrimaryColor,
            innerContainerHeight: 75.h,
          ),
          SizedBox(width: 20.w),

          ToppingsAndSideOptionsItem(
            height: 110.h,
            plusContainerColor: kPrimaryColor,
            innerContainerHeight: 75.h,
          ),
        ],
      ),
    );
  }
}
