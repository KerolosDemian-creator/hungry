import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/toppings_and_side_options_item.dart';

class ToppingsScroll extends StatelessWidget {
  const ToppingsScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ToppingsAndSideOptionsItem(
            height: 95.h,
            plusContainerColor: Color(0xffEF2A39),
            innerContainerHeight: 60.h,
          ),
          SizedBox(width: 20.w),
          ToppingsAndSideOptionsItem(
            height: 95.h,
            plusContainerColor: Color(0xffEF2A39),
            innerContainerHeight: 60.h,
          ),
          SizedBox(width: 20.w),
          ToppingsAndSideOptionsItem(
            height: 95.h,
            plusContainerColor: Color(0xffEF2A39),
            innerContainerHeight: 60.h,
          ),
          SizedBox(width: 20.w),
          ToppingsAndSideOptionsItem(
            height: 95.h,
            plusContainerColor: Color(0xffEF2A39),
            innerContainerHeight: 60.h,
          ),
        ],
      ),
    );
  }
}
