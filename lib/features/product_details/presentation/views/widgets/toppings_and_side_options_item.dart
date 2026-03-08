import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';

class ToppingsAndSideOptionsItem extends StatelessWidget {
  const ToppingsAndSideOptionsItem({
    super.key,
    required this.height,
    required this.plusContainerColor,
    required this.innerContainerHeight,
  });
  final double height;
  final Color plusContainerColor;
  final double innerContainerHeight;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      width: 84.w,
      height: height,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            spreadRadius: 1,
            offset: Offset(0, 4),
            color: Colors.grey.shade400,
          ),
        ],
        color: kBrownColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: innerContainerHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),

            child: Image.asset('assets/product_details/tomato.png'),
          ),
          SizedBox(height: 5.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Tomato', style: Styles.styleRoboto12),
                CircleAvatar(
                  radius: 10,
                  backgroundColor: plusContainerColor,
                  child: Icon(Icons.add, size: 15, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
