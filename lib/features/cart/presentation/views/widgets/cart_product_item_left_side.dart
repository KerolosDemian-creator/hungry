import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';

class CartProductItemLeftSide extends StatelessWidget {
  const CartProductItemLeftSide({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 90.h,
          width: 110.w,
          child: Image.asset(
            'assets/home_assets/card_burger_img.png',
            fit: BoxFit.fill,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text('Hamburger', style: Styles.styleRoboto16),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(
            'Veggie Burger',
            style: Styles.styleRoboto16.copyWith(fontWeight: FontWeight.w400),
          ),
        ),
      ],
    );
  }
}
