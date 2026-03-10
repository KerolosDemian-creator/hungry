import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_custom_button.dart';

class CartProductItemRightSide extends StatelessWidget {
  const CartProductItemRightSide({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          spacing: 30.w,
          children: [
            Container(
              width: 39.h,
              height: 43.w,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.add, color: Colors.white),
            ),
            Text(
              '1',
              style: Styles.styleInter18.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            Container(
              width: 39.h,
              height: 43.w,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.remove, color: Colors.white),
            ),
          ],
        ),
        SizedBox(height: 40.h),
        CartCustomButton(),
      ],
    );
  }
}
